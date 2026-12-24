import 'package:clock/clock.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../../../../core/utils/money_formatter.dart';
import '../../../accounts/domain/entities/account_with_balance.dart';
import '../../../accounts/domain/usecases/watch_accounts.dart';
import '../../domain/entities/debt.dart';
import '../../domain/entities/debt_detail.dart';
import '../../domain/entities/debt_draft.dart';
import '../../domain/entities/debt_ledger_entry.dart';
import '../../domain/services/debt_opening_link_rules.dart';
import '../../domain/usecases/create_debt.dart';
import '../../domain/usecases/create_debt_with_linked_movement.dart';
import '../../domain/usecases/create_debt_with_opening_movement.dart';
import '../../domain/usecases/delete_debt.dart';
import '../../domain/usecases/update_debt.dart';
import '../../domain/usecases/update_initial_movement.dart';
import '../../domain/usecases/watch_debt_detail.dart';
import 'debt_form_state.dart';
import 'debt_opening_link_draft.dart';
import 'debt_opening_link_selection.dart';

/// Drives crear/editar deuda (HU-01/HU-05 + item 2/2b).
///
/// It parses what the user typed and hands a [DebtDraft] to `CreateDebt`/
/// `UpdateDebt`; every validation rule lives in `DebtDraft.validated()`, so the
/// form never re-implements one. On create, the "Crear deuda" CTA no longer
/// saves directly: it offers a **registro inicial** (item 2) — either the debt
/// alone, or the debt plus an opening movement against a chosen account. When
/// the user instead attached an **already-registered** movement
/// (`attachOpeningMovement`), the CTA creates the debt linking that movement
/// with no sheet, and the opening figure is the movement's own amount. On
/// edit, changing the opening figure of a debt that already has a registro
/// offers to sync that movement (item 2b).
@injectable
class DebtFormCubit extends Cubit<DebtFormState> {
  DebtFormCubit(
    this._createDebt,
    this._createDebtWithOpeningMovement,
    this._createDebtWithLinkedMovement,
    this._updateDebt,
    this._updateInitialMovement,
    this._deleteDebt,
    this._watchDebtDetail,
    this._watchAccounts,
  ) : super(const DebtFormState());

  final CreateDebt _createDebt;
  final CreateDebtWithOpeningMovement _createDebtWithOpeningMovement;
  final CreateDebtWithLinkedMovement _createDebtWithLinkedMovement;
  final UpdateDebt _updateDebt;
  final UpdateInitialMovement _updateInitialMovement;
  final DeleteDebt _deleteDebt;
  final WatchDebtDetail _watchDebtDetail;
  final WatchAccounts _watchAccounts;

  /// Loads the debt to edit, or prepares an empty form when [id] is null. Also
  /// loads the active accounts for the registro-inicial picker.
  Future<void> load(String? id) async {
    // The cubit starts in `loading`, so no explicit loading emit is needed here
    // (it would only add a redundant duplicate emission).
    final accounts = await _loadAccounts();
    if (isClosed) {
      return;
    }

    if (id == null) {
      emit(
        DebtFormState(
          status: DebtFormStatus.ready,
          accounts: accounts,
          // A new debt starts today by default; the picker never allows a
          // future date.
          startDate: _today(),
        ),
      );
      return;
    }

    final result = await _watchDebtDetail(id).first;
    if (isClosed) {
      return;
    }
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: DebtFormStatus.failure,
          failure: () => failure,
        ),
      ),
      (detail) => emit(_formForDetail(detail, accounts)),
    );
  }

  Future<List<AccountWithBalance>> _loadAccounts() async {
    final result = await _watchAccounts().first;
    return result.fold((_) => const <AccountWithBalance>[], (list) => list);
  }

  DebtFormState _formForDetail(
    DebtDetail detail,
    List<AccountWithBalance> accounts,
  ) {
    final debt = detail.debt;
    final initialTxId = debt.initialTransactionId;
    // With a registro inicial the principal is 0; the opening figure the héroe
    // must show is the linked movement's amount, read from the ledger.
    final openingMinor = initialTxId == null
        ? debt.principalMinor
        : _openingFromLedger(detail, initialTxId);
    return DebtFormState(
      status: DebtFormStatus.ready,
      id: debt.id,
      direction: debt.direction,
      directionBaseline: debt.direction,
      amountMinor: openingMinor,
      name: debt.name,
      counterparty: debt.counterparty ?? '',
      currency: debt.currency,
      startDate: debt.effectiveStartDate,
      startDateBaseline: debt.effectiveStartDate,
      dueDate: debt.dueDate,
      rateText:
          debt.interestRateBps == null ? '' : _rateText(debt.interestRateBps!),
      accrualMode: debt.accrualMode,
      accounts: accounts,
      initialTransactionId: initialTxId,
      openingBaselineMinor: openingMinor,
      hasNonOpeningMovements: _hasNonOpeningMovements(detail, initialTxId),
    );
  }

  static int _openingFromLedger(DebtDetail detail, String transactionId) {
    for (final entry in detail.ledger) {
      if (entry.transactionId == transactionId) {
        return entry.effectMinor.abs();
      }
    }
    return 0;
  }

  /// Whether [detail]'s ledger has any row beyond the opening one (fix 9,
  /// scenario 2) — the synthesized `opening` row for a classic debt, or the
  /// cash row matching [initialTransactionId] for a registro-inicial debt.
  static bool _hasNonOpeningMovements(
    DebtDetail detail,
    String? initialTransactionId,
  ) {
    for (final entry in detail.ledger) {
      final isOpeningRow = entry.kind == DebtLedgerKind.opening ||
          (initialTransactionId != null &&
              entry.transactionId == initialTransactionId);
      if (!isOpeningRow) {
        return true;
      }
    }
    return false;
  }

  /// Basis points back to the editable "18,5" the field types in (2450 → 24,5).
  static String _rateText(int rateBps) {
    final rate = rateBps / 100;
    final text = rate == rate.roundToDouble()
        ? rate.toStringAsFixed(0)
        : rate.toString();
    return text.replaceAll('.', ',');
  }

  void directionChanged(DebtDirection direction) => emit(
        _withOpeningLinkGuard(
          state.copyWith(direction: direction),
          invalidatesLink: direction != state.direction,
        ),
      );

  void amountChanged(int amountMinor) => emit(
        state.copyWith(
          amountMinor: amountMinor,
          failedField: state.failedField == DebtDraft.fieldPrincipalMinor
              ? () => null
              : null,
        ),
      );

  void nameChanged(String name) => emit(
        state.copyWith(
          name: name,
          failedField:
              state.failedField == DebtDraft.fieldName ? () => null : null,
        ),
      );

  void counterpartyChanged(String counterparty) =>
      emit(state.copyWith(counterparty: counterparty));

  void currencyChanged(String currency) => emit(
        _withOpeningLinkGuard(
          state.copyWith(currency: currency),
          invalidatesLink: currency != state.currency,
        ),
      );

  void startDateChanged(DateTime startDate) {
    emit(
      _withOpeningLinkGuard(
        state.copyWith(startDate: startDate),
        invalidatesLink: _startDateInvalidatesLink(startDate),
      ),
    );
  }

  /// Whether moving the start date to [startDate] leaves the linked opening
  /// movement ineligible.
  ///
  /// Eligibility only requires that the movement is not dated BEFORE the
  /// debt's start day, so moving the start day back (or keeping it the same
  /// day) keeps the link: the movement is still a valid opening. Only a start
  /// day after the movement's day drops the link.
  bool _startDateInvalidatesLink(DateTime startDate) {
    final linked = state.linkedOpeningMovement;
    if (linked == null) {
      return false;
    }
    final startDay = DateTime(startDate.year, startDate.month, startDate.day);
    final movementDay = DateTime(
      linked.date.year,
      linked.date.month,
      linked.date.day,
    );
    return startDay.isAfter(movementDay);
  }

  void dueDateChanged(DateTime? dueDate) => emit(
        state.copyWith(
          dueDate: () => dueDate,
          failedField:
              state.failedField == DebtDraft.fieldDueDate ? () => null : null,
        ),
      );

  void rateChanged(String rateText) => emit(
        state.copyWith(
          rateText: rateText,
          failedField: state.failedField == DebtDraft.fieldInterestRateBps
              ? () => null
              : null,
        ),
      );

  void accrualModeChanged(DebtAccrualMode accrualMode) =>
      emit(state.copyWith(accrualMode: accrualMode));

  /// The navigation context for the form's "¿Ya lo registraste? Enlaza un
  /// movimiento" row (create only): the picker filters movements by the
  /// debt's opening direction, its currency and its start day, and names the
  /// debt in the banner. Always built from the live form values, so changing
  /// the direction/currency/date and then linking filters against the values
  /// that will actually be saved.
  DebtOpeningLinkDraft get openingLinkDraft => DebtOpeningLinkDraft(
        debtName: state.name,
        direction: state.direction,
        currency: state.currency,
        startDate: state.startDate ?? _today(),
      );

  /// Attaches the movement the picker returned as this new debt's opening
  /// record (decision D1): the opening figure becomes the movement's amount
  /// and the figure the user had typed is remembered so
  /// [clearOpeningMovement] can restore it.
  ///
  /// Create only. On edit the debt already owns its opening record, so the
  /// request is rejected with a [ValidationFailure] instead of silently
  /// changing what the debt points at.
  void attachOpeningMovement(DebtOpeningLinkSelection selection) {
    if (state.isEditing) {
      emit(
        state.copyWith(
          status: DebtFormStatus.ready,
          failedField: () => DebtOpeningLinkRules.fieldTransactionId,
          failure: () => const ValidationFailure(
            'an existing debt cannot link its opening movement',
            field: DebtOpeningLinkRules.fieldTransactionId,
          ),
        ),
      );
      return;
    }
    // Re-picking a movement replaces the summary but never overwrites the
    // figure the user originally typed: the first link already saved it.
    emit(
      state.copyWith(
        amountBeforeLinkMinor: () => state.hasLinkedOpeningMovement
            ? state.amountBeforeLinkMinor
            : state.amountMinor,
        amountMinor: selection.amountMinor,
        linkedOpeningMovement: () => selection,
        failedField: () => null,
        failure: () => null,
      ),
    );
  }

  /// Removes the attached movement and restores the opening figure the user
  /// had typed before linking, so the form is exactly where they left it.
  void clearOpeningMovement() {
    if (!state.hasLinkedOpeningMovement) {
      return;
    }
    emit(
      _withoutOpeningMovement(state).copyWith(
        failedField: () => null,
        failure: () => null,
      ),
    );
  }

  /// [base] with the link dropped and the pre-link figure restored.
  ///
  /// The restore value is read from the CURRENT state, not from [base]: it
  /// belongs to the link being dropped, not to the field change that caused it.
  DebtFormState _withoutOpeningMovement(DebtFormState base) => base.copyWith(
        amountMinor: state.amountBeforeLinkMinor ?? base.amountMinor,
        linkedOpeningMovement: () => null,
        amountBeforeLinkMinor: () => null,
      );

  /// Drops a linked opening movement when [invalidatesLink], silently and with
  /// no sheet.
  ///
  /// The picker's eligibility is anchored to the direction (the movement type
  /// is derived from it), the currency (the movement's amount becomes the
  /// debt's opening figure, so both must match) and the start date (a movement
  /// can't predate the debt). A direction or currency change always makes the
  /// attached movement incoherent; a start-date change only does when the new
  /// start day is AFTER the movement's day (see
  /// [_startDateInvalidatesLink]) — moving it back keeps the movement eligible.
  /// In the invalidating cases the link is dropped and the typed figure comes
  /// back — the same state the user had before linking. Nothing was persisted
  /// yet, so there is nothing to warn about.
  DebtFormState _withOpeningLinkGuard(
    DebtFormState next, {
    required bool invalidatesLink,
  }) =>
      invalidatesLink && state.hasLinkedOpeningMovement
          ? _withoutOpeningMovement(next)
          : next;

  /// The "Crear deuda" / "Guardar cambios" CTA. On create it offers a registro
  /// inicial (item 2) instead of saving directly, unless an existing movement
  /// was attached — then it creates the debt linking it with no sheet. On edit
  /// it saves and, when the opening figure of a registro debt changed, offers
  /// to sync the movement (item 2b).
  Future<void> submit() async {
    if (state.isSaving) {
      return;
    }

    final linked = state.linkedOpeningMovement;

    // Validate against the opening figure that will actually be persisted. A
    // linked movement's amount wins over anything the héroe shows (decision
    // D1: the user never types the amount twice). A registro debt keeps its
    // stored principal at 0, but that collapse is a persistence detail the
    // repository applies on update — the draft the form validates always
    // carries the user's opening figure.
    final draft = _buildDraft(linked?.amountMinor ?? state.amountMinor);

    final validation = draft.validated();
    final invalidField = validation.fold(
      (failure) => failure is ValidationFailure ? failure.field : 'invalid',
      (_) => null,
    );
    if (invalidField != null) {
      emit(
        state.copyWith(
          status: DebtFormStatus.ready,
          failedField: () => invalidField,
          failure: () => validation.fold((f) => f, (_) => null),
        ),
      );
      return;
    }

    if (state.isEditing) {
      await _submitEdit(draft);
      return;
    }

    // An attached movement already IS the registro inicial: create the debt
    // linking it and skip the sheet entirely, so the user never chooses
    // between "solo la deuda" and "elegir cuenta" after having picked one.
    if (linked != null) {
      await _createWithLinkedMovement(draft, linked);
      return;
    }

    // Create: always offer the registro inicial when there is a positive
    // opening figure (`15-gate-cuenta.md`) — whether or not there is an
    // account yet. Choosing "solo la deuda" never needs one; the account gate
    // only comes up if the user picks "elegir cuenta" and has none (see
    // `debt_form_page.dart`'s `DebtInitialRegistroChoice.chooseAccount`).
    if (state.amountMinor > 0) {
      emit(
        state.copyWith(
          failedField: () => null,
          prompt: () => const DebtChooseRegistroPrompt(),
        ),
      );
    } else {
      await _createSoloDeuda();
    }
  }

  /// Reloads the active accounts (e.g. after the account gate bridge created
  /// one from within the "elegir cuenta" flow), mirroring
  /// `DebtPaymentCubit.refreshAccounts()`/`GoalFormCubit.refreshAccounts()`.
  Future<void> refreshAccounts() async {
    final accounts = await _loadAccounts();
    if (isClosed) {
      return;
    }
    emit(state.copyWith(accounts: accounts));
  }

  Future<void> _submitEdit(DebtDraft draft) async {
    emit(
        state.copyWith(status: DebtFormStatus.saving, failedField: () => null));
    // Fix 9 (scenario 2): a direction change reinterprets the sign of every
    // past cash event at balance-calculation time (`DebtEventRules`
    // /`DebtBalanceCalculator` derive it from the debt's CURRENT direction,
    // never a per-event stored sign). Re-syncing the linked opening movement's
    // `type` below keeps THAT one event's meaning intact, but any abono/
    // disbursement beyond it has no such re-sync and would be silently
    // reinterpreted — so a direction change is blocked at the domain level
    // once the debt has movements beyond its opening (`UpdateDebt`), instead
    // of letting the ledger's history drift out from under the user (which is
    // what used to spuriously cross the balance to "settled" and pop the
    // felicitación sheet).
    final directionChanged = state.direction != state.directionBaseline;
    final result = await _updateDebt(
      draft,
      directionChanged: directionChanged,
      hasNonOpeningMovements: state.hasNonOpeningMovements,
    );
    if (isClosed) {
      return;
    }
    // Fix 9 (scenario 1): this whole branch must be awaited end to end so
    // `submit()` never returns before the cycle reaches `saved`/`failure` —
    // the previous code fired `_resyncInitialMovementSilently()` with
    // `unawaited`, so the very first tap could return with the cubit still
    // sitting in `saving` and nothing visibly happening.
    await result.fold(
      (failure) async => emit(
        state.copyWith(
          status: DebtFormStatus.ready,
          failedField: () =>
              failure is ValidationFailure ? failure.field : null,
          failure: () => failure,
        ),
      ),
      (_) async {
        // The debt row is saved. The linked opening movement (item 2b) may need
        // to follow the edit in one of three ways:
        final amountChanged = state.hasInitialMovement &&
            state.amountMinor > 0 &&
            state.amountMinor != state.openingBaselineMinor;
        final resyncDirection = state.hasInitialMovement && directionChanged;
        final startDateChanged = _startDateChanged();

        if (amountChanged) {
          // The opening figure moved: this is a money decision, so we ask
          // before touching the linked movement. `confirmUpdateRegistro`
          // re-syncs the type from the current direction and the date from the
          // current start date too, so a combined amount+direction+date edit is
          // covered by this single path.
          emit(
            state.copyWith(
              status: DebtFormStatus.ready,
              prompt: () => DebtConfirmUpdateRegistroPrompt(
                fromMinor: state.openingBaselineMinor,
                toMinor: state.amountMinor,
              ),
            ),
          );
        } else if (resyncDirection || startDateChanged) {
          // The opening figure is untouched, but the direction and/or the start
          // date changed. Neither is a money decision — the movement's `type`
          // (income↔expense) is derived from the direction, and its date IS the
          // debt's opening event date — so re-sync both silently, no sheet
          // (edge case 2b). Otherwise the movement's sign or its date would
          // drift from the debt.
          await _resyncInitialMovementSilently();
        } else {
          emit(state.copyWith(status: DebtFormStatus.saved));
        }
      },
    );
  }

  Future<void> _createSoloDeuda() async {
    emit(
        state.copyWith(status: DebtFormStatus.saving, failedField: () => null));
    final result = await _createDebt(_buildDraft(state.amountMinor));
    if (isClosed) {
      return;
    }
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: DebtFormStatus.ready,
          failedField: () =>
              failure is ValidationFailure ? failure.field : null,
          failure: () => failure,
        ),
      ),
      (_) => emit(state.copyWith(status: DebtFormStatus.saved)),
    );
  }

  /// Item 2 "No, solo la deuda": create the debt without a movement.
  Future<void> chooseSoloDeuda() async {
    emit(state.copyWith(prompt: () => null));
    await _createSoloDeuda();
  }

  /// The CTA with an attached existing movement: create the debt linking that
  /// movement (no sheet, no new movement). The draft carries the movement's
  /// amount because that is the debt's opening figure; the use case re-reads
  /// the movement and re-applies the eligibility rules, so a movement claimed
  /// or trashed in the meantime surfaces here as a `ready + failure` state.
  Future<void> _createWithLinkedMovement(
    DebtDraft draft,
    DebtOpeningLinkSelection selection,
  ) async {
    emit(
      state.copyWith(
        status: DebtFormStatus.saving,
        prompt: () => null,
        failedField: () => null,
        failure: () => null,
      ),
    );
    final result = await _createDebtWithLinkedMovement(
      draft: draft,
      transactionId: selection.transactionId,
    );
    if (isClosed) {
      return;
    }
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: DebtFormStatus.ready,
          // Every failure here is about the linked movement (the draft itself
          // already validated), so point the form at the movement picker even
          // when the failure is not a `ValidationFailure` (e.g. the movement
          // was deleted or the write hit the database). Otherwise the page has
          // no `failedField` to react to and silently stays on the form while
          // the user retries the same failing CTA.
          failedField: () => DebtOpeningLinkRules.fieldTransactionId,
          failure: () => failure,
        ),
      ),
      (_) => emit(state.copyWith(status: DebtFormStatus.saved)),
    );
  }

  /// Item 2 "Sí, elegir cuenta" (after the account picker resolved): create the
  /// debt with an opening movement against [accountId].
  Future<void> createWithOpeningMovement(String accountId) async {
    emit(
      state.copyWith(
        status: DebtFormStatus.saving,
        prompt: () => null,
        failedField: () => null,
      ),
    );
    final result = await _createDebtWithOpeningMovement(
      draft: _buildDraft(state.amountMinor),
      accountId: accountId,
      // The opening movement is dated on the debt's start date (not "now"), so
      // a debt that began in the past keeps its registro — and therefore the
      // backdate floor — on that day.
      date: state.startDate ?? _today(),
    );
    if (isClosed) {
      return;
    }
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: DebtFormStatus.ready,
          failure: () => failure,
        ),
      ),
      (_) => emit(state.copyWith(status: DebtFormStatus.saved)),
    );
  }

  /// Item 2b confirm: sync the linked opening movement to the new figure.
  Future<void> confirmUpdateRegistro() async {
    final transactionId = state.initialTransactionId;
    if (transactionId == null) {
      emit(state.copyWith(status: DebtFormStatus.saved, prompt: () => null));
      return;
    }
    emit(
      state.copyWith(
        status: DebtFormStatus.saving,
        prompt: () => null,
        failure: () => null,
      ),
    );
    final result = await _updateInitialMovement(
      transactionId: transactionId,
      amountMinor: state.amountMinor,
      direction: state.direction,
      // A combined amount+date edit syncs the date on this same confirm, so the
      // money sheet never leaves the registro's date behind.
      date: _startDateChanged() ? state.startDate : null,
    );
    if (isClosed) {
      return;
    }
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: DebtFormStatus.ready,
          failure: () => failure,
        ),
      ),
      (_) => emit(state.copyWith(status: DebtFormStatus.saved)),
    );
  }

  /// Edge case 2b: after a direction-only and/or start-date-only edit, re-sync
  /// the linked opening movement silently (the amount is unchanged, so it stays
  /// the baseline). No sheet — the type is derived from the direction and the
  /// date IS the debt's opening event date, neither is a money decision. On
  /// failure the debt is still saved, so we surface the failure but leave the
  /// form.
  Future<void> _resyncInitialMovementSilently() async {
    final transactionId = state.initialTransactionId;
    if (transactionId == null) {
      emit(state.copyWith(status: DebtFormStatus.saved));
      return;
    }
    final result = await _updateInitialMovement(
      transactionId: transactionId,
      amountMinor: state.openingBaselineMinor,
      direction: state.direction,
      date: _startDateChanged() ? state.startDate : null,
    );
    if (isClosed) {
      return;
    }
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: DebtFormStatus.ready,
          failure: () => failure,
        ),
      ),
      (_) => emit(state.copyWith(status: DebtFormStatus.saved)),
    );
  }

  /// Whether the debt's start date moved (at day precision) from what the form
  /// loaded — only meaningful for a debt with a linked opening movement. The
  /// registro inicial's date must always equal the debt's `startDate`, so a
  /// change here triggers a silent date re-sync of that movement (item 2b).
  bool _startDateChanged() {
    final current = state.startDate;
    final baseline = state.startDateBaseline;
    if (!state.hasInitialMovement || current == null || baseline == null) {
      return false;
    }
    return current.year != baseline.year ||
        current.month != baseline.month ||
        current.day != baseline.day;
  }

  /// Today at day precision — a new debt's default start date.
  static DateTime _today() {
    final now = clock.now();
    return DateTime(now.year, now.month, now.day);
  }

  /// Item 2b cancel: the debt was already saved, so just leave (the movement
  /// keeps its previous amount).
  void dismissUpdateRegistro() =>
      emit(state.copyWith(status: DebtFormStatus.saved, prompt: () => null));

  /// The registro-inicial sheet (or its account picker) was dismissed: nothing
  /// is created; drop the prompt and stay on the form.
  void cancelPrompt() => emit(
        state.copyWith(status: DebtFormStatus.ready, prompt: () => null),
      );

  DebtDraft _buildDraft(int principalMinor) {
    final rateText = state.rateText.trim();
    return DebtDraft(
      id: state.id,
      name: state.name,
      direction: state.direction,
      principalMinor: principalMinor,
      currency: state.currency,
      startDate: state.startDate,
      counterparty: state.counterparty,
      dueDate: state.dueDate,
      interestRateBps:
          rateText.isEmpty ? null : MoneyFormatter.parseRateBps(rateText),
      accrualMode: state.accrualMode,
    );
  }

  /// HU-05: logical delete (papelera/undo). On success the page pops back to
  /// the list with the `deleted` outcome.
  Future<void> delete() async {
    final id = state.id;
    if (id == null || state.isSaving) {
      return;
    }
    emit(state.copyWith(status: DebtFormStatus.saving));
    final result = await _deleteDebt(id);
    if (isClosed) {
      return;
    }
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: DebtFormStatus.ready,
          failure: () => failure,
        ),
      ),
      (_) => emit(state.copyWith(status: DebtFormStatus.deleted)),
    );
  }
}
