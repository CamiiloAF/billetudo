import 'package:equatable/equatable.dart';

import '../../domain/entities/debt.dart';

/// The debt context the "enlazar un registro inicial" picker needs, produced
/// by `DebtFormCubit.openingLinkDraft` and passed as the route's `extra`.
///
/// A plain value object so the picker page and the router never depend on the
/// form cubit/state: the picker only filters movements by the debt's opening
/// direction, its currency and its start day, and names the debt in the
/// banner.
class DebtOpeningLinkDraft extends Equatable {
  const DebtOpeningLinkDraft({
    required this.debtName,
    required this.direction,
    required this.currency,
    required this.startDate,
  });

  /// The debt's name, shown in the picker banner.
  final String debtName;

  /// The debt's direction: a "Yo debo" debt is opened by an income
  /// (disbursement) and a "Me deben" debt by an expense.
  final DebtDirection direction;

  /// ISO-4217 code the debt is denominated in; the opening movement must match
  /// it because its amount becomes the debt's opening figure.
  final String currency;

  /// The debt's start day. A movement dated before it cannot be its opening.
  final DateTime startDate;

  @override
  List<Object?> get props => [debtName, direction, currency, startDate];
}
