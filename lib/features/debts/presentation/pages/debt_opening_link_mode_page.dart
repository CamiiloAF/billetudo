import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/l10n/gen/app_localizations.dart';
import '../../../transactions/domain/entities/transaction_with_details.dart';
import '../../../transactions/presentation/cubit/transactions_list_cubit.dart';
import '../../../transactions/presentation/pages/transactions_page.dart';
import '../../../transactions/presentation/widgets/transactions_link_mode.dart';
import '../../../tutorials/domain/entities/tutorial_key.dart';
import '../../../tutorials/presentation/widgets/tutorial_auto_show.dart';
import '../../domain/entities/debt_cash_event.dart';
import '../../domain/services/debt_event_rules.dart';
import '../cubit/debt_opening_link_draft.dart';
import '../cubit/debt_opening_link_selection.dart';

/// The "enlazar el registro inicial" picker: the existing Movimientos list
/// rendered with a [TransactionsLinkMode] — never a copy of the screen.
///
/// It is a **pure selector**, not a linker: a row tap resolves the page with
/// the chosen movement as a [DebtOpeningLinkSelection], and `DebtFormCubit`
/// performs the actual create-with-link. That keeps the form the single owner
/// of the write and lets it show the movement's note/category/date/amount
/// without another read. The header back button cancels with `null`.
///
/// It returns the value object (not the whole `Transaction`) because the form
/// only needs those fields, and this keeps the page decoupled from the
/// transactions domain entity.
class DebtOpeningLinkModePage extends StatefulWidget {
  const DebtOpeningLinkModePage({required this.draft, super.key});

  /// The debt being created: names it in the banner and drives the filters
  /// (opening direction → movement type, currency, start day).
  final DebtOpeningLinkDraft draft;

  @override
  State<DebtOpeningLinkModePage> createState() =>
      _DebtOpeningLinkModePageState();
}

class _DebtOpeningLinkModePageState extends State<DebtOpeningLinkModePage> {
  /// Guards the pop: a double tap on a row (or a tap racing the back button)
  /// must resolve the route exactly once, never twice.
  bool _resolved = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final draft = widget.draft;
    return TutorialAutoShow(
      tutorialKey: TutorialKey.debtLinkMovement,
      child: TransactionsPage(
        // The FAB is hidden and the ordinary row tap is unused in link mode
        // (taps pick the movement instead), so these are inert stubs.
        onAddTransaction: (_) {},
        onOpenTransaction: (_) async => null,
        linkMode: TransactionsLinkMode(
          // The debt name is optional while creating and this picker sits above
          // the name field, so the banner has a nameless variant instead of
          // rendering "Enlazar el registro inicial de " with a dangling "de".
          bannerTitle: draft.debtName.trim().isEmpty
              ? l10n.debtOpeningLinkBannerTitleNoName
              : l10n.debtOpeningLinkBannerTitle(draft.debtName),
          bannerBody: l10n.debtOpeningLinkBannerBody,
          emptyMessage: l10n.debtOpeningLinkEmptyMessage,
          onCancel: () => _resolve(null),
          onLinkTransaction: (transactionId) async => _select(transactionId),
          // Only the movements that could open this debt are selectable: the
          // disbursement of its own direction ("Yo debo" → ingreso, "Me
          // deben" → gasto), in the debt's currency, and never one dated
          // before the debt started.
          requiredType: DebtEventRules.cashEventType(
            direction: draft.direction,
            kind: DebtCashEventKind.disbursement,
          ),
          notBefore: draft.startDate,
          requiredCurrency: draft.currency,
        ),
      ),
    );
  }

  /// Resolves the picker with [selection] exactly once.
  void _resolve(DebtOpeningLinkSelection? selection) {
    if (_resolved) {
      return;
    }
    _resolved = true;
    Navigator.of(context).pop(selection);
  }

  /// Finds the tapped movement in the list cubit's own state and resolves with
  /// it. The row tap only carries the id; the page needs the movement's
  /// note/category and the amount/date too, and they are already in memory
  /// here.
  void _select(String transactionId) {
    final item = _findTransaction(
      context.read<TransactionsListCubit>().state.items,
      transactionId,
    );
    if (item == null) {
      // The list changed under the tap (deleted/synced away): keep the user on
      // the picker instead of linking a movement that no longer exists.
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).debtOpeningLinkError),
          ),
        );
      return;
    }
    final transaction = item.transaction;
    _resolve(
      DebtOpeningLinkSelection(
        transactionId: transaction.id,
        amountMinor: transaction.amountMinor,
        date: transaction.date,
        note: transaction.note,
        categoryName: item.categoryName,
      ),
    );
  }
}

TransactionWithDetails? _findTransaction(
  List<TransactionWithDetails> items,
  String transactionId,
) {
  for (final item in items) {
    if (item.transaction.id == transactionId) {
      return item;
    }
  }
  return null;
}
