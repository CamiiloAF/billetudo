import 'package:clock/clock.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../../../../core/notifications/domain/usecases/ensure_notification_permission.dart';
import '../../../../core/utils/money_formatter.dart';
import '../../../accounts/domain/usecases/watch_accounts.dart';
import '../../../categories/domain/entities/category.dart' show CategoryKind;
import '../../domain/entities/scheduled_payment.dart';
import '../../domain/entities/scheduled_payment_draft.dart';
import '../../domain/entities/scheduled_payment_reminder.dart';
import '../../domain/usecases/create_scheduled_payment.dart';
import '../../domain/usecases/delete_scheduled_payment.dart';
import '../../domain/usecases/get_scheduled_payment_detail.dart';
import '../../domain/usecases/set_scheduled_payment_tags.dart';
import '../../domain/usecases/update_scheduled_payment.dart';
import 'scheduled_payment_form_state.dart';

/// Drives the create/edit template form (HU-01/HU-05), including the puente
/// from Transacciones (HU-06, criterion 14): [loadFromBridge] prefills a new
/// template from a future-dated movement without either feature's domain
/// depending on the other — the bridge only ever hands this cubit plain
/// values.
@injectable
class ScheduledPaymentFormCubit extends Cubit<ScheduledPaymentFormState> {
  ScheduledPaymentFormCubit(
    this._createScheduledPayment,
    this._updateScheduledPayment,
    this._getScheduledPaymentDetail,
    this._setScheduledPaymentTags,
    this._deleteScheduledPayment,
    this._watchAccounts,
    this._ensureNotificationPermission,
  ) : super(ScheduledPaymentFormState());

  final CreateScheduledPayment _createScheduledPayment;
  final UpdateScheduledPayment _updateScheduledPayment;
  final GetScheduledPaymentDetail _getScheduledPaymentDetail;
  final SetScheduledPaymentTags _setScheduledPaymentTags;
  final DeleteScheduledPayment _deleteScheduledPayment;
  final WatchAccounts _watchAccounts;
  final EnsureNotificationPermission _ensureNotificationPermission;

  /// `ValidationFailure.field` used when a debt cuota's amount exceeds the
  /// debt's outstanding balance (fix 4a-ii). Distinct from
  /// `ScheduledPaymentDraft.fieldAmountMinor` (the "> 0" rule) so the form can
  /// show a specific message in the amount zone.
  static const String fieldAmountExceedsDebt = 'amountExceedsDebt';

  /// Loads the template to edit, or prepares an empty form when [id] is null.
  Future<void> load(String? id) async {
    if (id == null) {
      // No account chosen yet: preselect the first account by `sortOrder`, the
      // same order the picker sheet shows, so a new template never opens with
      // an empty account that would fail Guardar silently — same behaviour as
      // `TransactionFormCubit.load`.
      String? initialAccountId;
      String? initialAccountName;
      final result = await _watchAccounts().first;
      if (isClosed) {
        return;
      }
      if (result case Right(value: final accounts) when accounts.isNotEmpty) {
        initialAccountId = accounts.first.account.id;
        initialAccountName = accounts.first.account.name;
      }
      emit(
        ScheduledPaymentFormState(
          status: ScheduledPaymentFormStatus.ready,
          accountId: initialAccountId,
          accountName: initialAccountName,
          nextDate: clock.now(),
        ),
      );
      return;
    }

    emit(ScheduledPaymentFormState());
    final result = await _getScheduledPaymentDetail(id).first;
    if (isClosed) {
      return;
    }
    switch (result) {
      case Left(value: final failure):
        emit(
          ScheduledPaymentFormState(
            status: ScheduledPaymentFormStatus.failure,
            failure: failure,
          ),
        );
      case Right(value: final detail):
        final payment = detail.scheduledPayment;
        emit(
          ScheduledPaymentFormState(
            status: ScheduledPaymentFormStatus.ready,
            id: payment.id,
            accountId: payment.accountId,
            accountName: detail.accountName,
            categoryId: payment.categoryId,
            // `ScheduledPayment` never stores the category's `kind` (it is
            // Categories' data); re-derive it from the template's own type so
            // an edit of an already-categorized expense/income does not get
            // rejected by `validated()` for a null kind — same fix as
            // `TransactionFormCubit._formFor`.
            categoryKind: payment.categoryId == null
                ? null
                : (payment.type == ScheduledPaymentType.expense
                    ? CategoryKind.expense
                    : CategoryKind.income),
            categoryName: detail.categoryName,
            amountText: _amountTextFor(
              payment.amountMinor,
              payment.currency,
            ),
            currency: payment.currency,
            type: payment.type,
            note: payment.note ?? '',
            transferAccountId: payment.transferAccountId,
            transferAccountName: detail.transferAccountName,
            frequency: payment.frequency,
            interval: payment.interval,
            // `firstPaymentDate` (immutable), never the live `nextDate`
            // cursor — showing the cursor here made "Primer pago" appear to
            // change on its own as the catch-up generator advanced it.
            nextDate: payment.firstPaymentDate,
            originalNextDate: payment.nextDate,
            endDate: payment.endDate,
            requiresConfirmation: payment.requiresConfirmation,
            reminder: payment.reminder,
            tagIds: {for (final tag in detail.tags) tag.id},
            // Preserve the cuota link across an edit: even a plain-form edit
            // resubmits it so the debt installment never gets silently
            // unlinked (mapper writes `debtId` explicitly). The cuota chrome
            // (subtitle/banner/hidden segmented) is added on top by
            // [loadForDebtCuota], which supplies the debt's name/direction.
            debtId: payment.debtId,
          ),
        );
    }
  }

  /// HU-03: opens the form in "cuota de deuda" mode. The type is derived from
  /// the debt's direction (`debtIsIOwe` → expense, otherwise income) and the
  /// segmented control is hidden; a cross-link banner and the "<debt> ·
  /// <direction>" subtitle are shown; the saved template carries `debtId`.
  ///
  /// Reuses [load] for both create ([scheduledPaymentId] null → an empty,
  /// account-preselected form) and edit ([scheduledPaymentId] set → the
  /// existing cuota's fields), then overlays the debt context. Keeps this
  /// feature debt-agnostic: the caller (the router) hands over plain values,
  /// exactly like [loadFromBridge].
  Future<void> loadForDebtCuota({
    required String debtId,
    required String debtName,
    // ignore: avoid_positional_boolean_parameters
    required bool debtIsIOwe,
    String? scheduledPaymentId,
    DateTime? debtCreatedAt,
    int? debtOutstandingMinor,
    DateTime? debtDueDate,
  }) async {
    await load(scheduledPaymentId);
    if (isClosed || state.status != ScheduledPaymentFormStatus.ready) {
      return;
    }
    emit(
      state.copyWith(
        type: debtIsIOwe
            ? ScheduledPaymentType.expense
            : ScheduledPaymentType.income,
        debtId: debtId,
        debtName: debtName,
        debtIsIOwe: debtIsIOwe,
        debtCreatedAt: debtCreatedAt,
        debtOutstandingMinor: debtOutstandingMinor,
        // Prefill "fecha en que termina" from the debt's own due date, but
        // only when creating a brand-new cuota (no existing template's
        // `endDate` to preserve): `load` already restored it for an edit,
        // and leaving it untouched here would silently overwrite the user's
        // saved choice. The user can still change it afterwards.
        endDate: scheduledPaymentId == null ? debtDueDate : state.endDate,
      ),
    );
  }

  /// HU-06/criterion 14: prefills a brand-new `once` template from a
  /// future-dated transaction the user accepted turning into a scheduled
  /// payment.
  void loadFromBridge({
    required String accountId,
    required String accountName,
    required int amountMinor,
    required String currency,
    required ScheduledPaymentType type,
    required DateTime nextDate,
    String? categoryId,
    CategoryKind? categoryKind,
    String? categoryName,
    String? note,
    Set<String> tagIds = const <String>{},
  }) {
    emit(
      ScheduledPaymentFormState(
        status: ScheduledPaymentFormStatus.ready,
        accountId: accountId,
        accountName: accountName,
        categoryId: categoryId,
        categoryKind: categoryKind,
        categoryName: categoryName,
        amountText: _amountTextFor(amountMinor, currency),
        currency: currency,
        type: type,
        note: note ?? '',
        frequency: ScheduledPaymentFrequency.once,
        nextDate: nextDate,
        tagIds: tagIds,
      ),
    );
  }

  void typeSelected(ScheduledPaymentType type) {
    if (type == state.type) {
      return;
    }
    emit(
      state.copyWith(
        type: type,
        // Income and expense have distinct category sets (`CategoryKind`), and
        // a transfer carries none — so any real type change must drop the
        // previously picked category, or an expense category would linger on an
        // income (item 17). Switching away from a transfer also drops a
        // destination account that no longer applies.
        clearCategory: true,
        clearTransferAccount: type != ScheduledPaymentType.transfer,
      ),
    );
  }

  void accountSelected(String id, String name) =>
      emit(state.copyWith(accountId: id, accountName: name));

  void transferAccountSelected(String id, String name) =>
      emit(state.copyWith(transferAccountId: id, transferAccountName: name));

  void categorySelected(String? id, CategoryKind? kind, String? name) => emit(
        id == null
            ? state.copyWith(clearCategory: true)
            : state.copyWith(
                categoryId: id, categoryKind: kind, categoryName: name),
      );

  void amountTextChanged(String value) =>
      emit(state.copyWith(amountText: value));

  /// Same as [amountTextChanged], but for the anchored "Zona Fija" amount
  /// field (`ScheduledPaymentEditableAmountField`, shared with the
  /// confirmation sheet), which reports whole cents instead of raw text.
  void amountChanged(int amountMinor) => emit(
        state.copyWith(amountText: _amountTextFor(amountMinor, state.currency)),
      );

  /// Formats the amount state without dropping cents the keypad just entered.
  ///
  /// The state keeps the amount as text, and the form round-trips the keypad's
  /// integer through it. `currencyDecimals` is display-only for COP (0), so
  /// using it here rounded 555,6 to 556 on the first decimal digit: the field
  /// saw a different amount on rebuild and collapsed the keypad. `displayDecimals`
  /// keeps the currency's convention for whole amounts while preserving any
  /// real cents.
  static String _amountTextFor(int amountMinor, String currency) =>
      const MoneyFormatter().formatAmount(
        amountMinor,
        decimalDigits: MoneyFormatter.displayDecimals(amountMinor, currency),
      );

  void currencyChanged(String value) => emit(state.copyWith(currency: value));

  void noteChanged(String value) => emit(state.copyWith(note: value));

  void frequencyChanged(ScheduledPaymentFrequency frequency) => emit(
        state.copyWith(
          frequency: frequency,
          interval:
              frequency == ScheduledPaymentFrequency.once ? 1 : state.interval,
          // `once` has no end date: a previously chosen "Termina" is irrelevant
          // and must not stay hidden in state, where it would fail validation
          // on save without a visible field to show the error.
          clearEndDate: frequency == ScheduledPaymentFrequency.once,
        ),
      );

  void intervalChanged(int interval) =>
      emit(state.copyWith(interval: interval));

  void nextDateChanged(DateTime date) => emit(
        state.copyWith(nextDate: date, nextDateEdited: true),
      );

  void endDateChanged(DateTime? date) => date == null
      ? emit(state.copyWith(clearEndDate: true))
      : emit(state.copyWith(endDate: date));

  /// HU-08: picks how far ahead to be reminded, or `null` for "sin
  /// recordatorio" (the default).
  ///
  /// This is the **in-context** moment the OS permission is requested — and
  /// the only one. Choosing a reminder is the first time the user has told
  /// the app they want to be notified, so the prompt finally has a visible
  /// reason; asking at startup instead is what gets it denied forever.
  ///
  /// A denied permission does NOT block anything: the preference is kept and
  /// the form saves normally, the state just records that it will not fire so
  /// the field can say so (HU-08).
  Future<void> reminderChanged(ScheduledPaymentReminder? option) async {
    if (option == null) {
      emit(state.copyWith(clearReminder: true, notificationsAllowed: true));
      return;
    }
    emit(state.copyWith(reminder: option));
    final granted = await _ensureNotificationPermission();
    if (isClosed) {
      return;
    }
    emit(
      state.copyWith(
        notificationsAllowed: granted.getOrElse((_) => false),
      ),
    );
  }

  // ignore: avoid_positional_boolean_parameters
  void requiresConfirmationChanged(bool value) =>
      emit(state.copyWith(requiresConfirmation: value));

  void tagsChanged(Set<String> tagIds) => emit(state.copyWith(tagIds: tagIds));

  /// Deletes the template being edited (HU-05), reachable from the form's
  /// `Delete Link` — same tombstone as the detail page's own delete flow
  /// (`ScheduledPaymentDetailCubit.confirmDelete`), just triggered from one
  /// step further in. Only valid while editing; a brand-new, unsaved
  /// template has nothing to delete yet.
  Future<void> delete() async {
    final id = state.id;
    if (id == null) {
      return;
    }
    emit(state.copyWith(status: ScheduledPaymentFormStatus.saving));
    final result = await _deleteScheduledPayment(id);
    if (isClosed) {
      return;
    }
    switch (result) {
      case Left(value: final failure):
        emit(
          state.copyWith(
            status: ScheduledPaymentFormStatus.ready,
            failure: failure,
          ),
        );
      case Right():
        emit(state.copyWith(status: ScheduledPaymentFormStatus.deleted));
    }
  }

  Future<void> submit() async {
    // Re-entrancy guard (fix 4b): a second tap while the first save is still in
    // flight would create a duplicate cuota and race the success emit. The
    // header CTA is disabled on `isSaving`, but two taps can land in the same
    // frame before the rebuild, so the cubit is the safe place to enforce it.
    if (state.isSaving) {
      return;
    }
    final Result<ScheduledPaymentDraft> validated = _buildDraft();
    final ScheduledPaymentDraft draft;
    switch (validated) {
      case Left(value: final failure):
        emit(state.copyWith(failure: failure));
        return;
      case Right(value: final built):
        draft = built;
    }

    // Fix 4a-ii: a debt cuota cannot be larger than what is still owed. Only
    // enforced when the outstanding travelled in from the debt detail.
    final outstanding = state.debtOutstandingMinor;
    if (outstanding != null && draft.amountMinor > outstanding) {
      emit(
        state.copyWith(
          failure: const ValidationFailure(
            'the cuota cannot exceed the debt balance',
            field: fieldAmountExceedsDebt,
          ),
        ),
      );
      return;
    }

    emit(state.copyWith(status: ScheduledPaymentFormStatus.saving));
    final result = state.isEditing
        ? await _updateScheduledPayment(draft)
        : await _createScheduledPayment(draft);
    if (isClosed) {
      return;
    }

    switch (result) {
      case Left(value: final failure):
        emit(
          state.copyWith(
            status: ScheduledPaymentFormStatus.ready,
            failure: failure,
          ),
        );
      case Right(value: final saved):
        final tagsResult = await _setScheduledPaymentTags(
          saved.id,
          state.tagIds.toList(),
        );
        if (isClosed) {
          return;
        }
        if (tagsResult case Left(value: final failure)) {
          emit(
            state.copyWith(
              status: ScheduledPaymentFormStatus.ready,
              failure: failure,
            ),
          );
          return;
        }
        emit(state.copyWith(status: ScheduledPaymentFormStatus.saved));
    }
  }

  Result<ScheduledPaymentDraft> _buildDraft() {
    final accountId = state.accountId;
    if (accountId == null) {
      return const Left(
        ValidationFailure(
          'an account is required',
          field: ScheduledPaymentDraft.fieldAccountId,
        ),
      );
    }
    final amountMinor = MoneyFormatter.parseMinor(state.amountText) ?? 0;

    // While editing, the date field displays `firstPaymentDate` (see
    // `load()`), not the live `nextDate` cursor — so an edit-and-save that
    // never touches the date must resubmit the cursor untouched instead of
    // resetting it back to the first payment date. Only an explicit edit
    // (`nextDateChanged`, HU-05's "modificar ... la fecha") overrides it.
    final effectiveNextDate = state.isEditing &&
            !state.nextDateEdited &&
            state.originalNextDate != null
        ? state.originalNextDate!
        : state.nextDate;

    return ScheduledPaymentDraft(
      id: state.id,
      accountId: accountId,
      categoryId: state.categoryId,
      categoryKind: state.categoryKind,
      amountMinor: amountMinor,
      currency: state.currency,
      type: state.type,
      note: state.note,
      transferAccountId: state.transferAccountId,
      frequency: state.frequency,
      interval: state.interval,
      nextDate: effectiveNextDate,
      endDate: state.endDate,
      requiresConfirmation: state.requiresConfirmation,
      tagIds: state.tagIds.toList(),
      debtId: state.debtId,
      reminderLeadDays: state.reminder?.leadDays,
    ).validated();
  }
}
