import '../../../../core/error/result.dart';
import '../../../transactions/domain/entities/transaction.dart'
    show TransactionType;
import '../entities/debt_cash_event.dart';
import '../entities/debt_draft.dart';
import '../entities/debt_opening_movement_candidate.dart';
import 'debt_event_rules.dart';

/// The single implementation of "can this already-registered movement become
/// the opening record of this new debt?".
///
/// `CreateDebtWithLinkedMovement` runs it after reading the candidate and
/// before writing. The write re-applies the same conditions **inside** its Drift
/// transaction (`DebtsLocalDatasource.createDebtWithLinkedMovement`), because a
/// movement can be claimed by another writer, or trashed, between that read and
/// the insert; the SQL guard is only the race backstop, this service stays the
/// source of truth for the rules.
///
/// Eligibility (decision D3 of `link-existing-movement-to-new-debt`):
///  1. the movement is a cash event of the debt's own opening direction
///     (`DebtEventRules.cashEventType(..., kind: disbursement)`), never a
///     transfer;
///  2. it is not already claimed by another debt or by a goal;
///  3. it is in the draft's currency;
///  4. its amount is positive;
///  5. its calendar day is not before the debt's start day.
///
/// Existence/aliveness is not a field rule: the repository read returns a
/// `NotFoundFailure` for a movement that is missing, trashed (`deletedAt`) or
/// tombstoned, the same contract `getDebt` follows.
///
/// The draft's typed `principalMinor` is validated like any other draft but is
/// never compared with [DebtOpeningMovementCandidate.amountMinor]: the
/// movement's own amount is the debt's opening figure (decision D1).
abstract final class DebtOpeningLinkRules {
  /// Failure field for every rejection, so the UI can point at the movement
  /// picker rather than at a text field.
  static const String fieldTransactionId = 'transactionId';

  /// Returns `Right(unit)` when [candidate] is eligible to be the opening
  /// record of the debt described by [draft], or a `ValidationFailure` naming
  /// the first rule it breaks. [draft] must already be `validated()`.
  static Result<Unit> validate({
    required DebtDraft draft,
    required DebtOpeningMovementCandidate candidate,
  }) {
    if (candidate.type == TransactionType.transfer) {
      return const Left(
        ValidationFailure(
          'a transfer cannot be a debt opening movement',
          field: fieldTransactionId,
        ),
      );
    }

    final expectedType = DebtEventRules.cashEventType(
      direction: draft.direction,
      kind: DebtCashEventKind.disbursement,
    );
    if (candidate.type != expectedType) {
      return const Left(
        ValidationFailure(
          'the movement type does not match the debt direction',
          field: fieldTransactionId,
        ),
      );
    }

    if (candidate.debtId != null) {
      return const Left(
        ValidationFailure(
          'the movement is already linked to another debt',
          field: fieldTransactionId,
        ),
      );
    }

    if (candidate.goalId != null) {
      return const Left(
        ValidationFailure(
          'the movement already belongs to a goal',
          field: fieldTransactionId,
        ),
      );
    }

    // Exact equality, matching the SQL guard (`Transactions.currency = draft
    // currency`), so this rule and the write's race backstop accept/reject
    // exactly the same candidates. Case does not need folding: both drafts
    // normalize the code to upper case when validated (`DebtDraft.validated`
    // and `TransactionDraft.validated` do `trim().toUpperCase()`).
    if (candidate.currency != draft.currency) {
      return const Left(
        ValidationFailure(
          'the movement currency does not match the debt currency',
          field: fieldTransactionId,
        ),
      );
    }

    if (candidate.amountMinor <= 0) {
      return const Left(
        ValidationFailure(
          'the movement needs a positive amount',
          field: fieldTransactionId,
        ),
      );
    }

    // Compared by calendar day, so a movement recorded at any time on the start
    // day is eligible. Without a draft startDate the repository stamps "now" as
    // the debt's start date, so today is the floor that will be persisted —
    // same defensive fallback `DebtDraft.validated` uses for the due date.
    final start = draft.startDate ?? DateTime.now();
    final startDay = DateTime(start.year, start.month, start.day);
    final movementDay = DateTime(
      candidate.date.year,
      candidate.date.month,
      candidate.date.day,
    );
    if (movementDay.isBefore(startDay)) {
      return const Left(
        ValidationFailure(
          'the movement is dated before the debt start day',
          field: fieldTransactionId,
        ),
      );
    }

    return const Right(unit);
  }
}
