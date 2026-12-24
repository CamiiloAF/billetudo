import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/forms/form_error_scroll_controller.dart';
import '../../../../core/forms/keyboard.dart';
import '../../../../core/l10n/gen/app_localizations.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/bottom_sheet_base.dart';
import '../../../../core/widgets/note_autocomplete_field.dart';
import '../../../../core/widgets/sheet_head.dart';
import '../../../../core/widgets/toggle_field.dart';
import '../../../accounts/domain/entities/account.dart';
import '../../../accounts/presentation/cubit/accounts_list_cubit.dart';
import '../../../accounts/presentation/cubit/accounts_list_state.dart';
import '../../../accounts/presentation/utils/show_account_gate_if_needed.dart';
import '../../../accounts/presentation/widgets/account_gate_copy.dart';
import '../../../accounts/presentation/widgets/account_select_row.dart';
import '../../../accounts/presentation/widgets/account_type_avatar.dart';
import '../../../categories/domain/entities/category.dart';
import '../../../tutorials/domain/entities/tutorial_key.dart';
import '../../../tutorials/presentation/widgets/tutorial_auto_show.dart';
import '../../domain/entities/transaction.dart';
import '../../domain/entities/transaction_draft.dart';
import '../cubit/transaction_form_cubit.dart';
import '../cubit/transaction_form_state.dart';
import '../widgets/category_picker/category_quick_picker.dart';
import '../widgets/sheets/edit_impact_warning_sheet.dart';
import '../widgets/sheets/future_date_scheduled_payment_prompt_sheet.dart';
import '../widgets/transaction_amount_fixed_zone.dart';
import '../widgets/transaction_date_field.dart';
import '../widgets/transaction_form_field_button.dart';
import '../widgets/transaction_header_button.dart';
import '../widgets/transaction_tags_field.dart';
import '../widgets/transaction_type_segmented_control.dart';

/// HU-01/02/03/04: the single add/edit form, parametrized by
/// [TransactionFormState.type]. The scroll zone holds the selectors
/// (Segmented Control -> Cuenta(s) -> Categoría -> Fecha -> Nota -> Etiquetas);
/// the amount lives in the anchored Zona Fija at the bottom.
class TransactionFormPage extends StatefulWidget {
  const TransactionFormPage({
    this.onConvertToScheduledPayment,
    this.onSaved,
    this.onDictate,
    super.key,
  });

  /// HU-06/criterion 14: called instead of `cubit.submit()` when the user
  /// accepts turning a future-dated new movement into a scheduled payment.
  /// The router supplies it (it is the only layer that may know about both
  /// features) and is responsible for opening the Pagos Programados form
  /// prefilled from [TransactionFormState] — this page never imports
  /// anything from that feature, so Transacciones' domain stays uncoupled
  /// from it. `null` (e.g. in tests) simply disables the puente: Guardar
  /// always behaves like today.
  final ValueChanged<TransactionFormState>? onConvertToScheduledPayment;

  /// Called right after the movement is saved and this page has popped, with
  /// the state it was saved from.
  ///
  /// Same arrangement as [onConvertToScheduledPayment], and for the same
  /// reason: the router is the only layer allowed to know about two features
  /// at once. It exists so Fase 2 can make its contextual offer of the
  /// notification permission at the one moment it makes sense — just after
  /// the user typed an expense by hand and felt the friction it removes —
  /// without this page importing anything from `capture`. `null` (tests, the
  /// edit route, the capture-dispatch route) simply disables it.
  final ValueChanged<TransactionFormState>? onSaved;

  /// The secondary voice trigger (`17-captura-voz.md` HU-02): the "Dictar"
  /// pill of the amount `Zona Fija`.
  ///
  /// Supplied by the router for the same reason as
  /// [onConvertToScheduledPayment] — it is the only layer allowed to know
  /// both Transacciones and Captura, so this page never imports the capture
  /// feature and Transacciones stays uncoupled from it. It receives the cubit
  /// so it can fill the form in place with `completeFromVoice`; nothing is
  /// ever saved on its own. `null` (e.g. in tests) simply hides the pill.
  final Future<void> Function(
    BuildContext context,
    TransactionFormCubit cubit,
  )? onDictate;

  @override
  State<TransactionFormPage> createState() => _TransactionFormPageState();
}

class _TransactionFormPageState extends State<TransactionFormPage> {
  final FormErrorScrollController _errorScroll = FormErrorScrollController();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TransactionFormCubit, TransactionFormState>(
      listenWhen: (previous, current) =>
          previous.status != current.status ||
          previous.editImpact != current.editImpact ||
          previous.failedField != current.failedField,
      listener: (context, state) async {
        if (state.status == TransactionFormStatus.saved) {
          Navigator.of(context).pop();
          // After the pop, never before: whatever the router opens here must
          // land on the screen the user came back to, not on top of a form
          // that is already leaving.
          widget.onSaved?.call(state);
          return;
        }
        _errorScroll.scrollToField(state.failedField);
        final impact = state.editImpact;
        if (impact != null && impact.hasImpact) {
          final cubit = context.read<TransactionFormCubit>();
          await BottomSheetBase.show<void>(
            context,
            builder: (context) => EditImpactWarningSheet(
              impact: impact,
              onCancel: () {
                cubit.editImpactDismissed();
                _handleClose(context);
              },
              onConfirm: () {
                _handleClose(context);
                unawaited(cubit.submit(confirmed: true));
              },
            ),
          );
        }
      },
      builder: (context, state) {
        final l10n = AppLocalizations.of(context);
        final cubit = context.read<TransactionFormCubit>();
        final colors = context.colors;
        return Scaffold(
          appBar: AppBar(
            leadingWidth: 60,
            leading: Padding(
              padding: const EdgeInsets.only(left: 12),
              child: TransactionHeaderButton(
                icon: LucideIcons.x,
                background: colors.muted,
                foreground: colors.textPrimary,
                tooltip: l10n.commonCancel,
                onPressed: () => _handleClose(context),
              ),
            ),
            title: Text(
              _titleFor(l10n, state),
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: colors.textPrimary,
                  ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: TransactionHeaderButton(
                  icon: LucideIcons.check,
                  background: colors.primary,
                  foreground: colors.onPrimary,
                  tooltip: l10n.commonSave,
                  onPressed: state.status == TransactionFormStatus.saving
                      ? null
                      : () => _handleSave(context, cubit),
                ),
              ),
            ],
          ),
          body: state.status == TransactionFormStatus.loading
              ? const Center(child: CircularProgressIndicator())
              : SafeArea(
                  bottom: false,
                  // `TransactionAmountFixedZone` collapses via its own
                  // `AnimatedSize` (see its doc comment) when the keyboard
                  // inset check below flips `expanded` to false, but that
                  // animation runs on this app's own `motionDuration`,
                  // independently of the OS keyboard's own animation — on a
                  // real device the keyboard inset can shrink the `Column`
                  // below's available height faster than the zone finishes
                  // collapsing, so for a few transient frames it is taller
                  // than what's left. `ClipRect` is the framework's own
                  // suggested fix for exactly that kind of overflow: nothing
                  // is visibly cut in the steady state, only during that
                  // brief cross-fade — verified against a real emulator run
                  // (`RenderFlex overflowed` at this file's old line 142).
                  child: ClipRect(
                    child: Column(
                      children: [
                        Expanded(
                          child: TransactionFormScrollZone(
                            state: state,
                            errorScroll: _errorScroll,
                          ),
                        ),
                        TransactionAmountFixedZone(
                          type: state.type,
                          amountMinor: state.amountMinor,
                          currency: state.currency,
                          entryFractionDigits: state.entryFractionDigits,
                          // `isKeypadVisible` only tracks *this page's* own
                          // Monto/Nota focus split (see its doc comment), so it
                          // stays true — the anchored keypad's default — while
                          // a nested sheet is open, even one whose own field
                          // (e.g. `NewTagSheet`'s "+ Nueva" from Etiquetas,
                          // HU-07) grabs the real system keyboard. `Scaffold`
                          // still resizes this body for that keyboard (its
                          // inset is global, not scoped to the sheet's route),
                          // so the anchored keypad's full height plus that
                          // inset no longer fit — verified against a real
                          // emulator run (`RenderFlex overflowed` at this
                          // file's old line 142). Any live keyboard inset, not
                          // just an on-page Nota focus, must collapse the
                          // keypad to the persistent bar the same way Nota's
                          // focus already does.
                          expanded: state.isKeypadVisible &&
                              MediaQuery.viewInsetsOf(context).bottom == 0,
                          onExpand: cubit.amountFocused,
                          onCollapse: cubit.fieldBlurred,
                          onDigit: cubit.amountDigitPressed,
                          onDecimal: cubit.amountDecimalPressed,
                          onOperator: cubit.amountOperatorPressed,
                          onEquals: cubit.amountEqualsPressed,
                          onBackspace: cubit.amountBackspace,
                          onBackspaceLongPress: cubit.amountCleared,
                          onDictate: widget.onDictate == null
                              ? null
                              : () => unawaited(
                                    widget.onDictate!(context, cubit),
                                  ),
                          amountSpokenText: state.showsAmountAssumption
                              ? state.amountSpokenText
                              : null,
                          errorText: state.failedField ==
                                  TransactionDraft.fieldAmountMinor
                              ? l10n.transactionErrorAmount
                              : null,
                        ),
                      ],
                    ),
                  ),
                ),
        );
      },
    );
  }

  String _titleFor(AppLocalizations l10n, TransactionFormState state) {
    if (state.isEditing) {
      return l10n.transactionFormEditTitle;
    }
    return switch (state.type) {
      TransactionType.expense => l10n.transactionFormNewExpenseTitle,
      TransactionType.income => l10n.transactionFormNewIncomeTitle,
      TransactionType.transfer => l10n.transactionFormNewTransferTitle,
    };
  }

  /// HU-06/criterion 14 + bugfix item 2-i: intercepts Guardar for a
  /// future-dated **new** movement with "¿Es un pago programado?" before
  /// anything is persisted. A normal movement can never carry a future date:
  /// it would hit the account balance today for something that has not
  /// happened yet. So this is a required decision, not a silent path to
  /// `submit()` — accepting hands off to
  /// [TransactionFormPage.onConvertToScheduledPayment];
  /// declining or dismissing the sheet saves nothing and leaves the user on
  /// the form to change the date. Past-dated or editing forms (where
  /// [TransactionFormState.isFutureDate] is false) keep today's behaviour.
  ///
  /// When the puente is not wired
  /// ([TransactionFormPage.onConvertToScheduledPayment] is `null`,
  /// e.g. in isolated tests) there is nothing to convert into, so Guardar
  /// falls back to submitting — the guarantee "no future movement is saved as
  /// normal" holds wherever the router supplies the callback, which is
  /// everywhere in the running app.
  Future<void> _handleSave(
    BuildContext context,
    TransactionFormCubit cubit,
  ) async {
    // Settle the keypad expression first: the future-date bridge reads the
    // amount from this state, and a normal save reads it from the cubit.
    cubit.amountEqualsPressed();
    final state = cubit.state;
    final convert = widget.onConvertToScheduledPayment;
    if (!state.isFutureDate || convert == null) {
      await cubit.submit();
      return;
    }
    final accepted = await FutureDateScheduledPaymentPromptSheet.show(context);
    if (accepted == true) {
      convert(state);
    }
    // Declined or dismissed: intentionally no `submit()`. A future-dated
    // movement is never persisted as a normal transaction.
  }

  void _handleClose(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.home);
    }
  }
}

/// The scrollable selectors of the form — everything but the anchored amount
/// zone. Order and per-type differences follow `transacciones.md`.
///
/// Stateful only to own the Nota field's [FocusNode]: criterion 11 ("Monto y
/// Nota never hold focus at once") is cross-field behaviour that belongs to
/// this form, not to the shared `NoteAutocompleteField` — which only knows
/// about its own suggestions overlay.
class TransactionFormScrollZone extends StatefulWidget {
  const TransactionFormScrollZone({
    required this.state,
    required this.errorScroll,
    super.key,
  });

  final TransactionFormState state;
  final FormErrorScrollController errorScroll;

  @override
  State<TransactionFormScrollZone> createState() =>
      _TransactionFormScrollZoneState();
}

class _TransactionFormScrollZoneState extends State<TransactionFormScrollZone> {
  late final FocusNode _noteFocusNode;

  @override
  void initState() {
    super.initState();
    _noteFocusNode = FocusNode()..addListener(_handleNoteFocusChange);
  }

  void _handleNoteFocusChange() {
    if (_noteFocusNode.hasFocus) {
      context.read<TransactionFormCubit>().noteFocused();
    }
  }

  @override
  void didUpdateWidget(covariant TransactionFormScrollZone oldWidget) {
    super.didUpdateWidget(oldWidget);
    // The amount zone reclaimed focus (e.g. the collapsed bar was tapped):
    // drop the native keyboard so it does not compete with the Keypad.
    if (widget.state.isKeypadVisible &&
        !oldWidget.state.isKeypadVisible &&
        _noteFocusNode.hasFocus) {
      _noteFocusNode.unfocus();
    }
  }

  @override
  void dispose() {
    _noteFocusNode.removeListener(_handleNoteFocusChange);
    _noteFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<TransactionFormCubit>();
    final state = widget.state;
    final errorScroll = widget.errorScroll;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 12),
      children: [
        TransactionTypeSegmentedControl(
          type: state.type,
          onChanged: (type) {
            // Tapping the type pill dismisses the system keyboard (e.g. if the
            // user was in Nota) so it does not linger over the form.
            FocusScope.of(context).unfocus();
            cubit.typeSelected(type);
          },
        ),
        const SizedBox(height: 8),
        if (state.isTransfer) ...[
          TransferAccountsGroup(state: state, errorScroll: errorScroll),
        ] else ...[
          KeyedSubtree(
            key: errorScroll.keyFor(TransactionDraft.fieldAccountId),
            child: AccountPickerField(
              label: l10n.transactionFormAccountLabel,
              selectedId: state.accountId,
              selectedName: state.accountName,
              onSelected: cubit.accountSelected,
              errorText: state.failedField == TransactionDraft.fieldAccountId
                  ? l10n.transactionErrorAccount
                  : null,
            ),
          ),
          const SizedBox(height: 8),
          KeyedSubtree(
            key: errorScroll.keyFor(TransactionDraft.fieldCategoryId),
            child: CategoryQuickPicker(
              kind: state.type == TransactionType.income
                  ? CategoryKind.income
                  : CategoryKind.expense,
              selectedId: state.categoryId,
              accountId: state.accountId,
              onSelected: (category) => cubit.categorySelected(
                category.id,
                category.kind,
                category.name,
              ),
              errorText: state.failedField == TransactionDraft.fieldCategoryId
                  ? l10n.transactionErrorCategory
                  : null,
            ),
          ),
        ],
        const SizedBox(height: 8),
        TransactionDateField(date: state.date, onChanged: cubit.dateChanged),
        const SizedBox(height: 8),
        NoteAutocompleteField(
          label: l10n.transactionFormNoteLabel,
          initialValue: state.note,
          hint: l10n.transactionFormNoteHint,
          focusNode: _noteFocusNode,
          onChanged: cubit.noteChanged,
          // Nota is the form's only system-keyboard text field, so its action
          // is "listo": confirming it just dismisses the keyboard.
          textInputAction: TextInputAction.done,
          onSubmitted: () => FocusScope.of(context).unfocus(),
        ),
        if (state.isTransfer) ...[
          // Section Gap Spacer (Nota -> Toggle): 18px total between the base
          // fields and the optional "cuenta en presupuesto" block, matching
          // the pen's `mdI7m`/`zbkXB`/`Np9SU` spacer (6 here + the 6+6
          // already contributed by the `SizedBox`s around it).
          const SizedBox(height: 6),
          // First time this control renders on a transfer, its own
          // minitutorial explains why a transfer can count in a budget
          // without being an expense (`docs/requirements/
          // 16-minitutoriales.md` HU-02).
          TutorialAutoShow(
            tutorialKey: TutorialKey.budgetableTransfer,
            child: ToggleField(
              icon: LucideIcons.wallet,
              label: l10n.transactionFormCountsInBudgetLabel,
              value: state.countsInBudget,
              hint: state.countsInBudget
                  ? l10n.transactionFormCountsInBudgetHintOn
                  : l10n.transactionFormCountsInBudgetHintOff,
              onChanged: cubit.countsInBudgetChanged,
            ),
          ),
          if (state.countsInBudget) ...[
            const SizedBox(height: 8),
            KeyedSubtree(
              key: errorScroll.keyFor(TransactionDraft.fieldCategoryId),
              child: CategoryQuickPicker(
                kind: CategoryKind.expense,
                selectedId: state.categoryId,
                accountId: state.accountId,
                onSelected: (category) => cubit.categorySelected(
                  category.id,
                  category.kind,
                  category.name,
                ),
                errorText: state.failedField == TransactionDraft.fieldCategoryId
                    ? l10n.transactionErrorCategory
                    : null,
              ),
            ),
          ],
        ] else ...[
          if (state.type == TransactionType.income) ...[
            // budget-income-counts-in-budget: same "¿Incluir en tu
            // presupuesto?" component and copy already used for a
            // transferencia (`Toggle Field`, `gZyEC`, reusable), reused as-is
            // for an ingreso — no Pencil frame exists yet for this specific
            // instance (there is no `pages/transacciones.md` entry for it),
            // but its label/hint are generic enough ("se suma a tus
            // presupuestos y reportes") to apply to either type without a new
            // string. Unlike transfer, income never gates its category on
            // this flag — the category picker above is already mandatory —
            // so no conditional category block follows it here.
            const SizedBox(height: 6),
            ToggleField(
              icon: LucideIcons.wallet,
              label: l10n.transactionFormCountsInBudgetLabel,
              value: state.countsInBudget,
              hint: state.countsInBudget
                  ? l10n.transactionFormCountsInBudgetHintOn
                  : l10n.transactionFormCountsInBudgetHintOff,
              onChanged: cubit.countsInBudgetChanged,
            ),
          ],
          const SizedBox(height: 8),
          TransactionTagsField(
            selectedIds: state.tagIds,
            onChanged: cubit.tagsChanged,
          ),
        ],
      ],
    );
  }
}

/// The transfer's origin/destination accounts plus the swap button, grouped
/// compactly so they read as one block (`Account Swap Group`).
///
/// Hosts a read-only [AccountsListCubit] purely so each account field can prefix
/// its value with the picked account's **type** icon (`nM9ea`) — composing
/// another feature's presentation for display is fine; only reaching into its
/// data/domain internals is not.
class TransferAccountsGroup extends StatelessWidget {
  const TransferAccountsGroup({
    required this.state,
    required this.errorScroll,
    super.key,
  });

  final TransactionFormState state;
  final FormErrorScrollController errorScroll;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          _started(getIt<AccountsListCubit>(), (c) => c.start()),
      child: TransferAccountsGroupBody(state: state, errorScroll: errorScroll),
    );
  }
}

class TransferAccountsGroupBody extends StatelessWidget {
  const TransferAccountsGroupBody({
    required this.state,
    required this.errorScroll,
    super.key,
  });

  final TransactionFormState state;
  final FormErrorScrollController errorScroll;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<TransactionFormCubit>();
    final canSwap = state.accountId != null &&
        state.accountName != null &&
        state.transferAccountId != null &&
        state.transferAccountName != null;
    return BlocBuilder<AccountsListCubit, AccountsListState>(
      builder: (context, accountsState) {
        final iconByAccountId = <String, IconData>{
          for (final entry in accountsState.accounts)
            entry.account.id: entry.account.type.icon,
        };
        return Column(
          children: [
            KeyedSubtree(
              key: errorScroll.keyFor(TransactionDraft.fieldAccountId),
              child: AccountPickerField(
                label: l10n.transactionFormTransferFromLabel,
                selectedId: state.accountId,
                selectedName: state.accountName,
                onSelected: cubit.accountSelected,
                excludingId: state.transferAccountId,
                inlineIcon: iconByAccountId[state.accountId],
                errorText: state.failedField == TransactionDraft.fieldAccountId
                    ? l10n.transactionErrorAccount
                    : null,
              ),
            ),
            const SizedBox(height: 4),
            Align(
              child: TransactionSwapButton(
                enabled: canSwap,
                onSwap: () {
                  // Swapping accounts is a selector action: dismiss the system
                  // keyboard if it was up.
                  FocusScope.of(context).unfocus();
                  final fromId = state.accountId!;
                  final fromName = state.accountName!;
                  final toId = state.transferAccountId!;
                  final toName = state.transferAccountName!;
                  cubit.accountSelected(toId, toName);
                  cubit.transferAccountSelected(fromId, fromName);
                },
              ),
            ),
            const SizedBox(height: 4),
            KeyedSubtree(
              key: errorScroll.keyFor(TransactionDraft.fieldTransferAccountId),
              child: AccountPickerField(
                label: l10n.transactionFormTransferAccountLabel,
                selectedId: state.transferAccountId,
                selectedName: state.transferAccountName,
                onSelected: cubit.transferAccountSelected,
                excludingId: state.accountId,
                inlineIcon: iconByAccountId[state.transferAccountId],
                errorText:
                    state.failedField == TransactionDraft.fieldTransferAccountId
                        ? l10n.transactionErrorTransferAccount
                        : null,
                beforeOpen: () => showAccountGateIfNeeded(
                    context, AccountGateSurface.transfer),
              ),
            ),
          ],
        );
      },
    );
  }
}

/// The circular swap button between the two transfer accounts (`uL7Ux`): a
/// centered 44x44 `muted` wrap with the brand `arrow-down-up`. Greys out while
/// both accounts are not yet picked.
class TransactionSwapButton extends StatelessWidget {
  const TransactionSwapButton({
    required this.enabled,
    required this.onSwap,
    super.key,
  });

  final bool enabled;
  final VoidCallback onSwap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context);
    return Material(
      color: colors.muted,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: enabled ? onSwap : null,
        borderRadius: BorderRadius.circular(18),
        child: Tooltip(
          message: l10n.transactionFormSwapAccounts,
          child: SizedBox(
            width: 44,
            height: 44,
            child: Icon(
              LucideIcons.arrowDownUp,
              size: 20,
              color: enabled ? colors.primary : colors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}

/// A "pick from a bottom sheet" account field, styled as a `Form Field`.
/// Reuses the accounts feature's own `AccountsListCubit` — composing another
/// feature's presentation is fine; only reaching into its `data`/domain
/// internals is not.
class AccountPickerField extends StatelessWidget {
  const AccountPickerField({
    required this.label,
    required this.selectedId,
    required this.selectedName,
    required this.onSelected,
    this.excludingId,
    this.inlineIcon,
    this.errorText,
    this.beforeOpen,
    super.key,
  });

  final String label;
  final String? selectedId;

  /// Rendered instead of the placeholder once a selection exists — without this
  /// the field never shows which account the user picked.
  final String? selectedName;

  final void Function(String id, String name) onSelected;
  final String? excludingId;

  /// The account type icon shown inline before the value. The transfer
  /// fields set it to the picked account's own type icon; Gasto/Ingreso
  /// Cuenta falls back to a plain `wallet` (`SckMF`).
  final IconData? inlineIcon;

  /// Set when the field failed validation (e.g. HU-01 criterion 8: no
  /// account picked).
  final String? errorText;

  /// Runs before the picker sheet opens; resolving to `false` aborts instead
  /// of opening it. The transferencia "destino" field uses this for
  /// `15-gate-cuenta.md`'s account gate: with just one active account total,
  /// the picker (which excludes the "origen" account) would open empty, so
  /// the gate's "segunda cuenta" bridge (`goGwA`) runs first instead.
  final Future<bool> Function()? beforeOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return TransactionFormFieldButton(
      label: label,
      value: selectedName ?? l10n.transactionFormAccountChoose,
      hasValue: selectedName != null,
      inlineIcon: inlineIcon ?? LucideIcons.wallet,
      errorText: errorText,
      onTap: () async {
        if (beforeOpen != null) {
          final canOpen = await beforeOpen!();
          if (!context.mounted || !canOpen) {
            return;
          }
        }
        // Drop the system keyboard before opening the sheet so it does not
        // spring back when the picker closes (device keyboard-UX fix).
        await dismissSystemKeyboard(context);
        if (!context.mounted) {
          return;
        }
        final account = await BottomSheetBase.show<Account>(
          context,
          builder: (context) => BlocProvider(
            create: (context) =>
                _started(getIt<AccountsListCubit>(), (c) => c.start()),
            child: AccountPickerSheetBody(
              excludingId: excludingId,
              selectedId: selectedId,
            ),
          ),
        );
        if (account != null) {
          onSelected(account.id, account.name);
        }
      },
    );
  }
}

/// The account picker sheet body, on the shared `Bottom Sheet Base` chrome: a
/// centered "Elegir cuenta" title over the live account list, each row the
/// reusable [AccountSelectRow] (`Filter Account Row`, `X3tZG`) in single-select
/// — a tap picks the account and closes the sheet. The currently chosen
/// account ([selectedId]) is highlighted with its check.
class AccountPickerSheetBody extends StatelessWidget {
  const AccountPickerSheetBody({this.excludingId, this.selectedId, super.key});

  final String? excludingId;
  final String? selectedId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return BlocBuilder<AccountsListCubit, AccountsListState>(
      builder: (context, state) {
        final entries = [
          for (final entry in state.accounts)
            if (entry.account.id != excludingId) entry,
        ];
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // The account sheet's title is 17/700 and centred in
            // billetudo.pen (`fcVZN`), not the theme's 22/500 `titleLarge`.
            SheetHead(
              title: l10n.transactionFormAccountChoose,
              centered: true,
            ),
            const SizedBox(height: 16),
            if (state.isLoading)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 40),
                child: Center(child: CircularProgressIndicator()),
              )
            else
              ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 420),
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: entries.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final entry = entries[index];
                    return AccountSelectRow(
                      account: entry.account,
                      balance: entry.balance,
                      selected: entry.account.id == selectedId,
                      onTap: () => Navigator.of(context).pop(entry.account),
                    );
                  },
                ),
              ),
          ],
        );
      },
    );
  }
}

/// Kicks off a cubit's initial load without awaiting it (it emits its loading
/// state synchronously and the sheet renders it), and hands it straight to
/// `BlocProvider` — same pattern as `createAppRouter`'s own helper.
T _started<T>(T cubit, Future<void> Function(T cubit) start) {
  unawaited(start(cubit));
  return cubit;
}
