import 'package:equatable/equatable.dart';

import '../../../transactions/domain/entities/transaction.dart'
    show TransactionType;

/// The minimal projection of an already-registered `Transaction` that
/// `CreateDebtWithLinkedMovement` needs in order to decide whether it can
/// become a new debt's opening record (registro inicial).
///
/// Deliberately narrow — a debt only cares about:
///  - the movement's money direction ([type]), which must be the disbursement
///    of the debt's own direction;
///  - its magnitude ([amountMinor]), the debt's opening figure;
///  - its [currency] and its calendar day ([date], which cannot predate the
///    debt's start day);
///  - whether another feature already claimed it ([debtId], [goalId]).
///
/// The note, the category and `countsInBudget` are **not** read here: linking a
/// movement to a new debt must leave them untouched.
class DebtOpeningMovementCandidate extends Equatable {
  const DebtOpeningMovementCandidate({
    required this.id,
    required this.amountMinor,
    required this.currency,
    required this.type,
    required this.date,
    this.debtId,
    this.goalId,
  });

  /// UUID of the underlying `Transaction`.
  final String id;

  /// The movement's amount in cents, always positive by schema.
  final int amountMinor;

  /// ISO-4217 code, e.g. 'COP', 'USD'.
  final String currency;

  /// `income` / `expense` / `transfer`. A `transfer` is never eligible.
  final TransactionType type;

  /// The day the movement was recorded. Only its calendar day matters.
  final DateTime date;

  /// Set when the movement already counts towards another debt.
  final String? debtId;

  /// Set when the movement belongs to a savings goal.
  final String? goalId;

  @override
  List<Object?> get props => [
        id,
        amountMinor,
        currency,
        type,
        date,
        debtId,
        goalId,
      ];
}
