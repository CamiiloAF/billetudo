import 'package:billetudo/core/crash/noop_crash_reporter.dart';
import 'package:billetudo/core/database/app_database.dart' hide DebtDirection;
import 'package:billetudo/core/error/result.dart';
import 'package:billetudo/features/debts/data/datasources/debts_local_datasource.dart';
import 'package:billetudo/features/debts/data/repositories/debt_repository_impl.dart';
import 'package:billetudo/features/debts/domain/entities/debt.dart';
import 'package:billetudo/features/debts/domain/entities/debt_draft.dart';
import 'package:billetudo/features/debts/domain/services/debt_balance_calculator.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

/// Data-layer coverage of "vincular un movimiento ya registrado"
/// (`link-existing-movement-to-new-debt`) against a real in-memory Drift db.
///
/// The load-bearing invariants:
///  - the debt stores `principalMinor == 0` and `initialTransactionId`, so the
///    linked movement's amount is the opening figure, counted exactly once;
///  - linking inserts **no** new `Transaction` and rewrites only `debtId` +
///    `updatedAt` on the existing one (no account moves, amount/currency/
///    category/note/countsInBudget stay verbatim);
///  - a movement that stopped being eligible (claimed by another writer,
///    trashed) makes the whole atomic write roll back and surfaces as a
///    `ValidationFailure`, never a `DatabaseFailure`.
void main() {
  late AppDatabase db;
  late DebtsLocalDatasource local;
  late DebtRepositoryImpl repository;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    local = DebtsLocalDatasource(db);
    repository = DebtRepositoryImpl(
      local,
      const DebtBalanceCalculator(),
      const NoopCrashReporter(),
    );
  });

  tearDown(() => db.close());

  Future<Account> createAccount() => db.into(db.accounts).insertReturning(
        AccountsCompanion.insert(
          name: 'Efectivo',
          type: AccountType.cash,
          currency: 'COP',
        ),
      );

  Future<Category> createCategory() => db.into(db.categories).insertReturning(
        CategoriesCompanion.insert(
            name: 'Préstamos', kind: CategoryKind.income),
      );

  /// The movement the user already recorded by hand — the one that will become
  /// the debt's opening record.
  Future<Transaction> createMovement({
    required String accountId,
    String? categoryId,
    EntryType type = EntryType.income,
    int amountMinor = 4200000,
    String currency = 'COP',
    DateTime? date,
    String? note,
    bool countsInBudget = false,
    DateTime? deletedAt,
  }) =>
      db.into(db.transactions).insertReturning(
            TransactionsCompanion.insert(
              accountId: accountId,
              categoryId: Value(categoryId),
              amountMinor: amountMinor,
              currency: currency,
              type: type,
              date: date ?? DateTime(2026, 3, 1),
              note: Value(note),
              countsInBudget: Value(countsInBudget),
              deletedAt: Value(deletedAt),
              updatedAt: const Value(0),
            ),
          );

  DebtDraft draft({
    String name = 'Crédito carro',
    int principalMinor = 999999,
    DebtDirection direction = DebtDirection.iOwe,
    DateTime? startDate,
  }) =>
      DebtDraft(
        name: name,
        direction: direction,
        // Deliberately different from the movement's amount: D1 says the typed
        // figure is neither stored nor compared, the movement's wins.
        principalMinor: principalMinor,
        currency: 'COP',
        startDate: startDate ?? DateTime(2026, 1, 1),
      );

  test(
    'enlaza el movimiento como registro inicial: deuda en 0, el monto del '
    'movimiento cuenta una sola vez',
    () async {
      final account = await createAccount();
      final category = await createCategory();
      final movement = await createMovement(
        accountId: account.id,
        categoryId: category.id,
        note: 'Crédito del carro',
      );
      // Snapshot the account so "linking moves no money" is asserted on the row
      // itself, not just inferred from the absence of a new transaction.
      final accountBefore = await (db.select(db.accounts)
            ..where((a) => a.id.equals(account.id)))
          .getSingle();

      final result = await repository.createDebtWithLinkedMovement(
        draft: draft(),
        transactionId: movement.id,
      );

      final debt = result.getOrElse((_) => throw StateError('expected debt'));
      expect(debt.name, 'Crédito carro');
      expect(debt.principalMinor, 0, reason: 'el principal persistido es 0');
      expect(debt.initialTransactionId, movement.id);
      expect(debt.startDate, DateTime(2026, 1, 1));

      final all = await db.select(db.transactions).get();
      expect(
        all,
        hasLength(1),
        reason: 'no se inserta ninguna Transaction extra',
      );
      final linked = all.single;
      expect(linked.id, movement.id);
      expect(linked.debtId, debt.id);
      expect(linked.updatedAt, greaterThan(movement.updatedAt));
      // Everything else about the movement is untouched.
      expect(linked.accountId, account.id);
      expect(linked.amountMinor, 4200000);
      expect(linked.currency, 'COP');
      expect(linked.type, EntryType.income);
      expect(linked.date, DateTime(2026, 3, 1));
      expect(linked.categoryId, category.id);
      expect(linked.note, 'Crédito del carro');
      expect(linked.countsInBudget, isFalse);

      final balance = await repository.getBalance(debt.id);
      expect(
        balance.getOrElse((_) => throw StateError('balance')).outstandingMinor,
        4200000,
        reason: 'el monto enlazado es el saldo de apertura, una sola vez',
      );

      // Enlazar no mueve ninguna cuenta: el dinero ya estaba registrado. La fila
      // queda byte a byte igual (incluido `updatedAt`, que delataría cualquier
      // escritura), y no se sintetiza ningún asiento de deuda.
      final accountAfter = await (db.select(db.accounts)
            ..where((a) => a.id.equals(account.id)))
          .getSingle();
      expect(
        accountAfter,
        accountBefore,
        reason: 'enlazar un movimiento no toca la cuenta',
      );
      expect(
        await db.select(db.debtEntries).get(),
        isEmpty,
        reason: 'sin registro inicial nuevo no hay asiento de deuda',
      );
    },
  );

  test('crear sin registro sigue guardando el principal en el draft', () async {
    final result = await repository.createDebt(
      draft(principalMinor: 4200000),
    );
    final debt = result.getOrElse((_) => throw StateError('debt'));

    expect(debt.principalMinor, 4200000);
    expect(debt.initialTransactionId, isNull);
    expect(await db.select(db.transactions).get(), isEmpty);
  });

  test('un movimiento en la papelera no es candidato', () async {
    final account = await createAccount();
    final movement = await createMovement(
      accountId: account.id,
      deletedAt: DateTime(2026, 3, 2),
    );

    final result = await repository.getOpeningMovementCandidate(movement.id);

    expect(result.getLeft().toNullable(), isA<NotFoundFailure>());
  });

  test('un movimiento inexistente no es candidato', () async {
    final result = await repository.getOpeningMovementCandidate('missing');

    expect(result.getLeft().toNullable(), isA<NotFoundFailure>());
  });

  test(
    'conflicto de carrera: el guard no matchea, se revierte la deuda y el '
    'movimiento conserva su debtId previo',
    () async {
      final account = await createAccount();
      final movement = await createMovement(accountId: account.id);

      // Another writer claims the movement first — what a race looks like by
      // the time the guarded write runs.
      final winner = await repository.createDebt(
        draft(name: 'Deuda ganadora', principalMinor: 100000),
      );
      final winnerDebt = winner.getOrElse((_) => throw StateError('winner'));
      await repository.linkTransactionToDebt(
        transactionId: movement.id,
        debtId: winnerDebt.id,
      );

      final failed = await repository.createDebtWithLinkedMovement(
        draft: draft(name: 'Deuda perdedora'),
        transactionId: movement.id,
      );

      final failure = failed.getLeft().toNullable();
      expect(
        failure,
        isA<ValidationFailure>(),
        reason: 'perder la carrera es un flujo esperado, no un '
            'DatabaseFailure',
      );
      expect(
        (failure! as ValidationFailure).field,
        'transactionId',
      );

      final debts = await db.select(db.debts).get();
      expect(
        debts,
        hasLength(1),
        reason: 'la inserción de la deuda perdedora se revierte',
      );
      expect(debts.single.id, winnerDebt.id);
      expect(debts.single.name, 'Deuda ganadora');

      final row = await (db.select(db.transactions)
            ..where((t) => t.id.equals(movement.id)))
          .getSingle();
      expect(
        row.debtId,
        winnerDebt.id,
        reason: 'el movimiento conserva el debtId que ya tenía',
      );
    },
  );

  test(
    'la escritura re-guarda la elegibilidad: un movimiento en la papelera '
    'revierte la deuda',
    () async {
      final account = await createAccount();
      final movement = await createMovement(
        accountId: account.id,
        deletedAt: DateTime(2026, 3, 2),
      );

      final result = await repository.createDebtWithLinkedMovement(
        draft: draft(),
        transactionId: movement.id,
      );

      expect(result.getLeft().toNullable(), isA<ValidationFailure>());
      expect(
        await db.select(db.debts).get(),
        isEmpty,
        reason: 'nada queda escrito cuando el guard no matchea',
      );
      final row = await (db.select(db.transactions)
            ..where((t) => t.id.equals(movement.id)))
          .getSingle();
      expect(row.debtId, isNull);
    },
  );
}
