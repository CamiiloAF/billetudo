import 'package:equatable/equatable.dart';

import '../../../../core/error/result.dart';
import '../../../accounts/domain/entities/account_with_balance.dart';
import '../../domain/entities/debt.dart';
import 'debt_opening_link_selection.dart';

/// The lifecycle of the crear/editar deuda form (`dUryC`).
enum DebtFormStatus { loading, ready, saving, saved, deleted, failure }

/// A one-shot sheet the page must open in response to the CTA (item 2 / 2b).
/// Transient: the page clears it (via the cubit) as soon as it is handled, so
/// it never re-triggers on an unrelated rebuild.
sealed class DebtFormPrompt extends Equatable {
  const DebtFormPrompt();
}

/// Item 2: ask whether to create a registro inicial (sheet `EXQfv`).
class DebtChooseRegistroPrompt extends DebtFormPrompt {
  const DebtChooseRegistroPrompt();

  @override
  List<Object?> get props => const [];
}

/// Item 2b: confirm updating the linked opening movement (sheet `hLe9z`),
/// carrying the amounts for the "de $X a $Y" copy.
class DebtConfirmUpdateRegistroPrompt extends DebtFormPrompt {
  const DebtConfirmUpdateRegistroPrompt({
    required this.fromMinor,
    required this.toMinor,
  });

  final int fromMinor;
  final int toMinor;

  @override
  List<Object?> get props => [fromMinor, toMinor];
}

/// The crear/editar deuda form state (HU-01/HU-05 + item 2/2b).
///
/// Money is cents ([amountMinor]); the interest rate is kept as the raw text
/// the user typed and parsed to whole basis points only on submit, so the
/// field round-trips exactly. All validation lives in `DebtDraft.validated()` —
/// the cubit only surfaces the [failedField] it reported.
class DebtFormState extends Equatable {
  const DebtFormState({
    this.status = DebtFormStatus.loading,
    this.id,
    this.direction = DebtDirection.iOwe,
    this.directionBaseline = DebtDirection.iOwe,
    this.amountMinor = 0,
    this.name = '',
    this.counterparty = '',
    this.currency = 'COP',
    this.startDate,
    this.startDateBaseline,
    this.dueDate,
    this.rateText = '',
    this.accrualMode = DebtAccrualMode.manual,
    this.accounts = const [],
    this.initialTransactionId,
    this.openingBaselineMinor = 0,
    this.hasNonOpeningMovements = false,
    this.linkedOpeningMovement,
    this.amountBeforeLinkMinor,
    this.prompt,
    this.failedField,
    this.failure,
  });

  final DebtFormStatus status;

  /// null when creating; the debt id when editing.
  final String? id;

  final DebtDirection direction;

  /// The debt's direction as it was loaded (edit only). Used to detect a
  /// direction-only change so the linked opening movement's type is re-synced
  /// silently (item 2b), without a money-decision sheet.
  final DebtDirection directionBaseline;

  final int amountMinor;
  final String name;
  final String counterparty;
  final String currency;

  /// The day the debt started (HU-01). Required, defaults to today for a new
  /// debt, never in the future. Never cleared by the user.
  final DateTime? startDate;

  /// The debt's start date as it was loaded (edit only). Used to detect a
  /// start-date change so the linked opening movement's date is re-synced
  /// silently (item 2b) — the registro inicial IS the debt's opening event, so
  /// its date always follows `startDate`. `null` when creating.
  final DateTime? startDateBaseline;

  final DateTime? dueDate;
  final String rateText;
  final DebtAccrualMode accrualMode;

  /// Active accounts, for the registro-inicial account picker (item 2). Loaded
  /// once when the form cubit loads, the same pattern `DebtPaymentCubit` uses.
  final List<AccountWithBalance> accounts;

  /// When editing a debt that already has a registro inicial, the id of its
  /// linked opening movement (item 2b). `null` for a classic debt.
  final String? initialTransactionId;

  /// The opening figure the form loaded with — the linked movement's amount
  /// when [initialTransactionId] is set, else the debt's principal. Used on
  /// edit to detect whether the opening balance changed.
  final int openingBaselineMinor;

  /// Whether the debt's ledger (edit only) has any event beyond its opening
  /// (fix 9, scenario 2) — an abono/disbursement/adjustment/accrual, cash or
  /// cash-less. `DebtEventRules` derives a cash event's sign from the debt's
  /// CURRENT `direction` at balance-calculation time, not a stored per-event
  /// sign, so flipping `direction` here would silently reinterpret every such
  /// event's historical meaning. The opening movement itself is exempt: its
  /// `type` gets re-synced to the new direction on save (item 2b), which
  /// preserves its original meaning instead of flipping it. `false` when
  /// creating (irrelevant) or for a debt whose only history is its opening.
  final bool hasNonOpeningMovements;

  /// The already-registered movement the user attached as this new debt's
  /// opening record (create only), or `null`. When set, the opening figure is
  /// this movement's amount and the CTA creates the debt linking it instead of
  /// offering the registro-inicial sheet.
  final DebtOpeningLinkSelection? linkedOpeningMovement;

  /// The opening figure the user had typed before attaching
  /// [linkedOpeningMovement], kept so removing the link restores it instead of
  /// leaving the movement's amount behind.
  final int? amountBeforeLinkMinor;

  /// A sheet the page must open next (item 2 / 2b), or `null`.
  final DebtFormPrompt? prompt;

  /// The `DebtDraft` field the last submit failed on, for the inline error.
  final String? failedField;

  final Failure? failure;

  bool get isEditing => id != null;
  bool get isSaving => status == DebtFormStatus.saving;
  bool get hasInitialMovement => initialTransactionId != null;

  /// Whether the new debt's opening record is an attached existing movement
  /// (create only). The form swaps the editable opening figure for the linked
  /// movement's summary and the CTA skips the registro-inicial sheet.
  bool get hasLinkedOpeningMovement => linkedOpeningMovement != null;

  /// The visible label of [linkedOpeningMovement]: its note, else its category
  /// name. `null` when it has neither, so the form supplies the localized
  /// "Movimiento" fallback — keeping l10n out of the state.
  ///
  /// The band's subtitle is composed by the page: the movement date through
  /// `DebtFormat.dateLong` (with year, per frame `T0kMm`), plus its category
  /// name — via `debtOpeningLinkedSubtitle` — when the note is what labels the
  /// row (so the category does not repeat as the title).
  String? get linkedOpeningMovementTitle {
    final linked = linkedOpeningMovement;
    if (linked == null) {
      return null;
    }
    final note = linked.note;
    if (note != null && note.isNotEmpty) {
      return note;
    }
    final categoryName = linked.categoryName;
    if (categoryName != null && categoryName.isNotEmpty) {
      return categoryName;
    }
    return null;
  }

  DebtFormState copyWith({
    DebtFormStatus? status,
    String? id,
    DebtDirection? direction,
    DebtDirection? directionBaseline,
    int? amountMinor,
    String? name,
    String? counterparty,
    String? currency,
    DateTime? startDate,
    DateTime? startDateBaseline,
    DateTime? Function()? dueDate,
    String? rateText,
    DebtAccrualMode? accrualMode,
    List<AccountWithBalance>? accounts,
    String? Function()? initialTransactionId,
    int? openingBaselineMinor,
    bool? hasNonOpeningMovements,
    DebtOpeningLinkSelection? Function()? linkedOpeningMovement,
    int? Function()? amountBeforeLinkMinor,
    DebtFormPrompt? Function()? prompt,
    String? Function()? failedField,
    Failure? Function()? failure,
  }) =>
      DebtFormState(
        status: status ?? this.status,
        id: id ?? this.id,
        direction: direction ?? this.direction,
        directionBaseline: directionBaseline ?? this.directionBaseline,
        amountMinor: amountMinor ?? this.amountMinor,
        name: name ?? this.name,
        counterparty: counterparty ?? this.counterparty,
        currency: currency ?? this.currency,
        startDate: startDate ?? this.startDate,
        startDateBaseline: startDateBaseline ?? this.startDateBaseline,
        dueDate: dueDate == null ? this.dueDate : dueDate(),
        rateText: rateText ?? this.rateText,
        accrualMode: accrualMode ?? this.accrualMode,
        accounts: accounts ?? this.accounts,
        initialTransactionId: initialTransactionId == null
            ? this.initialTransactionId
            : initialTransactionId(),
        openingBaselineMinor: openingBaselineMinor ?? this.openingBaselineMinor,
        hasNonOpeningMovements:
            hasNonOpeningMovements ?? this.hasNonOpeningMovements,
        linkedOpeningMovement: linkedOpeningMovement == null
            ? this.linkedOpeningMovement
            : linkedOpeningMovement(),
        amountBeforeLinkMinor: amountBeforeLinkMinor == null
            ? this.amountBeforeLinkMinor
            : amountBeforeLinkMinor(),
        prompt: prompt == null ? this.prompt : prompt(),
        failedField: failedField == null ? this.failedField : failedField(),
        failure: failure == null ? this.failure : failure(),
      );

  @override
  List<Object?> get props => [
        status,
        id,
        direction,
        directionBaseline,
        amountMinor,
        name,
        counterparty,
        currency,
        startDate,
        startDateBaseline,
        dueDate,
        rateText,
        accrualMode,
        accounts,
        initialTransactionId,
        openingBaselineMinor,
        hasNonOpeningMovements,
        linkedOpeningMovement,
        amountBeforeLinkMinor,
        prompt,
        failedField,
        failure,
      ];
}
