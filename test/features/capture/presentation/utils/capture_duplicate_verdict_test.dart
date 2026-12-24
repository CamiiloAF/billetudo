import 'package:billetudo/core/l10n/gen/app_localizations.dart';
import 'package:billetudo/features/capture/presentation/cubit/capture_review_item.dart';
import 'package:billetudo/features/capture/presentation/utils/capture_presentation.dart';
import 'package:billetudo/features/transactions/domain/entities/transaction.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// The compare strip's verdict line (`ZUmyl`, HU-07): it must name the
/// coincidence in a unit a person reads — minutes, then hours, then days —
/// instead of printing a raw minute count. The production case that forced
/// this: a capture at 2026-11-12 06:29 vs a transaction at 2026-11-10 13:21
/// (2468 minutes, 41 h) printed "Mismo monto · 2468 minutos antes" for two
/// movements that cannot be the same.
void main() {
  late AppLocalizations es;
  late AppLocalizations en;

  setUpAll(() async {
    es = await AppLocalizations.delegate.load(const Locale('es'));
    en = await AppLocalizations.delegate.load(const Locale('en'));
  });

  CaptureDuplicateView duplicateAt(
    DateTime date, {
    bool accountMatches = false,
  }) =>
      CaptureDuplicateView(
        transactionId: 'tx-1',
        amountMinor: 11525000,
        currency: 'COP',
        type: TransactionType.expense,
        date: date,
        accountMatches: accountMatches,
      );

  String verdict(
          AppLocalizations l10n, DateTime captureDate, DateTime txDate) =>
      captureDuplicateVerdict(
        l10n,
        capturePostedAt: captureDate,
        duplicate: duplicateAt(txDate),
      );

  final captureAt = DateTime(2026, 9, 1, 12);

  group('minutes', () {
    test('prints less than a minute, one minute and 47 minutes', () {
      expect(
        verdict(es, captureAt, captureAt),
        'Mismo monto · Menos de 1 minuto antes',
      );
      expect(
        verdict(es, captureAt, captureAt.subtract(const Duration(minutes: 1))),
        'Mismo monto · 1 minuto antes',
      );
      expect(
        verdict(es, captureAt, captureAt.subtract(const Duration(minutes: 47))),
        'Mismo monto · 47 minutos antes',
      );
    });

    test('keeps the after direction in English', () {
      expect(
        verdict(en, captureAt, captureAt.add(const Duration(minutes: 47))),
        'Same amount · 47 minutes after',
      );
    });
  });

  group('hours', () {
    test('prints 1, 6 and 23 hours before in Spanish', () {
      expect(
        verdict(es, captureAt, captureAt.subtract(const Duration(hours: 1))),
        'Mismo monto · 1 hora antes',
      );
      expect(
        verdict(es, captureAt, captureAt.subtract(const Duration(hours: 6))),
        'Mismo monto · 6 horas antes',
      );
      expect(
        verdict(es, captureAt, captureAt.subtract(const Duration(hours: 23))),
        'Mismo monto · 23 horas antes',
      );
    });

    test('prints the after direction in both locales', () {
      expect(
        verdict(es, captureAt, captureAt.add(const Duration(hours: 6))),
        'Mismo monto · 6 horas después',
      );
      expect(
        verdict(en, captureAt, captureAt.add(const Duration(hours: 1))),
        'Same amount · 1 hour after',
      );
    });
  });

  group('days', () {
    test('prints 2 days before', () {
      expect(
        verdict(es, captureAt, captureAt.subtract(const Duration(days: 2))),
        'Mismo monto · 2 días antes',
      );
    });

    test('prints 1 day after', () {
      expect(
        verdict(en, captureAt, captureAt.add(const Duration(days: 1))),
        'Same amount · 1 day after',
      );
    });

    test('never renders the reported 2468-minute distance as minutes', () {
      final reportedCapture = DateTime(2026, 11, 12, 6, 29);
      final reportedTransaction = DateTime(2026, 11, 10, 13, 21);
      expect(
        reportedCapture.difference(reportedTransaction).inMinutes,
        2468,
      );

      final rendered = verdict(es, reportedCapture, reportedTransaction);

      // 2468 minutes is 41 h, i.e. 1 day and 17 h: the days branch reads the
      // whole days, which is the point — it never prints 2468.
      expect(rendered, 'Mismo monto · 1 día antes');
      expect(rendered, isNot(contains('2468')));
      expect(rendered, isNot(contains('minutos')));
    });
  });

  // The unit must change exactly at the point where the number would become
  // unreadable: 59 minutes stays minutes, 60 becomes an hour — in both
  // directions, since "antes" and "después" read the same magnitude.
  group('minute → hour boundary', () {
    test('59 minutes stays minutes and 60 becomes 1 hour', () {
      expect(
        verdict(es, captureAt, captureAt.subtract(const Duration(minutes: 59))),
        'Mismo monto · 59 minutos antes',
      );
      expect(
        verdict(es, captureAt, captureAt.subtract(const Duration(minutes: 60))),
        'Mismo monto · 1 hora antes',
      );
      expect(
        verdict(es, captureAt, captureAt.add(const Duration(minutes: 59))),
        'Mismo monto · 59 minutos después',
      );
      expect(
        verdict(es, captureAt, captureAt.add(const Duration(minutes: 60))),
        'Mismo monto · 1 hora después',
      );
    });

    test('never prints a minute count of 60 or more', () {
      for (final distance in const [
        Duration(minutes: 60),
        Duration(minutes: 61),
        Duration(hours: 2),
        Duration(hours: 23, minutes: 59),
      ]) {
        for (final rendered in [
          verdict(es, captureAt, captureAt.subtract(distance)),
          verdict(es, captureAt, captureAt.add(distance)),
          verdict(en, captureAt, captureAt.subtract(distance)),
          verdict(en, captureAt, captureAt.add(distance)),
        ]) {
          expect(rendered, isNot(contains('minuto')));
          expect(rendered, isNot(contains('minute')));
        }
      }
    });
  });

  // Same rule one unit up: a whole day is the switch, so 23h59m still reads in
  // hours and 24h becomes "1 día".
  group('hour → day boundary', () {
    test('23h59m stays hours and 24h becomes 1 day, both directions', () {
      expect(
        verdict(
          es,
          captureAt,
          captureAt.subtract(const Duration(hours: 23, minutes: 59)),
        ),
        'Mismo monto · 23 horas antes',
      );
      expect(
        verdict(es, captureAt, captureAt.subtract(const Duration(hours: 24))),
        'Mismo monto · 1 día antes',
      );
      expect(
        verdict(
          es,
          captureAt,
          captureAt.add(const Duration(hours: 23, minutes: 59)),
        ),
        'Mismo monto · 23 horas después',
      );
      expect(
        verdict(es, captureAt, captureAt.add(const Duration(hours: 24))),
        'Mismo monto · 1 día después',
      );
      expect(
        verdict(en, captureAt, captureAt.add(const Duration(hours: 24))),
        'Same amount · 1 day after',
      );
      expect(
        verdict(en, captureAt, captureAt.subtract(const Duration(hours: 24))),
        'Same amount · 1 day before',
      );
    });

    test('truncates within a unit instead of rounding up', () {
      // 1h59m reads "1 hora", never "2 horas": the number describes what
      // already elapsed, so it can never overstate the distance.
      expect(
        verdict(
          es,
          captureAt,
          captureAt.subtract(const Duration(hours: 1, minutes: 59)),
        ),
        'Mismo monto · 1 hora antes',
      );
    });
  });

  group('account clause', () {
    test('names the account only when the transaction account matches', () {
      final withAccount = captureDuplicateVerdict(
        es,
        capturePostedAt: captureAt,
        duplicate: duplicateAt(
          captureAt.subtract(const Duration(minutes: 3)),
          accountMatches: true,
        ),
      );
      final withoutAccount = captureDuplicateVerdict(
        es,
        capturePostedAt: captureAt,
        duplicate: duplicateAt(
          captureAt.subtract(const Duration(minutes: 3)),
        ),
      );

      expect(withAccount, 'Mismo monto · 3 minutos antes · misma cuenta');
      expect(withoutAccount, 'Mismo monto · 3 minutos antes');
      expect(withoutAccount, isNot(contains('misma cuenta')));
    });
  });
}
