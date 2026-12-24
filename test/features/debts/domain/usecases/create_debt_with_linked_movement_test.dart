import 'package:billetudo/core/error/result.dart';
import 'package:billetudo/features/debts/domain/entities/debt.dart';
import 'package:billetudo/features/debts/domain/entities/debt_draft.dart';
import 'package:billetudo/features/debts/domain/entities/debt_opening_movement_candidate.dart';
import 'package:billetudo/features/debts/domain/services/debt_opening_link_rules.dart';
import 'package:billetudo/features/debts/domain/usecases/create_debt_with_linked_movement.dart';
import 'package:billetudo/features/transactions/domain/entities/transaction.dart'
    show TransactionType;
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../debt_test_fixtures.dart';
import 'debt_repository_mock.dart';

/// Contract of `CreateDebtWithLinkedMovement`: validate the draft (and refuse
/// one that carries an id), read the movement, defer the eligibility verdict to
/// `DebtOpeningLinkRules`, and only then delegate the atomic write.
///
/// The rules themselves are covered in
/// `test/features/debts/domain/debt_opening_link_rules_test.dart`, and the
/// atomic write + its race in
/// `test/features/debts/data/debt_opening_link_movement_test.dart`; here the
/// repository is mocked, so every invalid path also proves the write is never
/// attempted.
void main() {
  late MockDebtRepository repository;
  late CreateDebtWithLinkedMovement usecase;

  setUpAll(registerDebtFallbacks);

  setUp(() {
    repository = MockDebtRepository();
    usecase = CreateDebtWithLinkedMovement(repository);
  });

  DebtDraft draft({
    int principalMinor = 4200000,
    String? id,
    DateTime? startDate,
  }) =>
      DebtDraft(
        id: id,
        name: 'Crédito carro',
        direction: DebtDirection.iOwe,
        principalMinor: principalMinor,
        currency: 'COP',
        startDate: startDate ?? DateTime(2026, 1, 1),
      );

  DebtOpeningMovementCandidate candidate({
    int amountMinor = 1500000,
    TransactionType type = TransactionType.income,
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
        date: date ?? DateTime(2026, 2, 1),
        debtId: debtId,
        goalId: goalId,
      );

  void stubCandidate(DebtOpeningMovementCandidate movement) =>
      when(() => repository.getOpeningMovementCandidate('t1'))
          .thenAnswer((_) async => Right(movement));

  void stubWrite() => when(
        () => repository.createDebtWithLinkedMovement(
          draft: any(named: 'draft'),
          transactionId: any(named: 'transactionId'),
        ),
      ).thenAnswer(
        (_) async => Right(
          buildDebt(principalMinor: 0, initialTransactionId: 't1'),
        ),
      );

  void verifyNeverWrites() {
    verifyNever(
      () => repository.getOpeningMovementCandidate(any()),
    );
    verifyNever(
      () => repository.createDebtWithLinkedMovement(
        draft: any(named: 'draft'),
        transactionId: any(named: 'transactionId'),
      ),
    );
  }

  test('delegates the atomic write with the picked movement', () async {
    stubCandidate(candidate());
    stubWrite();

    final result = await usecase(draft: draft(), transactionId: 't1');

    expect(result.isRight(), isTrue);
    final passed = verify(
      () => repository.createDebtWithLinkedMovement(
        draft: captureAny(named: 'draft'),
        transactionId: 't1',
      ),
    ).captured.single as DebtDraft;
    // D1: the typed principal reaches the repository untouched; the repository
    // zeroes it and the movement's amount is what the balance counts. Here the
    // candidate is 1500000 and the typed figure 4200000 — they are never
    // compared, and that is deliberate.
    expect(passed.principalMinor, 4200000);
    expect(passed.name, 'Crédito carro');
  });

  test('rejects an invalid draft before touching the repository', () async {
    final result = await usecase(
      draft: draft(principalMinor: 0),
      transactionId: 't1',
    );

    final failure = result.getLeft().toNullable();
    expect(failure, isA<ValidationFailure>());
    expect(
        (failure! as ValidationFailure).field, DebtDraft.fieldPrincipalMinor);
    verifyNeverWrites();
  });

  test('rejects a draft that already carries an id (this only creates)',
      () async {
    final result = await usecase(
      draft: draft(id: 'existing-debt'),
      transactionId: 't1',
    );

    final failure = result.getLeft().toNullable();
    expect(failure, isA<ValidationFailure>());
    expect((failure! as ValidationFailure).field, DebtDraft.fieldId);
    verifyNeverWrites();
  });

  test('rejects a blank transaction id before reading anything', () async {
    final result = await usecase(draft: draft(), transactionId: '   ');

    final failure = result.getLeft().toNullable();
    expect(failure, isA<ValidationFailure>());
    expect(
      (failure! as ValidationFailure).field,
      DebtOpeningLinkRules.fieldTransactionId,
    );
    verifyNeverWrites();
  });

  test('propagates a movement that does not exist', () async {
    when(() => repository.getOpeningMovementCandidate('t1')).thenAnswer(
      (_) async =>
          const Left(NotFoundFailure('transaction "t1" does not exist')),
    );

    final result = await usecase(draft: draft(), transactionId: 't1');

    expect(result.getLeft().toNullable(), isA<NotFoundFailure>());
    verifyNever(
      () => repository.createDebtWithLinkedMovement(
        draft: any(named: 'draft'),
        transactionId: any(named: 'transactionId'),
      ),
    );
  });

  test('rejects a movement already linked to another debt', () async {
    stubCandidate(candidate(debtId: 'd-other'));

    final result = await usecase(draft: draft(), transactionId: 't1');

    final failure = result.getLeft().toNullable();
    expect(failure, isA<ValidationFailure>());
    expect(
      (failure! as ValidationFailure).field,
      DebtOpeningLinkRules.fieldTransactionId,
    );
    verifyNever(
      () => repository.createDebtWithLinkedMovement(
        draft: any(named: 'draft'),
        transactionId: any(named: 'transactionId'),
      ),
    );
  });

  test('rejects a movement dated before the debt start day', () async {
    stubCandidate(candidate(date: DateTime(2025, 12, 31)));

    final result = await usecase(
      draft: draft(startDate: DateTime(2026, 1, 1)),
      transactionId: 't1',
    );

    final failure = result.getLeft().toNullable();
    expect(failure, isA<ValidationFailure>());
    expect(
      (failure! as ValidationFailure).field,
      DebtOpeningLinkRules.fieldTransactionId,
    );
    verifyNever(
      () => repository.createDebtWithLinkedMovement(
        draft: any(named: 'draft'),
        transactionId: any(named: 'transactionId'),
      ),
    );
  });
}
