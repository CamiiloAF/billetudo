import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../entities/duplicate_candidate.dart';
import '../entities/issuer_catalog_entry.dart';
import '../entities/pending_capture.dart';
import '../repositories/issuer_settings_repository.dart';
import '../repositories/pending_capture_repository.dart';

/// Finds everything already in the app that may be the same movement as a
/// capture (HU-07), so the user can compare before deciding.
///
/// Two windows, because the two cases are not equally trustworthy:
///  - [transactionLookupWindow] (26h) against transactions the user already
///    recorded. It is **only the query bound** handed to the repository, not
///    the matching rule: it must cover a whole local calendar day (a 25h DST
///    fall-back day included) and [sameMomentGrace], and nothing more.
///  - [groupingWindow] (minutes, strict) against other pending captures. Two
///    cases live here: the same issuer notifying twice (authorization and
///    settlement) and, above all, the wallet + bank pair of one NFC payment.
///    Matching deliberately does **not** require the same `sourcePackage`:
///    paying with Google Wallet produces one notification from the wallet and
///    another from the card's bank, and requiring the same issuer would let
///    them through as two separate movements.
///
/// **The transaction rule is "same moment", not "close enough".** A
/// transaction is a candidate only when its date falls on the same local
/// calendar day as `capture.postedAt`, or within [sameMomentGrace] of it. The
/// reason is that `Transaction.date` is often stored date-only (midnight),
/// because the app's own `DatePickerSheet` returns `DateUtils.dateOnly`; only
/// the untouched default (`clock.now()`) carries a real time. Sub-hour
/// precision is therefore meaningless for a picked date, and the local
/// calendar day is the plausible unit. The grace covers the real sub-day
/// cases: a purchase at 23:55 notified at 00:05, or a notice delayed by
/// minutes.
///
/// The ±48h window this replaced produced a false positive in production: a
/// Nu notice of $20.000 for today at 6:29 a.m. was flagged against an
/// already-recorded $20.000 purchase from 41 hours (2468 minutes) earlier, and
/// the compare strip presented two movements that cannot possibly be the same
/// as if they might be. Two ordinary same-amount movements that far apart are
/// never one movement.
///
/// Accepted tradeoff: a double entry where the user gave the transaction a
/// *different calendar day* is no longer flagged. Precision is prioritized
/// here because the mark is only a suggestion, and every false positive
/// erodes the inbox's trust.
///
/// **Opposite money directions are never candidates for each other, whatever
/// else matches.** Transferring money from one's own Nu to one's own Nequi
/// fires two simultaneous notifications for the same amount: Nu says
/// "Enviaste $1,00" (an expense) and Nequi "Te enviaron $1" (an income).
/// Those are two real movements in two different accounts, not one seen
/// twice, and grouping them would leave both balances wrong. The wallet+bank
/// pairing below only ever applies to two captures of the *same* type, which
/// is what a single card payment actually produces.
///
/// **Nothing is merged or discarded here.** This use case reads and returns;
/// every action stays with the user. A false positive would erase a real
/// expense and unbalance the account with no trace, which is worse than the
/// duplicate it would have avoided.
@injectable
class FindDuplicateCandidates {
  const FindDuplicateCandidates(this._repository, this._issuers);

  /// The query bound handed to
  /// `_repository.findMatchingTransactions(window:)`, nothing more: it must
  /// return every transaction [_isSameMoment] could accept, never candidates
  /// on its own. 26 hours covers the longest local calendar day — a 25-hour
  /// DST fall-back day, and 26 hours in the few zones that shift two — so the
  /// bound stays a strict superset of "same local calendar day" and of
  /// [sameMomentGrace] in every time zone. (24 hours was enough only for
  /// fixed-offset zones like Colombia.)
  static const Duration transactionLookupWindow = Duration(hours: 26);

  /// The real "same movement" rule (see [_isSameMoment]): same local calendar
  /// day, or at most this distance apart. The grace exists for the boundary
  /// cases the calendar day alone misses — a purchase at 23:55 notified at
  /// 00:05, a notice delayed by minutes.
  static const Duration sameMomentGrace = Duration(hours: 2);

  /// Strict, for grouping two captures of the same payment. The NFC payment
  /// and the bank's notice are practically simultaneous.
  static const Duration groupingWindow = Duration(minutes: 10);

  final PendingCaptureRepository _repository;
  final IssuerSettingsRepository _issuers;

  FutureResult<List<DuplicateCandidate>> call(PendingCapture capture) async {
    final transactions = await _repository.findMatchingTransactions(
      amountMinor: capture.amountMinor,
      currency: capture.currency,
      around: capture.postedAt,
      window: transactionLookupWindow,
    );
    if (transactions case Left(value: final failure)) {
      return Left(failure);
    }

    final captures = await _repository.findMatchingCaptures(
      excludeId: capture.id,
      amountMinor: capture.amountMinor,
      currency: capture.currency,
      around: capture.postedAt,
      window: groupingWindow,
    );
    if (captures case Left(value: final failure)) {
      return Left(failure);
    }

    final catalog = await _issuers.getIssuerCatalog();
    final kinds = <String, IssuerKind>{
      for (final issuer in catalog.getOrElse((_) => const []))
        issuer.packageName: issuer.kind,
    };

    return Right(<DuplicateCandidate>[
      for (final other in captures.getOrElse((_) => const []))
        // Opposite directions are two movements, never one duplicated: this
        // is the own-transfer case (Nu "Enviaste" + Nequi "Te enviaron").
        if (other.entryType == capture.entryType)
          CaptureDuplicateCandidate(
            other,
            sameIssuer: other.sourcePackage == capture.sourcePackage,
            // High confidence for the same issuer notifying twice and for the
            // known wallet/bank pairing. Two unrelated issuers coinciding to
            // the minute is not that pattern, so it stays a suggestion.
            confidence: other.sourcePackage == capture.sourcePackage ||
                    _isWalletBankPair(
                      kinds[capture.sourcePackage],
                      kinds[other.sourcePackage],
                    )
                ? DuplicateConfidence.high
                : DuplicateConfidence.possible,
          ),
      for (final transaction in transactions.getOrElse((_) => const []))
        // Same rule as above: an income of the same amount is not the
        // expense this capture describes, so it is not offered as one. And
        // only the same moment counts — see [_isSameMoment].
        if (transaction.type == capture.entryType &&
            _isSameMoment(transaction.date, capture.postedAt))
          TransactionDuplicateCandidate(
            transaction,
            accountMatches: capture.suggestedAccountId != null &&
                transaction.accountId == capture.suggestedAccountId,
          ),
    ]);
  }

  /// Whether [other] can be the same movement as [one]: the same local
  /// calendar day, or close enough that only the clock (a midnight crossing, a
  /// delayed notice) separates them. Date-only transactions — the common case
  /// for a picked date — are only ever matched by the calendar day.
  bool _isSameMoment(DateTime one, DateTime other) {
    final sameCalendarDay = one.year == other.year &&
        one.month == other.month &&
        one.day == other.day;
    return sameCalendarDay || one.difference(other).abs() <= sameMomentGrace;
  }

  /// One of the two issuers is a wallet and the other a bank — the shape of a
  /// single NFC payment seen from both sides. When either package is unknown
  /// to the catalog the answer is "no", never a guess.
  bool _isWalletBankPair(IssuerKind? one, IssuerKind? other) =>
      one != null && other != null && one != other;
}
