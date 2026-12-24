import 'package:billetudo/core/error/result.dart';
import 'package:billetudo/features/capture/domain/entities/duplicate_candidate.dart';
import 'package:billetudo/features/capture/domain/entities/issuer_catalog_entry.dart';
import 'package:billetudo/features/capture/domain/entities/pending_capture.dart';
import 'package:billetudo/features/capture/domain/usecases/find_duplicate_candidates.dart';
import 'package:billetudo/features/transactions/domain/entities/transaction.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import '../../capture_mocks.dart';

void main() {
  late MockPendingCaptureRepository repository;
  late MockIssuerSettingsRepository issuers;
  late FindDuplicateCandidates findCandidates;

  const wallet = 'com.google.android.apps.walletnfcrel';
  const bank = 'com.nu.production';
  const otherBank = 'com.bbva.nxt_col';

  final postedAt = DateTime(2026, 9, 1, 12);

  setUpAll(registerCaptureFallbacks);

  Transaction transaction({
    String accountId = 'account-1',
    DateTime? date,
    TransactionType type = TransactionType.expense,
  }) =>
      Transaction(
        id: 'tx-1',
        accountId: accountId,
        amountMinor: 4590000,
        currency: 'COP',
        type: type,
        // Same calendar day as the capture: the only thing the transaction
        // rule cares about besides the 2h grace (a transaction 20h earlier
        // would cross midnight and be correctly rejected now).
        date: date ?? postedAt.subtract(const Duration(hours: 3)),
        source: TransactionSource.manual,
        createdAt: postedAt,
        updatedAt: postedAt.millisecondsSinceEpoch,
      );

  setUp(() {
    repository = MockPendingCaptureRepository();
    issuers = MockIssuerSettingsRepository();
    findCandidates = FindDuplicateCandidates(repository, issuers);

    when(
      () => repository.findMatchingTransactions(
        amountMinor: any(named: 'amountMinor'),
        currency: any(named: 'currency'),
        around: any(named: 'around'),
        window: any(named: 'window'),
      ),
    ).thenAnswer((_) async => const Right(<Transaction>[]));
    when(
      () => repository.findMatchingCaptures(
        excludeId: any(named: 'excludeId'),
        amountMinor: any(named: 'amountMinor'),
        currency: any(named: 'currency'),
        around: any(named: 'around'),
        window: any(named: 'window'),
      ),
    ).thenAnswer((_) async => const Right(<PendingCapture>[]));
    when(issuers.getIssuerCatalog).thenAnswer(
      (_) async => const Right([
        IssuerCatalogEntry(
          packageName: wallet,
          displayName: 'Google Wallet',
          kind: IssuerKind.wallet,
          enabled: true,
        ),
        IssuerCatalogEntry(
          packageName: bank,
          displayName: 'Nu',
          kind: IssuerKind.bank,
          enabled: true,
        ),
        IssuerCatalogEntry(
          packageName: otherBank,
          displayName: 'BBVA Colombia',
          kind: IssuerKind.bank,
          enabled: true,
        ),
      ]),
    );
  });

  List<DuplicateCandidate> noCandidates(Failure _) =>
      const <DuplicateCandidate>[];

  void stubTransactions(List<Transaction> rows) {
    when(
      () => repository.findMatchingTransactions(
        amountMinor: any(named: 'amountMinor'),
        currency: any(named: 'currency'),
        around: any(named: 'around'),
        window: any(named: 'window'),
      ),
    ).thenAnswer((_) async => Right(rows));
  }

  test(
      'looks a calendar day back for transactions and groups only within 10 '
      'minutes', () async {
    // 26h, not 24h: the bound must cover a 25h DST fall-back day (26h in the
    // zones that shift two hours) so it stays a strict superset of the
    // same-calendar-day rule in every time zone.
    expect(
      FindDuplicateCandidates.transactionLookupWindow,
      const Duration(hours: 26),
    );
    expect(FindDuplicateCandidates.sameMomentGrace, const Duration(hours: 2));

    await findCandidates(buildPendingCapture(sourcePackage: bank));

    verify(
      () => repository.findMatchingTransactions(
        amountMinor: 4590000,
        currency: 'COP',
        around: any(named: 'around'),
        window: FindDuplicateCandidates.transactionLookupWindow,
      ),
    ).called(1);
    verify(
      () => repository.findMatchingCaptures(
        excludeId: 'capture-1',
        amountMinor: 4590000,
        currency: 'COP',
        around: any(named: 'around'),
        window: FindDuplicateCandidates.groupingWindow,
      ),
    ).called(1);
    expect(
      FindDuplicateCandidates.groupingWindow <
          FindDuplicateCandidates.transactionLookupWindow,
      isTrue,
    );
  });

  test('marks a matching transaction as a possible duplicate only', () async {
    when(
      () => repository.findMatchingTransactions(
        amountMinor: any(named: 'amountMinor'),
        currency: any(named: 'currency'),
        around: any(named: 'around'),
        window: any(named: 'window'),
      ),
    ).thenAnswer((_) async => Right([transaction()]));

    final result = await findCandidates(
      buildPendingCapture(suggestedAccountId: 'account-1'),
    );

    final candidates = result.getOrElse(noCandidates);
    expect(candidates, hasLength(1));
    final candidate = candidates.single as TransactionDuplicateCandidate;
    expect(candidate.confidence, DuplicateConfidence.possible);
    expect(candidate.accountMatches, isTrue);
  });

  // The reported production case (2026-11-12): a Nu notice of $20.000 for
  // today at 6:29 a.m. was marked as a possible duplicate of an
  // already-recorded $20.000 expense from two calendar days earlier (41 h,
  // 2468 minutes). The strip then compared two ordinary same-amount movements
  // as if they could be one.
  test('the reported pair 2468 minutes (41 h) apart is not a candidate',
      () async {
    final capturePostedAt = DateTime(2026, 11, 12, 6, 29);
    final earlierTransaction = DateTime(2026, 11, 10, 13, 21);
    expect(
      capturePostedAt.difference(earlierTransaction).inMinutes,
      2468,
    );
    stubTransactions([transaction(date: earlierTransaction)]);

    final result = await findCandidates(
      buildPendingCapture(postedAt: capturePostedAt),
    );

    expect(result.getOrElse(noCandidates), isEmpty);
  });

  test('a transaction earlier the same calendar day is still a candidate',
      () async {
    stubTransactions(
        [transaction(date: postedAt.subtract(const Duration(hours: 8)))]);

    final result = await findCandidates(buildPendingCapture());

    expect(
      result.getOrElse(noCandidates).whereType<TransactionDuplicateCandidate>(),
      hasLength(1),
    );
  });

  // A picked date is stored date-only (midnight), so the local calendar day is
  // the boundary: yesterday's midnight is not the same moment as today's noon.
  test('a date-only transaction on the previous day is not a candidate',
      () async {
    final capturePostedAt = DateTime(2026, 9, 2, 12);
    stubTransactions([transaction(date: DateTime(2026, 9, 1))]);

    final result = await findCandidates(
      buildPendingCapture(postedAt: capturePostedAt),
    );

    expect(result.getOrElse(noCandidates), isEmpty);
  });

  // A purchase at 23:55 notified at 00:05 lands on two calendar days; the 2h
  // grace is what keeps that real case flagged.
  test('a midnight crossing within the grace is still a candidate', () async {
    final capturePostedAt = DateTime(2026, 9, 12, 0, 30);
    stubTransactions([transaction(date: DateTime(2026, 9, 11, 23, 10))]);

    final result = await findCandidates(
      buildPendingCapture(postedAt: capturePostedAt),
    );

    expect(
      result.getOrElse(noCandidates).whereType<TransactionDuplicateCandidate>(),
      hasLength(1),
    );
  });

  // The grace is the only thing besides the calendar day that can make two
  // different days the same moment. Being exactly at the limit counts (a
  // notice delayed by two hours is still plausible); one minute beyond it does
  // not. Both directions are exercised because `_isSameMoment` reads the
  // absolute difference, and a one-sided implementation would still pass a
  // single-direction test.
  group('sameMomentGrace boundary across calendar days', () {
    test('exactly 2h apart in either direction is a candidate', () async {
      // Both pairs straddle midnight, so the calendar day alone rejects them
      // and only the grace can keep them. Using a same-day pair for either
      // direction would pass for the wrong reason.
      final beforeCapture = DateTime(2026, 9, 2, 0, 30);
      final earlier = DateTime(2026, 9, 1, 22, 30);
      final afterCapture = DateTime(2026, 9, 2, 22, 30);
      final later = DateTime(2026, 9, 3, 0, 30);

      expect(
        beforeCapture.difference(earlier),
        FindDuplicateCandidates.sameMomentGrace,
      );
      expect(
        later.difference(afterCapture),
        FindDuplicateCandidates.sameMomentGrace,
      );
      expect(beforeCapture.day, isNot(earlier.day));
      expect(afterCapture.day, isNot(later.day));

      stubTransactions([transaction(date: earlier)]);
      final whenBefore = await findCandidates(
        buildPendingCapture(postedAt: beforeCapture),
      );
      stubTransactions([transaction(date: later)]);
      final whenAfter = await findCandidates(
        buildPendingCapture(postedAt: afterCapture),
      );

      expect(
        whenBefore
            .getOrElse(noCandidates)
            .whereType<TransactionDuplicateCandidate>(),
        hasLength(1),
      );
      expect(
        whenAfter
            .getOrElse(noCandidates)
            .whereType<TransactionDuplicateCandidate>(),
        hasLength(1),
      );
    });

    test('2h 1min apart across midnight is not a candidate', () async {
      final capturePostedAt = DateTime(2026, 9, 2, 0, 31);
      final transactionDate = DateTime(2026, 9, 1, 22, 30);

      expect(
        capturePostedAt.difference(transactionDate),
        FindDuplicateCandidates.sameMomentGrace + const Duration(minutes: 1),
      );
      expect(capturePostedAt.day, isNot(transactionDate.day));
      stubTransactions([transaction(date: transactionDate)]);

      final result = await findCandidates(
        buildPendingCapture(postedAt: capturePostedAt),
      );

      expect(result.getOrElse(noCandidates), isEmpty);
    });
  });

  // The calendar day governs over the clock distance: a capture at 00:05 and a
  // transaction recorded later the same day at 23:50 are 23h45m apart — far
  // beyond the 2h grace — but they are still one calendar day, which is the
  // plausible unit for a date-only transaction.
  test('a transaction later the same calendar day is a candidate ~24h away',
      () async {
    final capturePostedAt = DateTime(2026, 9, 2, 0, 5);
    final transactionDate = DateTime(2026, 9, 2, 23, 50);

    expect(
      capturePostedAt.difference(transactionDate).abs(),
      const Duration(hours: 23, minutes: 45),
    );
    expect(
      capturePostedAt.difference(transactionDate).abs() >
          FindDuplicateCandidates.sameMomentGrace,
      isTrue,
    );
    // The repository query is symmetric (`around ± window`), so this pair is
    // actually returned to the use case: the widest same-calendar-day distance
    // on a normal day is 23h59m59s, a DST fall-back day stretches it to ~25h,
    // and that is why the lookup bound is 26h rather than 24h.
    expect(
      capturePostedAt.difference(transactionDate).abs() <
          FindDuplicateCandidates.transactionLookupWindow,
      isTrue,
    );
    stubTransactions([transaction(date: transactionDate)]);

    final result = await findCandidates(
      buildPendingCapture(postedAt: capturePostedAt),
    );

    expect(
      result.getOrElse(noCandidates).whereType<TransactionDuplicateCandidate>(),
      hasLength(1),
    );
  });

  // Same-direction matches must survive the direction filter: an income
  // capture whose income was already recorded is the duplicate question, not
  // the own-transfer trap the expense-vs-income test covers.
  test('an income transaction is a candidate for an income capture', () async {
    final transactionDate = postedAt.subtract(const Duration(hours: 1));
    stubTransactions([
      transaction(date: transactionDate, type: TransactionType.income),
    ]);

    final result = await findCandidates(
      buildPendingCapture(
        entryType: TransactionType.income,
        suggestedAccountId: 'account-1',
      ),
    );

    final candidates = result.getOrElse(noCandidates);
    expect(candidates, hasLength(1));
    final candidate = candidates.single as TransactionDuplicateCandidate;
    expect(candidate.transaction.type, TransactionType.income);
    expect(candidate.transaction.amountMinor, 4590000);
    expect(candidate.transaction.date, transactionDate);
    expect(candidate.accountMatches, isTrue);
  });

  // No `suggestedAccountId` means the account cannot match — but that is
  // not evidence against the duplicate, so the candidate is still offered and
  // only the "misma cuenta" clause is dropped downstream.
  test('a same-day match without a suggested account is still a candidate',
      () async {
    stubTransactions([transaction(accountId: 'account-1')]);

    final result = await findCandidates(buildPendingCapture());

    final candidates = result.getOrElse(noCandidates);
    expect(candidates, hasLength(1));
    final candidate = candidates.single as TransactionDuplicateCandidate;
    expect(candidate.accountMatches, isFalse);
    expect(candidate.confidence, DuplicateConfidence.possible);
  });

  test('groups the wallet and the bank of one payment with high confidence',
      () async {
    when(
      () => repository.findMatchingCaptures(
        excludeId: any(named: 'excludeId'),
        amountMinor: any(named: 'amountMinor'),
        currency: any(named: 'currency'),
        around: any(named: 'around'),
        window: any(named: 'window'),
      ),
    ).thenAnswer(
      (_) async => Right([
        buildPendingCapture(id: 'capture-2', sourcePackage: wallet),
      ]),
    );

    final result = await findCandidates(
      buildPendingCapture(sourcePackage: bank),
    );

    final candidate =
        result.getOrElse(noCandidates).single as CaptureDuplicateCandidate;
    expect(candidate.confidence, DuplicateConfidence.high);
    expect(candidate.sameIssuer, isFalse);
  });

  test('groups the same issuer notifying twice with high confidence', () async {
    when(
      () => repository.findMatchingCaptures(
        excludeId: any(named: 'excludeId'),
        amountMinor: any(named: 'amountMinor'),
        currency: any(named: 'currency'),
        around: any(named: 'around'),
        window: any(named: 'window'),
      ),
    ).thenAnswer(
      (_) async => Right([
        buildPendingCapture(id: 'capture-2', sourcePackage: bank),
      ]),
    );

    final result = await findCandidates(
      buildPendingCapture(sourcePackage: bank),
    );

    final candidate =
        result.getOrElse(noCandidates).single as CaptureDuplicateCandidate;
    expect(candidate.confidence, DuplicateConfidence.high);
    expect(candidate.sameIssuer, isTrue);
  });

  test('two banks coinciding is a suggestion, not a grouping', () async {
    when(
      () => repository.findMatchingCaptures(
        excludeId: any(named: 'excludeId'),
        amountMinor: any(named: 'amountMinor'),
        currency: any(named: 'currency'),
        around: any(named: 'around'),
        window: any(named: 'window'),
      ),
    ).thenAnswer(
      (_) async => Right([
        buildPendingCapture(id: 'capture-2', sourcePackage: otherBank),
      ]),
    );

    final result = await findCandidates(
      buildPendingCapture(sourcePackage: bank),
    );

    final candidate =
        result.getOrElse(noCandidates).single as CaptureDuplicateCandidate;
    expect(candidate.confidence, DuplicateConfidence.possible);
  });

  // Real case: moving money from one's own Nu to one's own Nequi fires two
  // simultaneous notifications for the same amount — Nu "Enviaste $1,00"
  // (expense) and Nequi "Te enviaron $1" (income). Two real movements in two
  // accounts, not one duplicated.
  test('never groups two captures of opposite money direction', () async {
    when(
      () => repository.findMatchingCaptures(
        excludeId: any(named: 'excludeId'),
        amountMinor: any(named: 'amountMinor'),
        currency: any(named: 'currency'),
        around: any(named: 'around'),
        window: any(named: 'window'),
      ),
    ).thenAnswer(
      (_) async => Right([
        buildPendingCapture(
          id: 'capture-2',
          sourcePackage: otherBank,
          entryType: TransactionType.income,
        ),
      ]),
    );

    final result = await findCandidates(
      buildPendingCapture(
        sourcePackage: bank,
        entryType: TransactionType.expense,
      ),
    );

    expect(result.getOrElse(noCandidates), isEmpty);
  });

  test('the wallet + bank pairing still needs the same direction', () async {
    when(
      () => repository.findMatchingCaptures(
        excludeId: any(named: 'excludeId'),
        amountMinor: any(named: 'amountMinor'),
        currency: any(named: 'currency'),
        around: any(named: 'around'),
        window: any(named: 'window'),
      ),
    ).thenAnswer(
      (_) async => Right([
        buildPendingCapture(
          id: 'capture-2',
          sourcePackage: wallet,
          entryType: TransactionType.income,
        ),
      ]),
    );

    final result = await findCandidates(
      buildPendingCapture(
        sourcePackage: bank,
        entryType: TransactionType.expense,
      ),
    );

    expect(result.getOrElse(noCandidates), isEmpty);
  });

  test('an income transaction is not a candidate for an expense capture',
      () async {
    when(
      () => repository.findMatchingTransactions(
        amountMinor: any(named: 'amountMinor'),
        currency: any(named: 'currency'),
        around: any(named: 'around'),
        window: any(named: 'window'),
      ),
    ).thenAnswer(
      (_) async => Right([
        Transaction(
          id: 'tx-income',
          accountId: 'account-1',
          amountMinor: 4590000,
          currency: 'COP',
          type: TransactionType.income,
          date: postedAt,
          source: TransactionSource.manual,
          createdAt: postedAt,
          updatedAt: postedAt.millisecondsSinceEpoch,
        ),
      ]),
    );

    final result = await findCandidates(
      buildPendingCapture(entryType: TransactionType.expense),
    );

    expect(result.getOrElse(noCandidates), isEmpty);
  });

  test('never merges nor discards on its own', () async {
    await findCandidates(buildPendingCapture());

    verifyNever(
      () => repository.discardCapture(
        any(),
        duplicateOfTransactionId: any(named: 'duplicateOfTransactionId'),
      ),
    );
    verifyNever(
      () => repository.confirmCapture(
        captureId: any(named: 'captureId'),
        draft: any(named: 'draft'),
      ),
    );
  });

  test('propagates a lookup failure', () async {
    when(
      () => repository.findMatchingTransactions(
        amountMinor: any(named: 'amountMinor'),
        currency: any(named: 'currency'),
        around: any(named: 'around'),
        window: any(named: 'window'),
      ),
    ).thenAnswer((_) async => const Left(DatabaseFailure('unavailable')));

    final result = await findCandidates(buildPendingCapture());

    expect(result.isLeft(), isTrue);
  });
}
