import 'package:billetudo/core/error/result.dart';
import 'package:billetudo/features/debts/domain/entities/debt.dart';
import 'package:billetudo/features/debts/domain/entities/debt_draft.dart';
import 'package:billetudo/features/debts/domain/entities/debt_opening_movement_candidate.dart';
import 'package:billetudo/features/debts/domain/services/debt_opening_link_rules.dart';
import 'package:billetudo/features/transactions/domain/entities/transaction.dart'
    show TransactionType;
import 'package:flutter_test/flutter_test.dart';

/// Pure-domain coverage of the eligibility rules for turning an already
/// registered movement into a new debt's opening record
/// (`link-existing-movement-to-new-debt`, decision D3).
///
/// No mocks and no database: the same `DebtOpeningLinkRules` is what
/// `CreateDebtWithLinkedMovement` runs before writing, so every rejection here
/// is one the user can hit from the picker.
void main() {
  DebtDraft draft({
    DebtDirection direction = DebtDirection.iOwe,
    String currency = 'COP',
    DateTime? startDate,
    bool withStartDate = true,
  }) =>
      DebtDraft(
        name: 'Crédito carro',
        direction: direction,
        principalMinor: 4200000,
        currency: currency,
        startDate: withStartDate ? (startDate ?? DateTime(2026, 1, 1)) : null,
      );

  DebtOpeningMovementCandidate candidate({
    TransactionType type = TransactionType.income,
    int amountMinor = 4200000,
    String currency = 'COP',
    DateTime? date,
    String? debtId,
    String? goalId,
  }) =>
      DebtOpeningMovementCandidate(
        id: 't1',
        amountMinor: amountMinor,
        currency: currency,
        type: type,
        date: date ?? DateTime(2026, 3, 1),
        debtId: debtId,
        goalId: goalId,
      );

  ValidationFailure? validationFailureOf(Result<Unit> result) {
    final failure = result.fold<Failure?>((left) => left, (_) => null);
    return failure is ValidationFailure ? failure : null;
  }

  test('accepts an eligible movement for an "I owe" debt', () {
    final result = DebtOpeningLinkRules.validate(
      draft: draft(),
      candidate: candidate(),
    );

    expect(result.isRight(), isTrue);
  });

  test('accepts an expense for an "owed to me" debt (I lent the money)', () {
    final result = DebtOpeningLinkRules.validate(
      draft: draft(direction: DebtDirection.owedToMe),
      candidate: candidate(type: TransactionType.expense),
    );

    expect(result.isRight(), isTrue);
  });

  test('rejects a movement of the opposite money direction', () {
    final failure = validationFailureOf(
      DebtOpeningLinkRules.validate(
        draft: draft(),
        candidate: candidate(type: TransactionType.expense),
      ),
    );

    expect(failure, isNotNull);
    expect(failure!.field, DebtOpeningLinkRules.fieldTransactionId);
    expect(failure.message, contains('type'));
  });

  test('rejects a transfer outright', () {
    final failure = validationFailureOf(
      DebtOpeningLinkRules.validate(
        draft: draft(),
        candidate: candidate(type: TransactionType.transfer),
      ),
    );

    expect(failure, isNotNull);
    expect(failure!.field, DebtOpeningLinkRules.fieldTransactionId);
    expect(failure.message, contains('transfer'));
  });

  test('rejects a movement already linked to another debt', () {
    final failure = validationFailureOf(
      DebtOpeningLinkRules.validate(
        draft: draft(),
        candidate: candidate(debtId: 'd-other'),
      ),
    );

    expect(failure, isNotNull);
    expect(failure!.field, DebtOpeningLinkRules.fieldTransactionId);
    expect(failure.message, contains('another debt'));
  });

  test('rejects a movement that belongs to a goal', () {
    final failure = validationFailureOf(
      DebtOpeningLinkRules.validate(
        draft: draft(),
        candidate: candidate(goalId: 'g1'),
      ),
    );

    expect(failure, isNotNull);
    expect(failure!.field, DebtOpeningLinkRules.fieldTransactionId);
    expect(failure.message, contains('goal'));
  });

  test('rejects a movement in another currency', () {
    final failure = validationFailureOf(
      DebtOpeningLinkRules.validate(
        draft: draft(),
        candidate: candidate(currency: 'USD'),
      ),
    );

    expect(failure, isNotNull);
    expect(failure!.field, DebtOpeningLinkRules.fieldTransactionId);
    expect(failure.message, contains('currency'));
  });

  test('rejects a currency that differs only in case (exact match, like SQL)',
      () {
    final failure = validationFailureOf(
      DebtOpeningLinkRules.validate(
        draft: draft(),
        candidate: candidate(currency: 'cop'),
      ),
    );

    expect(failure, isNotNull);
    expect(failure!.field, DebtOpeningLinkRules.fieldTransactionId);
    expect(failure.message, contains('currency'));
  });

  test('rejects a non-positive amount', () {
    final failure = validationFailureOf(
      DebtOpeningLinkRules.validate(
        draft: draft(),
        candidate: candidate(amountMinor: 0),
      ),
    );

    expect(failure, isNotNull);
    expect(failure!.field, DebtOpeningLinkRules.fieldTransactionId);
    expect(failure.message, contains('positive amount'));
  });

  test('rejects a movement dated before the debt start day', () {
    final failure = validationFailureOf(
      DebtOpeningLinkRules.validate(
        draft: draft(startDate: DateTime(2026, 3, 1)),
        candidate: candidate(date: DateTime(2026, 2, 28)),
      ),
    );

    expect(failure, isNotNull);
    expect(failure!.field, DebtOpeningLinkRules.fieldTransactionId);
    expect(failure.message, contains('before the debt start day'));
  });

  test('accepts the start day itself, whatever the time of day', () {
    final result = DebtOpeningLinkRules.validate(
      draft: draft(startDate: DateTime(2026, 3, 1, 21, 45)),
      candidate: candidate(date: DateTime(2026, 3, 1, 6, 5)),
    );

    expect(result.isRight(), isTrue);
  });

  test('without a start date the floor is today (the date the repo stamps)',
      () {
    final today = DateTime.now();

    expect(
      DebtOpeningLinkRules.validate(
        draft: draft(withStartDate: false),
        candidate: candidate(date: today),
      ).isRight(),
      isTrue,
    );

    final failure = validationFailureOf(
      DebtOpeningLinkRules.validate(
        draft: draft(withStartDate: false),
        candidate: candidate(date: DateTime(2020, 1, 1)),
      ),
    );
    expect(failure, isNotNull);
    expect(failure!.field, DebtOpeningLinkRules.fieldTransactionId);
  });

  test('D1: the typed principal is not compared with the movement amount', () {
    // The form still validates a positive principal, but the opening figure is
    // entirely the movement's, so any positive draft principal is accepted.
    final result = DebtOpeningLinkRules.validate(
      draft: draft(),
      candidate: candidate(amountMinor: 100),
    );

    expect(result.isRight(), isTrue);
  });
}
