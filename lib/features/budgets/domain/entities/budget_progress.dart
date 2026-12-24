import 'package:equatable/equatable.dart';

/// How a budget is doing over one period window (HU-04). Pure arithmetic on
/// integer cents; the sign of [remainingMinor] tells over- from under-spend.
class BudgetProgress extends Equatable {
  const BudgetProgress({
    required this.amountMinor,
    required this.spentMinor,
    required this.daysLeft,
    this.scheduledMinor = 0,
  });

  /// The budget's assigned amount for the period, in cents.
  final int amountMinor;

  /// Total expense matched to the budget in the window, in cents.
  final int spentMinor;

  /// Whole days left in the window (0 for a closed/past window).
  final int daysLeft;

  /// Projected but not-yet-materialized scheduled-payment expense inside the
  /// window (HU-12): future dates projected from a template's cadence, plus
  /// occurrences already registered as `pending` awaiting confirmation. Never
  /// double-counts a date already in [spentMinor] (that one materialized as a
  /// `Transaction` instead). Always `0` for a past window.
  final int scheduledMinor;

  /// `amountMinor - spentMinor`. Negative when overspent (HU-04).
  int get remainingMinor => amountMinor - spentMinor;

  /// Spent as a fraction of the amount. `0` guards a non-positive amount so the
  /// UI never divides by zero; an amount of 0 with any spend reads as full.
  double get fraction {
    if (amountMinor <= 0) {
      return spentMinor > 0 ? 1 : 0;
    }
    return spentMinor / amountMinor;
  }

  /// Spent as a whole percentage (can exceed 100 when overspent).
  int get percent => (fraction * 100).round();

  /// `spentMinor + scheduledMinor` as a fraction of the amount, same
  /// non-clamped convention as [fraction] (HU-12) — this is *not* what the bar
  /// draws for the "programado" segment, see [scheduledFraction].
  double get committedFraction {
    if (amountMinor <= 0) {
      return spentMinor + scheduledMinor > 0 ? 1 : 0;
    }
    return (spentMinor + scheduledMinor) / amountMinor;
  }

  /// The "programado" segment's own width, as a fraction of the amount,
  /// clamped to whatever room [fraction] left so the spent+programado
  /// segments never overlap past 100% of the bar (HU-12, criterion 5): the
  /// bar draws them contiguous, not stacked.
  double get scheduledFraction {
    if (amountMinor <= 0 || scheduledMinor <= 0) {
      return 0;
    }
    final spentFraction = fraction < 0 ? 0.0 : fraction;
    final remaining = 1 - spentFraction;
    if (remaining <= 0) {
      return 0;
    }
    final raw = scheduledMinor / amountMinor;
    return raw < remaining ? raw : remaining;
  }

  /// Exclusively driven by [spentMinor] (HU-04, criterion 6): a
  /// spent+programado total past 100% is informative, not a red-flag
  /// overspend — only actual spend is.
  bool get isOverspent => spentMinor > amountMinor;

  /// True when the *projection* (spent + programado) would exceed the budget
  /// while spend itself still does not (HU-12, "riesgo de sobregiro
  /// proyectado"). Mutually exclusive with [isOverspent]: once real spend
  /// crosses 100%, that hero is red for a materialized reason, not a
  /// projected one, and this stays `false`.
  bool get isScheduledOverspendRisk =>
      !isOverspent && scheduledMinor > 0 && committedFraction > 1;

  /// How much the projection in [isScheduledOverspendRisk] would exceed the
  /// budget by, in cents. `0` when not in that state.
  int get scheduledOverageMinor =>
      isScheduledOverspendRisk ? spentMinor + scheduledMinor - amountMinor : 0;

  /// Total spend if every pending scheduled occurrence in the window were
  /// approved: real spend plus the projection. Informative in any state — in
  /// particular it answers "how high would this go" when the budget is
  /// already overspent, where [scheduledOverageMinor] is deliberately 0.
  int get scheduledTotalMinor => spentMinor + scheduledMinor;

  /// How far [scheduledTotalMinor] would exceed the budget, or `0` when it
  /// still fits. Unlike [scheduledOverageMinor] this is not limited to the
  /// not-yet-overspent risk state: it also feeds the overspent hero's
  /// "with scheduled payments" note.
  int get scheduledOverageMinorIfApproved {
    final overage = scheduledTotalMinor - amountMinor;
    return overage > 0 ? overage : 0;
  }

  /// [committedFraction] as a whole percentage, for the "llega a Y% si se
  /// ejecuta" caption (HU-12).
  int get committedPercent => (committedFraction * 100).round();

  /// What would still be free after approving every scheduled occurrence in
  /// the window (bugfix item 10): `remainingMinor - scheduledMinor`, in cents.
  /// Negative when the projection overshoots the budget — that case is the
  /// [isScheduledOverspendRisk] territory, never shown as "free".
  int get freeAfterScheduledMinor => remainingMinor - scheduledMinor;

  @override
  List<Object?> get props =>
      [amountMinor, spentMinor, daysLeft, scheduledMinor];
}
