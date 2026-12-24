import 'dart:async';
import 'dart:ui' show Locale;

import 'package:drift/drift.dart' show Value;
import 'package:injectable/injectable.dart';

import '../../../../core/crash/crash_reporter.dart';
import '../../../../core/database/app_database.dart' as db;
import '../../../../core/error/result.dart';
import '../../../../core/l10n/app_locale.dart';
import '../../../../core/l10n/gen/app_localizations.dart';
import '../../../transactions/data/models/transaction_mapper.dart';
import '../../../transactions/domain/entities/transaction.dart'
    show TransactionType;
import '../../domain/entities/debt.dart';
import '../../domain/entities/debt_accrual_context.dart';
import '../../domain/entities/debt_balance.dart';
import '../../domain/entities/debt_cash_event.dart';
import '../../domain/entities/debt_detail.dart';
import '../../domain/entities/debt_draft.dart';
import '../../domain/entities/debt_entry.dart';
import '../../domain/entities/debt_entry_draft.dart';
import '../../domain/entities/debt_installment.dart';
import '../../domain/entities/debt_opening_movement_candidate.dart';
import '../../domain/entities/debt_with_balance.dart';
import '../../domain/entities/debts_summary.dart';
import '../../domain/repositories/debt_repository.dart';
import '../../domain/services/debt_balance_calculator.dart';
import '../../domain/services/debt_category_seed.dart';
import '../../domain/services/debt_event_rules.dart';
import '../../domain/services/debt_opening_link_rules.dart';
import '../datasources/debts_local_datasource.dart';
import '../models/debt_cash_event_mapper.dart';
import '../models/debt_entry_mapper.dart';
import '../models/debt_mapper.dart';

/// Drift implementation of [DebtRepository].
///
/// Owns the cross-cutting rules that `updatedAt` is stamped on **every** write
/// (via the mappers' companions) and that deletion is the reversible UX trash
/// (`deletedAt`, HU-05) — cascading onto the debt's `DebtEntries` but never onto
/// its cash `Transaction`s, which were real account movements. The outstanding
/// balance is never stored: it is derived by [DebtBalanceCalculator] from the
/// rows this repository gathers.
@LazySingleton(as: DebtRepository)
class DebtRepositoryImpl implements DebtRepository {
  const DebtRepositoryImpl(this._local, this._calculator, this._crash);

  final DebtsLocalDatasource _local;
  final DebtBalanceCalculator _calculator;
  final CrashReporter _crash;

  /// This runs in `data/`, with no `BuildContext` to read the device's
  /// active locale from — same constraint HU-06 category seeding hit, so it
  /// resolves the language the same way (`AppLocale.resolveLanguageCode`)
  /// instead of hardcoding Spanish.
  static String _openingMovementNote(String debtName) => lookupAppLocalizations(
        Locale(AppLocale.resolveLanguageCode()),
      ).debtOpeningMovementNote(debtName);

  @override
  Stream<Result<DebtsSummary>> watchDebts() => _guardStream(
        _combineLatest(
          [
            _local.watchActiveDebts(),
            _local.watchActiveDebtEntries(),
            _local.watchActiveDebtCashEvents(),
            _local.watchActiveLinkedInstallments(),
          ],
          (values) {
            final debts = values[0]! as List<db.Debt>;
            final entries = values[1]! as List<db.DebtEntry>;
            final cashEvents = values[2]! as List<db.Transaction>;
            final installments = values[3]! as List<db.ScheduledPayment>;

            final entriesByDebt = _groupEntries(entries);
            final cashByDebt = _groupCashEvents(cashEvents);
            final installmentByDebt = _groupInstallments(installments);

            final withBalances = debts.map((row) {
              final debt = DebtMapper.toEntity(row);
              final balance = _calculator.calculate(
                debt: debt,
                entries: entriesByDebt[debt.id] ?? const [],
                cashEvents: cashByDebt[debt.id] ?? const [],
              );
              return DebtWithBalance(
                debt: debt,
                balance: balance,
                installment: installmentByDebt[debt.id],
              );
            }).toList();

            return Right<Failure, DebtsSummary>(
              DebtsSummary.from(withBalances),
            );
          },
        ),
      );

  @override
  Stream<Result<DebtDetail>> watchDebtDetail(String debtId) => _guardStream(
        _combineLatest(
          [
            _local.watchDebt(debtId),
            _local.watchDebtEntries(debtId),
            _local.watchDebtCashEvents(debtId),
            _local.watchLinkedInstallment(debtId),
          ],
          (values) {
            final debtRow = values[0] as db.Debt?;
            if (debtRow == null) {
              return Left<Failure, DebtDetail>(
                NotFoundFailure('debt "$debtId" does not exist'),
              );
            }
            final entries = (values[1]! as List<db.DebtEntry>)
                .map(DebtEntryMapper.toEntity)
                .toList();
            final cashEvents = (values[2]! as List<db.Transaction>)
                .map(DebtCashEventMapper.toEntity)
                .toList();
            final installmentRow = values[3] as db.ScheduledPayment?;
            final debt = DebtMapper.toEntity(debtRow);

            return Right<Failure, DebtDetail>(
              DebtDetail(
                debt: debt,
                balance: _calculator.calculate(
                  debt: debt,
                  entries: entries,
                  cashEvents: cashEvents,
                ),
                ledger: _calculator.buildLedger(
                  debt: debt,
                  entries: entries,
                  cashEvents: cashEvents,
                ),
                installment: installmentRow == null
                    ? null
                    : DebtInstallment(
                        scheduledPaymentId: installmentRow.id,
                        amountMinor: installmentRow.amountMinor,
                        nextDate: installmentRow.nextDate,
                        currency: installmentRow.currency,
                      ),
              ),
            );
          },
        ),
      );

  @override
  FutureResult<Debt> getDebt(String id) => _guard(() async {
        final row = await _local.getDebt(id);
        if (row == null) {
          return Left(NotFoundFailure('debt "$id" does not exist'));
        }
        return Right(DebtMapper.toEntity(row));
      });

  @override
  FutureResult<DebtBalance> getBalance(String debtId) => _guard(() async {
        final row = await _local.getDebt(debtId);
        if (row == null) {
          return Left(NotFoundFailure('debt "$debtId" does not exist'));
        }
        final debt = DebtMapper.toEntity(row);
        final entries = (await _local.getDebtEntries(debtId))
            .map(DebtEntryMapper.toEntity)
            .toList();
        final cashEvents = (await _local.getDebtCashEvents(debtId))
            .map(DebtCashEventMapper.toEntity)
            .toList();
        return Right(
          _calculator.calculate(
            debt: debt,
            entries: entries,
            cashEvents: cashEvents,
          ),
        );
      });

  @override
  FutureResult<DebtAccrualContext> getAccrualContext(String debtId) =>
      _guard(() async {
        final balanceResult = await getBalance(debtId);
        return balanceResult.fold<FutureResult<DebtAccrualContext>>(
          (failure) async => Left(failure),
          (balance) async {
            // getBalance already proved the debt is alive.
            final debt = DebtMapper.toEntity((await _local.getDebt(debtId))!);
            final lastAccrual = await _local.lastAccrualDate(debtId);
            return Right(
              DebtAccrualContext(
                debt: debt,
                rawOutstandingMinor: balance.rawOutstandingMinor,
                lastAccrualDate: lastAccrual,
              ),
            );
          },
        );
      });

  @override
  FutureResult<Debt> createDebt(DebtDraft draft) => _guard(() async {
        final now = DateTime.now();
        final row = await _local.insertDebt(
          DebtMapper.toInsertCompanion(draft, now: now),
        );
        return Right(DebtMapper.toEntity(row));
      });

  @override
  FutureResult<Debt> createDebtWithOpeningMovement({
    required DebtDraft draft,
    required String accountId,
    required DateTime date,
  }) =>
      _guard(() async {
        final now = DateTime.now();
        final type = DebtEventRules.cashEventType(
          direction: draft.direction,
          kind: DebtCashEventKind.disbursement,
        );
        // The debt stores a 0 principal; the opening figure lives entirely in
        // the linked movement, so the derived balance is the opening once (not
        // twice).
        final debtCompanion = DebtMapper.toInsertCompanion(draft, now: now)
            .copyWith(principalMinor: const Value(0));
        final movementCompanion = db.TransactionsCompanion.insert(
          accountId: accountId,
          categoryId: Value(DebtCategorySeed.categoryIdFor(draft.direction)),
          amountMinor: draft.principalMinor,
          currency: draft.currency,
          type: TransactionMapper.typeToDb(type),
          date: date,
          note: Value(_openingMovementNote(draft.name)),
          source: const Value(db.TxSource.manual),
          createdAt: Value(now),
          updatedAt: Value(now.millisecondsSinceEpoch),
        );
        final row = await _local.createDebtWithOpeningMovement(
          debtCompanion: debtCompanion,
          movementCompanion: movementCompanion,
          updatedAt: now.millisecondsSinceEpoch,
        );
        return Right(DebtMapper.toEntity(row));
      });

  @override
  FutureResult<DebtOpeningMovementCandidate> getOpeningMovementCandidate(
    String transactionId,
  ) =>
      _guard(() async {
        // `getTransaction` already excludes trashed/tombstoned rows, so a null
        // here means "not available", the same aliveness contract as getDebt.
        final row = await _local.getTransaction(transactionId);
        if (row == null) {
          return Left(
            NotFoundFailure('transaction "$transactionId" does not exist'),
          );
        }
        return Right(_toOpeningCandidate(row));
      });

  @override
  FutureResult<Debt> createDebtWithLinkedMovement({
    required DebtDraft draft,
    required String transactionId,
  }) =>
      _guard(() async {
        final now = DateTime.now();
        // The opening figure lives entirely in the linked movement: the debt
        // stores 0 and points at it, so the derived balance counts it once.
        final debtCompanion =
            DebtMapper.toInsertCompanion(draft, now: now).copyWith(
          principalMinor: const Value(0),
          initialTransactionId: Value(transactionId),
        );
        try {
          final row = await _local.createDebtWithLinkedMovement(
            debtCompanion: debtCompanion,
            transactionId: transactionId,
            expectedType: TransactionMapper.typeToDb(
              DebtEventRules.cashEventType(
                direction: draft.direction,
                kind: DebtCashEventKind.disbursement,
              ),
            ),
            currency: draft.currency,
            startDate: draft.startDate ?? now,
            updatedAt: now.millisecondsSinceEpoch,
          );
          return Right(DebtMapper.toEntity(row));
        } on DebtOpeningLinkConflict {
          // Expected flow, not a database error: the movement stopped being
          // eligible between the eligibility read and this write. The
          // datasource already rolled the debt insert back, so nothing was
          // written.
          return const Left(
            ValidationFailure(
              'the movement is no longer available to be linked',
              field: DebtOpeningLinkRules.fieldTransactionId,
            ),
          );
        }
      });

  @override
  FutureResult<Unit> updateInitialMovementAmount({
    required String transactionId,
    required int amountMinor,
    required TransactionType type,
    DateTime? date,
  }) =>
      _guard(() async {
        final now = DateTime.now();
        final updated = await _local.updateTransactionAmountAndType(
          transactionId: transactionId,
          amountMinor: amountMinor,
          type: TransactionMapper.typeToDb(type),
          date: date,
          updatedAt: now.millisecondsSinceEpoch,
        );
        if (updated == null) {
          return Left(
            NotFoundFailure('transaction "$transactionId" does not exist'),
          );
        }
        return const Right(unit);
      });

  @override
  FutureResult<Debt> updateDebt(DebtDraft draft) => _guard(() async {
        final id = draft.id;
        if (id == null) {
          return const Left(
            ValidationFailure(
              'cannot update a debt without an id',
              field: DebtDraft.fieldId,
            ),
          );
        }
        // A registro-inicial debt keeps its stored principal at 0 — the opening
        // figure lives entirely in the linked movement, so the derived balance
        // is not double-counted. The form validated the user's héroe input
        // (> 0); here we collapse it back for persistence.
        final existing = await _local.getDebt(id);
        if (existing == null) {
          return Left(NotFoundFailure('debt "$id" does not exist'));
        }
        var companion =
            DebtMapper.toUpdateCompanion(draft, now: DateTime.now());
        if (existing.initialTransactionId != null) {
          companion = companion.copyWith(principalMinor: const Value(0));
        }
        final row = await _local.updateDebt(id, companion);
        if (row == null) {
          return Left(NotFoundFailure('debt "$id" does not exist'));
        }
        return Right(DebtMapper.toEntity(row));
      });

  @override
  FutureResult<Unit> deleteDebt(String id) => _guard(() async {
        final now = DateTime.now();
        final row = await _local.updateDebt(
          id,
          DebtMapper.softDeleteCompanion(now: now),
        );
        if (row == null) {
          return Left(NotFoundFailure('debt "$id" does not exist'));
        }
        // HU-05: the solo-deuda entries hide with the debt; the cash
        // Transactions are left untouched.
        await _local.setEntriesDeletedAt(
          id,
          deletedAt: now,
          updatedAt: now.millisecondsSinceEpoch,
        );
        return const Right(unit);
      });

  @override
  FutureResult<Unit> restoreDebt(String id) => _guard(() async {
        final now = DateTime.now();
        final row = await _local.restoreDebt(
          id,
          DebtMapper.restoreCompanion(now: now),
        );
        if (row == null) {
          return Left(NotFoundFailure('debt "$id" does not exist'));
        }
        await _local.setEntriesDeletedAt(
          id,
          deletedAt: null,
          updatedAt: now.millisecondsSinceEpoch,
        );
        return const Right(unit);
      });

  @override
  FutureResult<Unit> closeDebt(String id) => _guard(() async {
        final now = DateTime.now();
        final row = await _local.updateDebt(
          id,
          DebtMapper.closeCompanion(now: now),
        );
        if (row == null) {
          return Left(NotFoundFailure('debt "$id" does not exist'));
        }
        return const Right(unit);
      });

  @override
  FutureResult<Unit> registerCashEvent({
    required String debtId,
    required String accountId,
    required int amountMinor,
    required TransactionType type,
    required String currency,
    required DateTime date,
    required bool countsInBudget,
    String? note,
    String? categoryId,
  }) =>
      _guard(() async {
        final now = DateTime.now();
        await _local.insertCashEvent(
          db.TransactionsCompanion.insert(
            accountId: accountId,
            categoryId: Value(categoryId),
            amountMinor: amountMinor,
            currency: currency,
            type: TransactionMapper.typeToDb(type),
            date: date,
            note: Value(note),
            source: const Value(db.TxSource.manual),
            debtId: Value(debtId),
            countsInBudget: Value(countsInBudget),
            createdAt: Value(now),
            updatedAt: Value(now.millisecondsSinceEpoch),
          ),
        );
        return const Right(unit);
      });

  @override
  FutureResult<DebtEntry> addDebtEntry(DebtEntryDraft draft) =>
      _guard(() async {
        final row = await _local.insertEntry(
          DebtEntryMapper.toInsertCompanion(draft, now: DateTime.now()),
        );
        return Right(DebtEntryMapper.toEntity(row));
      });

  @override
  FutureResult<DebtEntry> getDebtEntry(String id) => _guard(() async {
        final row = await _local.getEntry(id);
        if (row == null) {
          return Left(NotFoundFailure('debt entry "$id" does not exist'));
        }
        return Right(DebtEntryMapper.toEntity(row));
      });

  @override
  FutureResult<DebtEntry> updateDebtEntry({
    required String id,
    required int amountMinor,
    required DateTime entryDate,
    String? note,
  }) =>
      _guard(() async {
        final now = DateTime.now();
        final row = await _local.updateEntry(
          id,
          db.DebtEntriesCompanion(
            amountMinor: Value(amountMinor),
            entryDate: Value(entryDate),
            note: Value(note),
            updatedAt: Value(now.millisecondsSinceEpoch),
          ),
        );
        if (row == null) {
          return Left(NotFoundFailure('debt entry "$id" does not exist'));
        }
        return Right(DebtEntryMapper.toEntity(row));
      });

  @override
  FutureResult<Unit> deleteDebtEntry(String id) => _guard(() async {
        final now = DateTime.now();
        final row = await _local.updateEntry(
          id,
          db.DebtEntriesCompanion(
            deletedAt: Value(now),
            updatedAt: Value(now.millisecondsSinceEpoch),
          ),
        );
        if (row == null) {
          return Left(NotFoundFailure('debt entry "$id" does not exist'));
        }
        return const Right(unit);
      });

  @override
  FutureResult<DebtEntry?> accrueInterestAtomic({
    required String debtId,
    required DebtEntryDraft? Function(DebtAccrualContext context) buildEntry,
  }) =>
      _guard(
        () => _local.transaction<Result<DebtEntry?>>(() async {
          // Re-read inside the transaction: any concurrent call that
          // committed first is now visible here, so `buildEntry` sees the
          // fresh `lastAccrualDate`/outstanding instead of the stale
          // snapshot the use case validated against.
          final contextResult = await getAccrualContext(debtId);
          return contextResult.fold<FutureResult<DebtEntry?>>(
            (failure) async => Left(failure),
            (context) async {
              final draft = buildEntry(context);
              if (draft == null) {
                return const Right(null);
              }
              final row = await _local.insertEntry(
                DebtEntryMapper.toInsertCompanion(draft, now: DateTime.now()),
              );
              return Right(DebtEntryMapper.toEntity(row));
            },
          );
        }),
      );

  @override
  FutureResult<Unit> linkTransactionToDebt({
    required String transactionId,
    required String debtId,
  }) =>
      _guard(() async {
        final debt = await _local.getDebt(debtId);
        if (debt == null) {
          return Left(NotFoundFailure('debt "$debtId" does not exist'));
        }
        final transaction = await _local.getTransaction(transactionId);
        if (transaction == null) {
          return Left(
            NotFoundFailure('transaction "$transactionId" does not exist'),
          );
        }
        final now = DateTime.now();
        // See the interface doc: a repago recibido (owedToMe + income) forces
        // countsInBudget = true on link, same semantics as registerCashEvent.
        // Every other combination leaves it as-is (Value.absent()).
        final forceCountsInBudget = DebtEventRules.countsInBudgetFor(
          direction: DebtMapper.toEntity(debt).direction,
          type: TransactionMapper.typeToDomain(transaction.type),
        );
        final linked = await _local.linkTransaction(
          transactionId,
          db.TransactionsCompanion(
            debtId: Value(debtId),
            countsInBudget: forceCountsInBudget
                ? const Value(true)
                : const Value.absent(),
            updatedAt: Value(now.millisecondsSinceEpoch),
          ),
        );
        if (linked == null) {
          return Left(
            NotFoundFailure('transaction "$transactionId" does not exist'),
          );
        }
        return const Right(unit);
      });

  /// Projects a stored movement onto the narrow shape the opening-link rules
  /// judge. A domain-level mapper would pay for itself with a second consumer;
  /// today the only one is [getOpeningMovementCandidate].
  DebtOpeningMovementCandidate _toOpeningCandidate(db.Transaction row) =>
      DebtOpeningMovementCandidate(
        id: row.id,
        amountMinor: row.amountMinor,
        currency: row.currency,
        type: TransactionMapper.typeToDomain(row.type),
        date: row.date,
        debtId: row.debtId,
        goalId: row.goalId,
      );

  Map<String, List<DebtEntry>> _groupEntries(List<db.DebtEntry> rows) {
    final byDebt = <String, List<DebtEntry>>{};
    for (final row in rows) {
      (byDebt[row.debtId] ??= []).add(DebtEntryMapper.toEntity(row));
    }
    return byDebt;
  }

  /// The nearest upcoming cuota per debt. Rows arrive ordered by `nextDate`
  /// ascending, so the first one seen for a `debtId` is the earliest — mirrors
  /// the detail's `watchLinkedInstallment` (earliest wins). A debt should carry
  /// a single cuota, but this stays defensive if more than one is linked.
  Map<String, DebtInstallment> _groupInstallments(
    List<db.ScheduledPayment> rows,
  ) {
    final byDebt = <String, DebtInstallment>{};
    for (final row in rows) {
      final debtId = row.debtId;
      if (debtId == null || byDebt.containsKey(debtId)) {
        continue;
      }
      byDebt[debtId] = DebtInstallment(
        scheduledPaymentId: row.id,
        amountMinor: row.amountMinor,
        nextDate: row.nextDate,
        currency: row.currency,
      );
    }
    return byDebt;
  }

  Map<String, List<DebtCashEvent>> _groupCashEvents(
    List<db.Transaction> rows,
  ) {
    final byDebt = <String, List<DebtCashEvent>>{};
    for (final row in rows) {
      final debtId = row.debtId;
      if (debtId == null) continue;
      (byDebt[debtId] ??= []).add(DebtCashEventMapper.toEntity(row));
    }
    return byDebt;
  }

  /// Turns any infrastructure exception into a `Failure`, so nothing escapes
  /// the data layer as a raw exception.
  FutureResult<T> _guard<T>(FutureResult<T> Function() body) async {
    try {
      return await body();
    } catch (e, st) {
      // Report so the failure is never silent: dev prints it (NoopCrashReporter
      // in debug), prod ships it to Sentry (SentryCrashReporter).
      await _crash.recordError(e, st, context: 'debts query');
      return Left(
        DatabaseFailure('debts query failed', cause: e, stackTrace: st),
      );
    }
  }

  /// Same for streams: a query error becomes a `Left` **emission** instead of
  /// a stream error, so the cubit can render the error state without the
  /// subscription dying.
  Stream<Result<T>> _guardStream<T>(Stream<Result<T>> source) =>
      source.transform(
        StreamTransformer<Result<T>, Result<T>>.fromHandlers(
          handleData: (data, sink) => sink.add(data),
          handleError: (error, stackTrace, sink) {
            // Same visibility as [_guard]: dev prints, prod ships to Sentry.
            unawaited(
              _crash.recordError(error, stackTrace, context: 'debts stream'),
            );
            sink.add(
              Left(
                DatabaseFailure(
                  'debts stream failed',
                  cause: error,
                  stackTrace: stackTrace,
                ),
              ),
            );
          },
        ),
      );

  /// Hand-rolled `combineLatest` (no rxdart dependency), same helper as
  /// `BudgetRepositoryImpl`: emits once every source has produced a value, then
  /// on every subsequent change to any of them.
  Stream<R> _combineLatest<R>(
    List<Stream<Object?>> streams,
    R Function(List<Object?>) combine,
  ) {
    final latest = List<Object?>.filled(streams.length, null);
    final seen = List<bool>.filled(streams.length, false);
    final subscriptions = <StreamSubscription<Object?>>[];
    late final StreamController<R> controller;
    var open = streams.length;

    controller = StreamController<R>(
      onListen: () {
        for (var i = 0; i < streams.length; i++) {
          final index = i;
          subscriptions.add(
            streams[index].listen(
              (value) {
                latest[index] = value;
                seen[index] = true;
                if (seen.every((element) => element)) {
                  controller.add(combine(List<Object?>.of(latest)));
                }
              },
              onError: controller.addError,
              onDone: () {
                open--;
                if (open == 0) {
                  unawaited(controller.close());
                }
              },
            ),
          );
        }
      },
      onCancel: () async {
        for (final subscription in subscriptions) {
          await subscription.cancel();
        }
      },
    );

    return controller.stream;
  }
}
