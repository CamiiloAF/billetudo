import 'package:equatable/equatable.dart';

/// The already-registered movement the user picked to become a new debt's
/// opening record (registro inicial), returned by the picker through
/// `Navigator.pop`.
///
/// It carries the fields the form needs to show the linked movement without
/// another read. The opening figure is derived from [amountMinor] (decision D1)
/// instead of asking the user to type it again.
///
/// The linked band identifies the **movement**, not its account: [note] is its
/// primary label, [categoryName] the fallback one, and the form appends the
/// localized "Movimiento" when both are empty. [date] is the subtitle's anchor
/// (the category rides along there when [note] is what labels the row). Those
/// two labels travel resolved instead of the ids because the form would
/// otherwise need to look up the category name during render.
class DebtOpeningLinkSelection extends Equatable {
  const DebtOpeningLinkSelection({
    required this.transactionId,
    required this.amountMinor,
    required this.date,
    this.note,
    this.categoryName,
  });

  /// UUID of the underlying `Transaction`.
  final String transactionId;

  /// The movement's amount in cents, always positive by schema.
  final int amountMinor;

  /// The day the movement was recorded.
  final DateTime date;

  /// The movement's own note, its primary label in the form. `null` when the
  /// user left it empty.
  final String? note;

  /// The movement's category name, the label used when [note] is empty.
  final String? categoryName;

  @override
  List<Object?> get props => [
        transactionId,
        amountMinor,
        date,
        note,
        categoryName,
      ];
}
