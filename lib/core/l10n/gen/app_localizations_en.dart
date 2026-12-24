// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Billetudo';

  @override
  String get bootstrapReady =>
      'Technical foundation ready. Screens arrive with each feature.';

  @override
  String get commonSave => 'Save';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonDelete => 'Delete';

  @override
  String get commonContinue => 'Continue';

  @override
  String get commonAnd => 'and';

  @override
  String get commonEdit => 'Edit';

  @override
  String get commonRetry => 'Retry';

  @override
  String get commonLoadMore => 'See more';

  @override
  String get commonBack => 'Back';

  @override
  String get commonMoreActions => 'More options';

  @override
  String get commonApply => 'Apply';

  @override
  String get commonClear => 'Clear';

  @override
  String get commonClearAll => 'Clear all';

  @override
  String get commonConfirm => 'Confirm';

  @override
  String get commonDone => 'Done';

  @override
  String get commonRecommended => 'Recommended';

  @override
  String get commonCreate => 'Create';

  @override
  String get errorUnexpected => 'Something went wrong. Please try again.';

  @override
  String get errorDatabase =>
      'We couldn\'t save your changes. Please try again.';

  @override
  String get errorSecureStorage =>
      'We couldn\'t access the device\'s secure storage.';

  @override
  String get accountsTitle => 'Accounts';

  @override
  String get accountsOpenAction => 'See my accounts';

  @override
  String get accountsAdd => 'Add account';

  @override
  String get accountsTotalLabel => 'Total net worth';

  @override
  String accountsTotalDebtsLine(String amount) {
    return 'Debts: -$amount';
  }

  @override
  String get accountsEmptyMessage => 'You haven\'t added any account yet';

  @override
  String get accountsErrorTitle => 'We couldn\'t load your accounts';

  @override
  String get accountsErrorLocalFirst =>
      'Your data is still saved on your device. Try again.';

  @override
  String get accountsArchivedTitle => 'Archived accounts';

  @override
  String get accountsArchivedEmptyMessage =>
      'You haven\'t archived any account yet';

  @override
  String get accountsUnarchive => 'Unarchive';

  @override
  String get accountsLoading => 'Loading your accounts';

  @override
  String get accountGateNotNow => 'Not now';

  @override
  String get accountGateCreateAccount => 'Create account';

  @override
  String get accountGateMovementTitle => 'Create your first account';

  @override
  String get accountGateMovementMessage =>
      'To record movements you need an active account. Create it now and we\'ll continue right where you left off.';

  @override
  String get accountGateTransferZeroTitle =>
      'You need two accounts to transfer';

  @override
  String get accountGateTransferZeroMessage =>
      'You don\'t have any yet. Create the first one to start (we\'ll ask for the second one next).';

  @override
  String get accountGateTransferOneTitle => 'You need a second account';

  @override
  String get accountGateTransferOneMessage =>
      'You already have one active account. Create another to complete the transfer between them.';

  @override
  String get accountGateScheduledPaymentTitle =>
      'Create an account for your scheduled payment';

  @override
  String get accountGateScheduledPaymentMessage =>
      'Scheduled payments come out of an account. Create it now and we\'ll keep building yours.';

  @override
  String get accountGateDebtCashTitle =>
      'You need an account for this movement';

  @override
  String get accountGateDebtCashMessage =>
      'This payment or disbursement moves real money, so it needs an account. Create it and we\'ll continue with your debt.';

  @override
  String get accountGateGoalMovementTitle =>
      'You need an account for this contribution';

  @override
  String get accountGateGoalMovementMessage =>
      'Moving real money to or from your goal requires an account. Create it and we\'ll continue.';

  @override
  String get accountGateLinkMovementTitle =>
      'There are no movements to link yet';

  @override
  String get accountGateLinkMovementMessage =>
      'Linking means choosing among your movements, and those come from an account. Create the first one and we\'ll continue.';

  @override
  String get accountGateBudgetTitle => 'Create an account for your budget';

  @override
  String get accountGateBudgetMessage =>
      'Budgets are built on top of your real accounts. Create the first one and we\'ll keep building yours.';

  @override
  String get accountGateGoalLinkedAccountTitle =>
      'Link an account to your goal';

  @override
  String get accountGateGoalLinkedAccountMessage =>
      'It\'s optional: you can create your goal without a linked account. If you want to tie it to a real account, create it here.';

  @override
  String get accountTypeCash => 'Cash';

  @override
  String get accountTypeBank => 'Checking account';

  @override
  String get accountTypeCard => 'Credit card';

  @override
  String get accountTypeSavings => 'Savings';

  @override
  String get accountTypeInvestment => 'Investment';

  @override
  String get accountTypeOther => 'General account';

  @override
  String get accountBalanceLabel => 'Current balance';

  @override
  String get accountAvailableCreditLabel => 'Available credit';

  @override
  String get accountDebtLabel => 'Current debt';

  @override
  String get accountBalanceAdjustTitle => 'Adjust balance';

  @override
  String accountBalanceAdjustCurrent(String amount) {
    return 'Current balance: $amount';
  }

  @override
  String accountBalanceAdjustCurrentDebt(String amount) {
    return 'Current debt: $amount';
  }

  @override
  String get accountBalanceAdjustNewLabel => 'New desired balance';

  @override
  String get accountBalanceAdjustNewDebtLabel => 'New debt';

  @override
  String get accountBalanceAdjustHowLabel => 'How do you want to apply it?';

  @override
  String get accountBalanceAdjustRegisterTitle => 'Register adjustment';

  @override
  String accountBalanceAdjustRegisterBody(String diff) {
    return 'We create a movement dated today for the difference ($diff). It counts toward your reports and budgets.';
  }

  @override
  String get accountBalanceAdjustCorrectTitle => 'Correct opening balance';

  @override
  String get accountBalanceAdjustCorrectBody =>
      'We adjust your starting balance so it matches. No movement is created.';

  @override
  String get accountBalanceAdjustApplyCta => 'Apply';

  @override
  String get accountBalanceAdjustError =>
      'We couldn\'t adjust the balance. Try again.';

  @override
  String get accountBalanceAdjustNote => 'Balance adjustment';

  @override
  String get accountDebtShortLabel => 'Debt';

  @override
  String get accountOverLimitBadge => 'Over limit';

  @override
  String accountOverLimitCaption(String amount) {
    return 'Exceeded by $amount';
  }

  @override
  String accountCreditUsedCaption(String used, String limit) {
    return '$used of $limit used';
  }

  @override
  String accountBalancePage(int index, int total) {
    return 'Page $index of $total';
  }

  @override
  String get accountInfoInstitution => 'Institution';

  @override
  String get accountInfoType => 'Type';

  @override
  String get accountInfoInterestRate => 'Interest rate';

  @override
  String get accountInfoNumber => 'Account number';

  @override
  String get accountInfoStatementDay => 'Statement day';

  @override
  String get accountInfoPaymentDueDay => 'Payment due day';

  @override
  String accountInterestRateValue(String rate) {
    return '$rate%';
  }

  @override
  String accountDayOfMonthValue(int day) {
    return 'Day $day of each month';
  }

  @override
  String accountNumberMasked(String last4) {
    return '••••••• $last4';
  }

  @override
  String get accountNumberReveal => 'Show number';

  @override
  String get accountNumberHide => 'Hide number';

  @override
  String get accountNumberCopy => 'Copy number';

  @override
  String get accountNumberCopied =>
      'Number copied. It clears from the clipboard in a minute.';

  @override
  String get accountArchiveAction => 'Archive';

  @override
  String get accountDeleteAction => 'Delete account';

  @override
  String get accountFormNewTitle => 'New account';

  @override
  String get accountFormEditTitle => 'Edit account';

  @override
  String get accountFormTypeLabel => 'Account type';

  @override
  String get accountFormTypeChange => 'Change';

  @override
  String get accountFormNameLabel => 'Account name';

  @override
  String get accountFormNameHint => 'E.g. Savings account';

  @override
  String get accountFormInstitutionLabel => 'Institution (optional)';

  @override
  String get accountFormInstitutionHint => 'Optional';

  @override
  String get accountFormInitialBalanceLabel => 'Opening balance';

  @override
  String get accountFormCurrencyLabel => 'Currency';

  @override
  String get accountFormInterestRateLabel => 'Interest rate';

  @override
  String get accountFormInterestRateHint => 'E.g. 24.5';

  @override
  String get accountFormNumberLabel => 'Account number';

  @override
  String get accountFormNumberHint => 'Optional';

  @override
  String get accountFormNumberHelp =>
      'Saved only on this device, never in the cloud.';

  @override
  String get accountFormNumberReadError =>
      'We couldn\'t read the number saved on this device. We\'ll leave it exactly as it is — to change it, type it again.';

  @override
  String get accountFormLast4Label => 'Account\'s last 4 digits';

  @override
  String get accountFormLast4Hint => 'E.g. 4321';

  @override
  String get accountFormCardSectionTitle => 'Card details';

  @override
  String get accountFormCreditLimitLabel => 'Credit limit';

  @override
  String get accountFormStatementDayLabel => 'Statement day';

  @override
  String get accountFormPaymentDueDayLabel => 'Payment due day';

  @override
  String get accountFormAmountHint => '\$0';

  @override
  String get accountFormSelectHint => 'Select';

  @override
  String get accountFormSaveCta => 'Save account';

  @override
  String get accountErrorType => 'Pick the account type.';

  @override
  String get accountErrorNameRequired => 'Enter a name for the account.';

  @override
  String get accountErrorName => 'Enter a name of up to 100 characters.';

  @override
  String get accountErrorCurrency => 'Pick a currency.';

  @override
  String get accountErrorInstitution =>
      'The institution allows up to 100 characters.';

  @override
  String get accountErrorFullNumber => 'Check the account number: digits only.';

  @override
  String get accountErrorLast4 => 'Enter up to 4 digits.';

  @override
  String get accountErrorInterestRate =>
      'Enter a valid rate, for example 24.5.';

  @override
  String get accountErrorInitialBalance => 'Enter a valid balance.';

  @override
  String get accountErrorCreditLimit => 'Enter the card\'s credit limit.';

  @override
  String get accountErrorStatementDay => 'Pick a day between 1 and 31.';

  @override
  String get accountErrorPaymentDueDay => 'Pick a day between 1 and 31.';

  @override
  String get accountDeleteSheetMessage =>
      'This account has no linked transactions. This action cannot be undone.';

  @override
  String accountDeleteSheetImpact(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'This account has $count linked transactions. Deleting it will archive that history too. This action cannot be undone.',
      one:
          'This account has 1 linked transaction. Deleting it will archive that history too. This action cannot be undone.',
    );
    return '$_temp0';
  }

  @override
  String get accountArchiveSheetTitle => 'Archive this account?';

  @override
  String get accountArchiveSheetMessage =>
      'You can bring it back any time from “Archived accounts”.';

  @override
  String get accountChangeSheetMessage =>
      'Changing this account\'s type or currency can affect calculations and reports on its existing transactions. Do you want to continue?';

  @override
  String get accountChangeConfirm => 'Confirm';

  @override
  String get accountCurrencySheetTitle => 'Select the currency';

  @override
  String get currencyCopName => 'Colombian peso';

  @override
  String get currencyUsdName => 'US dollar';

  @override
  String get accountCannotDeleteTitle => 'Can\'t delete this account';

  @override
  String get accountCannotDeleteMessage =>
      'You need at least one account to record your transactions. Create another one and then you can delete this.';

  @override
  String get accountCannotDeleteUnderstood => 'Got it';

  @override
  String get categoriesTitle => 'Categories';

  @override
  String get categoriesOpenAction => 'View my categories';

  @override
  String get categoriesAdd => 'Create category';

  @override
  String get categoriesErrorTitle => 'We couldn\'t load your categories';

  @override
  String get categoriesEmptyExpense =>
      'You don\'t have any expense categories yet';

  @override
  String get categoriesEmptyIncome =>
      'You don\'t have any income categories yet';

  @override
  String get categoriesLoading => 'Loading your categories';

  @override
  String categorySubcategoryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subcategories',
      one: '1 subcategory',
      zero: 'No subcategories',
    );
    return '$_temp0';
  }

  @override
  String get categoryAddSubcategory => 'Add subcategory';

  @override
  String get categoryKindExpense => 'Expense';

  @override
  String get categoryKindIncome => 'Income';

  @override
  String get categoryFormNewTitle => 'New category';

  @override
  String get categoryFormNewSubcategoryTitle => 'New subcategory';

  @override
  String get categoryFormEditTitle => 'Edit category';

  @override
  String get categoryFormEditSubcategoryTitle => 'Edit subcategory';

  @override
  String get categoryFormAppearanceLabel => 'Icon and color';

  @override
  String get categoryFormAppearanceEmptyLabel => 'Choose icon and color';

  @override
  String get categoryFormAppearanceEmptySublabel => 'Tap to choose (optional)';

  @override
  String get categoryFormAppearanceFilledSublabel => 'Tap to change';

  @override
  String get categoryFormNameLabel => 'Name';

  @override
  String get categoryFormNameHint => 'E.g. Food and drink';

  @override
  String get categoryFormKindLabel => 'Type';

  @override
  String get categoryFormParentLabel => 'Parent category';

  @override
  String get categoryErrorNameRequired => 'Enter a name for the category.';

  @override
  String get categoryErrorName => 'Enter a name of up to 100 characters.';

  @override
  String get categoryKindLockedSubcategory =>
      'Inherits the parent category\'s type — it can\'t be changed on subcategories.';

  @override
  String get categoryKindLockedRoot =>
      'The type can\'t be changed because it has active subcategories. Delete or reassign the subcategories first.';

  @override
  String get categoryDeleteAction => 'Delete category';

  @override
  String get categoryDeleteSubcategoryAction => 'Delete subcategory';

  @override
  String get categoryAppearancePickerTitle => 'Icon and color';

  @override
  String get categoryColorLockedSubcategory =>
      'The color is inherited from the parent category and can\'t be changed. Pick the icon you like.';

  @override
  String get categoryAppearanceIconSectionLabel => 'Icon';

  @override
  String get categoryAppearanceColorSectionLabel => 'Color';

  @override
  String get categoryParentPickerTitle => 'Parent category';

  @override
  String get categoryParentPickerHint =>
      'Only main Expense categories are shown. Subcategories can\'t be nested inside other subcategories.';

  @override
  String get categoryParentPickerEmpty => 'No categories available yet.';

  @override
  String get categoryDeleteSimpleTitle => 'Delete this category?';

  @override
  String get categoryDeleteSimpleMessage =>
      'This category will be removed from your list. You can recover it later from the trash, in Settings.';

  @override
  String categoryDeleteTransactionsMessage(String categoryName, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '\"$categoryName\" has $count linked transactions. Choose what to do with them before deleting the category.',
      one:
          '\"$categoryName\" has 1 linked transaction. Choose what to do with it before deleting the category.',
    );
    return '$_temp0';
  }

  @override
  String get categoryDeleteReassignOption => 'Reassign to another category';

  @override
  String get categoryDeleteClearOption => 'Leave uncategorized';

  @override
  String get categoryReassignTransactionsPickerTitle =>
      'Reassign to another category';

  @override
  String categoryDeleteSubcategoriesMessage(String categoryName, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '\"$categoryName\" has $count active subcategories. You need to resolve them before deleting this root category.',
      one:
          '\"$categoryName\" has 1 active subcategory. You need to resolve it before deleting this root category.',
    );
    return '$_temp0';
  }

  @override
  String get categoryReassignSubcategoriesOption => 'Reassign subcategories';

  @override
  String get categoryReassignSubcategoriesPickerTitle =>
      'Move subcategories to';

  @override
  String get categoryCascadeDeleteOption => 'Delete everything in cascade';

  @override
  String get categoryCascadeConfirmTitle =>
      'Delete the category and its subcategories?';

  @override
  String get categoryCascadeConfirmMessage =>
      'This deletes the category and all of its subcategories. You can undo this right after deleting.';

  @override
  String get transactionsTitle => 'Transactions';

  @override
  String get transactionsSearchHint => 'Search by note';

  @override
  String get transactionsPeriodTotalLabel => 'Period total';

  @override
  String get transactionsLoading => 'Loading transactions';

  @override
  String get transactionsEmptyMessage => 'No transactions recorded yet.';

  @override
  String get transactionsEmptyPeriodMessage =>
      'No transactions in this period.';

  @override
  String get transactionsErrorTitle => 'We couldn\'t load your transactions';

  @override
  String get transactionsErrorLocalFirst =>
      'Your data is still saved on your device. Try again.';

  @override
  String get transactionsAdd => 'Add transaction';

  @override
  String get transactionsUndoDeletedMessage => 'Transaction deleted.';

  @override
  String get transactionsUndoAction => 'Undo';

  @override
  String get transactionsFilterAccounts => 'Accounts';

  @override
  String get transactionsFilterCategories => 'Categories';

  @override
  String get transactionsFilterType => 'Type';

  @override
  String get transactionsFilterDate => 'Date';

  @override
  String get transactionsFilterTag => 'Tag';

  @override
  String get transactionsFilterBudget => 'Budget';

  @override
  String get transactionsSortDateDesc => 'Most recent first';

  @override
  String get transactionsSortDateAsc => 'Oldest first';

  @override
  String get transactionsSortAmountDesc => 'High to low';

  @override
  String get transactionsSortAmountAsc => 'Low to high';

  @override
  String get transactionsSortSectionDate => 'DATE';

  @override
  String get transactionsSortSectionAmount => 'AMOUNT';

  @override
  String get transactionsSortActiveByDate => 'Sorted by date';

  @override
  String get transactionsSortActiveByAmount => 'Sorted by amount';

  @override
  String transactionsFilterAccountsSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count accounts',
      one: '1 account',
    );
    return '$_temp0';
  }

  @override
  String transactionsFilterCategoriesSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count categories',
      one: '1 category',
    );
    return '$_temp0';
  }

  @override
  String transactionsFilterTypeSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count types',
      one: '1 type',
    );
    return '$_temp0';
  }

  @override
  String transactionsFilterTagSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tags',
      one: '1 tag',
    );
    return '$_temp0';
  }

  @override
  String get transactionsGroupToday => 'Today';

  @override
  String get transactionsGroupYesterday => 'Yesterday';

  @override
  String transactionsGroupCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions',
      one: '1 transaction',
    );
    return '$_temp0';
  }

  @override
  String get transactionTypeExpense => 'Expense';

  @override
  String get transactionTypeIncome => 'Income';

  @override
  String get transactionTypeTransfer => 'Transfer';

  @override
  String get transactionFormNewExpenseTitle => 'New expense';

  @override
  String get transactionFormNewIncomeTitle => 'New income';

  @override
  String get transactionFormNewTransferTitle => 'New transfer';

  @override
  String get transactionFormEditTitle => 'Edit transaction';

  @override
  String get transactionFormAmountLabel => 'Amount';

  @override
  String get transactionFormAccountLabel => 'Account';

  @override
  String get transactionFormAccountChoose => 'Choose account';

  @override
  String get transactionFormTransferAccountLabel => 'Destination account';

  @override
  String get transactionFormCategoryLabel => 'Category';

  @override
  String get transactionErrorAccount => 'Choose an account.';

  @override
  String get transactionErrorCategory => 'Choose a category.';

  @override
  String get transactionErrorAmount => 'Enter an amount greater than zero.';

  @override
  String get transactionErrorTransferAccount =>
      'Choose the destination account.';

  @override
  String get categorySelectTitle => 'Choose category';

  @override
  String get categorySelectSearchHint => 'Search category';

  @override
  String get categorySelectMore => 'See more';

  @override
  String get categorySelectEmpty =>
      'We couldn\'t find categories with that name';

  @override
  String get categorySelectExpand => 'Show subcategories';

  @override
  String get categorySelectCollapse => 'Hide subcategories';

  @override
  String get transactionFormDateLabel => 'Date';

  @override
  String get transactionFormNoteLabel => 'Note';

  @override
  String get transactionFormNoteHint => 'Add a note (optional)';

  @override
  String get transactionFormTagsLabel => 'Tags';

  @override
  String get transactionFormAddTag => 'Add tag';

  @override
  String get transactionFormTagNew => 'New';

  @override
  String get transactionFormTagsSheetTitle => 'Tags';

  @override
  String get transactionFormSourceLabel => 'Source';

  @override
  String get transactionFormTransferAmountLabel => 'Amount to transfer';

  @override
  String get transactionFormTransferFromLabel => 'From account';

  @override
  String get transactionFormCountsInBudgetLabel => 'Include in your budget?';

  @override
  String get transactionFormCountsInBudgetHintOff =>
      'Turn it on to have it count toward your budgets and reports.';

  @override
  String get transactionFormCountsInBudgetHintOn =>
      'It counts toward your budgets and reports.';

  @override
  String get transactionFormSwapAccounts => 'Swap accounts';

  @override
  String get transactionFormDateToday => 'Today';

  @override
  String get transactionFormDateYesterday => 'Yesterday';

  @override
  String transactionFormDateValue(String prefix, String date) {
    return '$prefix, $date';
  }

  @override
  String get datePickerTitle => 'Choose date';

  @override
  String get datePickerPreviousMonth => 'Previous month';

  @override
  String get datePickerNextMonth => 'Next month';

  @override
  String get datePickerSelectYear => 'Choose year';

  @override
  String get datePickerPreviousYears => 'Previous years';

  @override
  String get datePickerNextYears => 'Next years';

  @override
  String get datePickerBackToMonths => 'Back to months';

  @override
  String get transactionFormExpandAmount => 'Edit amount';

  @override
  String get transactionFormCollapseAmount => 'Hide keypad';

  @override
  String get transactionFormKeypadAdd => 'Add';

  @override
  String get transactionFormKeypadSubtract => 'Subtract';

  @override
  String get transactionFormKeypadMultiply => 'Multiply';

  @override
  String get transactionFormKeypadDivide => 'Divide';

  @override
  String get transactionFormKeypadEquals => 'Calculate result';

  @override
  String get transactionFormKeypadConfirm => 'Confirm';

  @override
  String get transactionFormKeypadDecimal => 'Decimal point';

  @override
  String get transactionFormKeypadBackspace => 'Delete';

  @override
  String get transactionSourceManual => 'Manual';

  @override
  String get transactionSourceVoice => 'Voice';

  @override
  String get transactionSourceOcr => 'Receipt photo';

  @override
  String get transactionSourceNotification => 'Bank notification';

  @override
  String get transactionSourceImported => 'Imported';

  @override
  String get transactionSourceScheduled => 'Scheduled';

  @override
  String transactionEditImpactMessage(String links) {
    return 'This transaction is linked to $links. If you change the amount, make sure it still matches.';
  }

  @override
  String get transactionEditImpactLinkScheduled => 'your scheduled payment';

  @override
  String get transactionEditImpactLinkGoal => 'your goal';

  @override
  String get transactionEditImpactLinkDebt => 'your debt';

  @override
  String get transactionDeleteTitle => 'Delete this transaction?';

  @override
  String get transactionDeleteMessage =>
      'You can undo this right after deleting.';

  @override
  String get transactionDetailTitleExpense => 'Expense detail';

  @override
  String get transactionDetailTitleIncome => 'Income detail';

  @override
  String get transactionDetailTitleTransfer => 'Transfer detail';

  @override
  String transactionDetailSource(String source) {
    return 'Recorded as $source';
  }

  @override
  String get transactionDetailAccountLabel => 'Account';

  @override
  String get transactionDetailAccountFromLabel => 'Source account';

  @override
  String get transactionDetailAccountToLabel => 'Destination account';

  @override
  String get transactionDetailCategoryLabel => 'Category';

  @override
  String get transactionDetailDateLabel => 'Date';

  @override
  String get transactionDetailNoteLabel => 'Note';

  @override
  String get transactionDetailNoNote => 'No note';

  @override
  String get transactionDetailSourceLabel => 'Source';

  @override
  String transactionDetailDebtLinkedLabel(String debtName) {
    return 'Linked to debt: $debtName';
  }

  @override
  String get transactionDetailTagsLabel => 'Tags';

  @override
  String get transactionDetailTransferSubtitle => 'Transfer';

  @override
  String get transactionDetailDeleteLink => 'Delete transaction';

  @override
  String get accountFilterSheetTitle => 'Filter by account';

  @override
  String get accountFilterSelectAll => 'All';

  @override
  String get accountFilterSelectNone => 'None';

  @override
  String get accountFilterMultiSelectHint =>
      'Long press to select multiple accounts';

  @override
  String get accountFilterMultiSelectActiveHint =>
      'Multiple selection: tap an account to add or remove it';

  @override
  String get categoryFilterSheetTitle => 'Filter by category';

  @override
  String get typeFilterSheetTitle => 'Filter by type';

  @override
  String get dateFilterSheetTitle => 'Filter by date';

  @override
  String get budgetPeriodFilterSheetTitle => 'Filter by budget';

  @override
  String get budgetPeriodFilterEmptyMessage =>
      'You don\'t have any active budgets';

  @override
  String get transactionsUnifiedFiltersTitle => 'Filters';

  @override
  String get transactionsFiltersButtonLabel => 'Filters';

  @override
  String get transactionsPeriodNavPreviousLabel => 'Previous period';

  @override
  String get transactionsPeriodNavNextLabel => 'Next period';

  @override
  String get transactionsFilterSectionBudget => 'BUDGET';

  @override
  String get transactionsFilterBudgetNone => 'None';

  @override
  String get transactionsFilterSectionDate => 'DATE';

  @override
  String get transactionsFilterDateLockedByBudget =>
      'You can\'t filter by date with an active budget';

  @override
  String get transactionsFilterBudgetLockedByAccounts =>
      'You can\'t filter by budget with multiple accounts selected';

  @override
  String get transactionsFilterSectionType => 'TYPE';

  @override
  String get transactionsFilterSectionCategory => 'CATEGORY';

  @override
  String get transactionsFilterSectionTag => 'TAG';

  @override
  String get transactionsFilterTagEmpty => 'You don\'t have any tags yet';

  @override
  String get dateFilterWeek => 'Week';

  @override
  String get dateFilterMonth => 'Month';

  @override
  String get dateFilterYear => 'Year';

  @override
  String get dateFilterCustomRange => 'Custom range';

  @override
  String get dateFilterStart => 'From';

  @override
  String get dateFilterEnd => 'To';

  @override
  String dateFilterRangeLabel(String start, String end) {
    return '$start - $end';
  }

  @override
  String get tagFilterSheetTitle => 'Filter by tag';

  @override
  String get tagFilterSearchHint => 'Search tag';

  @override
  String get tagFilterEmpty => 'We couldn\'t find tags with that name';

  @override
  String get newTagSheetTitle => 'New tag';

  @override
  String get newTagNameHint => 'Tag name';

  @override
  String get navHome => 'Home';

  @override
  String get navBudgets => 'Budgets';

  @override
  String get navGoals => 'Goals';

  @override
  String get navScheduledPayments => 'Payments';

  @override
  String get navMore => 'More';

  @override
  String get homeGreeting => 'Hi 👋';

  @override
  String homeGreetingNamed(String name) {
    return 'Hi, $name 👋';
  }

  @override
  String get homeNotificationsTooltip => 'Notifications';

  @override
  String get homeSyncSynced => 'Synced';

  @override
  String get homeSyncSyncing => 'Syncing…';

  @override
  String get homeSyncOffline => 'Offline';

  @override
  String get homeSyncSheetSyncedTitle => 'All backed up';

  @override
  String get homeSyncSheetSyncedMessage =>
      'Your information is safe and synced.';

  @override
  String get homeSyncSheetSyncingTitle => 'Syncing…';

  @override
  String get homeSyncSheetSyncingMessage =>
      'We\'re saving your changes to the cloud. You can keep using the app.';

  @override
  String get homeSyncSheetOfflineTitle => 'Offline';

  @override
  String get homeSyncSheetOfflineMessage =>
      'Your data is saved on this phone. It\'ll sync as soon as the connection is back.';

  @override
  String get homeSyncSheetDismiss => 'Got it';

  @override
  String homeSpentInMonth(String month) {
    return 'Spent in $month';
  }

  @override
  String get homeHeroSpentKicker => 'Spent';

  @override
  String homeHeroSpentInFeaturedBudget(String budgetName) {
    return 'Spent on $budgetName';
  }

  @override
  String get homeBudgetInvitation =>
      'Set a budget to see how much you have left this month';

  @override
  String get homeNoSpendingYet => 'No spending yet this month';

  @override
  String homeHeroBudgetProgress(int pct, String amount) {
    return '$pct% of $amount';
  }

  @override
  String homeHeroBudgetDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days left',
      one: '$count day left',
      zero: 'Last day',
    );
    return '$_temp0';
  }

  @override
  String get homeQuickAccessTitle => 'Quick access';

  @override
  String get homeQuickAccessCustomize => 'Reorder quick access';

  @override
  String get homeQuickAccessScheduledPayments => 'Scheduled payments';

  @override
  String get homeRecentTitle => 'Recent activity';

  @override
  String get homeSeeAll => 'See all';

  @override
  String get homeBalancesTitle => 'My accounts';

  @override
  String get homeBalancesSeeAll => 'See all';

  @override
  String get homeEmptyMovements => 'You have not logged any movements yet';

  @override
  String get homeLoading => 'Loading home';

  @override
  String get homeMonthPickerTitle => 'Select month';

  @override
  String get homeMonthChipTooltip => 'Change month';

  @override
  String get homeMonthPickerPreviousYear => 'Previous year';

  @override
  String get homeMonthPickerNextYear => 'Next year';

  @override
  String get homeAiBanner => 'Coming soon: ask Billetudo';

  @override
  String get homeAiSheetMessage =>
      'Soon you will be able to ask Billetudo about your money in plain language.';

  @override
  String get homeAiDisclaimer => 'This is not financial advice.';

  @override
  String get homeNotificationsSheetMessage => 'Notifications are coming soon.';

  @override
  String get homeAccountAvatarNoAccount => 'No cloud backup';

  @override
  String get homeWalletTooltip => 'Your money';

  @override
  String get homeHeroOverspentKicker => 'Over by';

  @override
  String get homeHeroRemainingKicker => 'You have left';

  @override
  String homeHeroMetaDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days left',
      one: '$count day left',
      zero: 'Last day',
    );
    return '$_temp0';
  }

  @override
  String homeHeroRiskNote(String amount) {
    return 'Could exceed by $amount';
  }

  @override
  String homeHeroOverspentProjectionNote(String total, String overage) {
    return 'With scheduled payments: $total (you\'d be over by $overage)';
  }

  @override
  String get homeHeroNoBudgetEverCreatedNote => 'No active budget this month';

  @override
  String get homeHeroNoBudgetFeaturedNote => 'No budget featured this month';

  @override
  String get homeAiCardTitle => 'Ask Billetudo';

  @override
  String get homeAiCardSubtitle => 'Understand your money in seconds';

  @override
  String get homeAiChipMonthProgress => 'How am I doing this month?';

  @override
  String get homeAiChipGoalsSaved => 'How much have I saved toward my goals?';

  @override
  String get homeAiChipBiggestSpend => 'Where did most of my money go?';

  @override
  String get homeAiChipBudgetHelp => 'Help me budget';

  @override
  String get homeAiInsightCreateBudgetKicker => 'New to Billetudo';

  @override
  String get homeAiInsightCreateBudgetTitle => 'Budget so you don\'t overspend';

  @override
  String get homeAiInsightCreateBudgetMeta =>
      'You\'ll see what\'s left of your month';

  @override
  String get homeAiInsightProjectionKicker => 'Budget projection';

  @override
  String get homeAiInsightProjectionTitle =>
      'You could exceed your budget this month';

  @override
  String homeAiInsightProjectionMeta(String amount) {
    return 'With your scheduled payments you could exceed by $amount';
  }

  @override
  String get homeAiInsightAverageKicker => 'Compared to your average';

  @override
  String homeAiInsightAverageTitleUp(int percent) {
    return 'You\'re $percent% above your average this month';
  }

  @override
  String homeAiInsightAverageTitleDown(int percent) {
    return 'You\'re $percent% below your average this month';
  }

  @override
  String get homeAiInsightAverageMeta => 'Compared to the last 3 months';

  @override
  String homeAiInsightQueueCounter(int position, int total) {
    return '$position of $total';
  }

  @override
  String get homeAiInsightContinueChip => 'Continue the conversation';

  @override
  String get homeAiInsightProjectionChip => 'Adjust my budget';

  @override
  String get homeAiInsightProjectionQuestion =>
      'How can I avoid going over my projected budget this month?';

  @override
  String get homeAiInsightAverageUpChip => 'Understand this increase';

  @override
  String get homeAiInsightAverageUpQuestion =>
      'Why did I spend more this month than my recent average?';

  @override
  String get homeAiInsightAverageDownChip => 'See this saving';

  @override
  String get homeAiInsightAverageDownQuestion =>
      'What did I do differently this month to spend less than my average?';

  @override
  String get homeAiInsightDismiss => 'Not now';

  @override
  String get homeAiBetaSheetTitle => 'Conversation in beta';

  @override
  String get homeAiBetaSheetMessage =>
      'You don\'t have access to chat with Billetudo yet. Keep exploring the app while it opens up to more people.';

  @override
  String get homeBalancesSheetTitle => 'Your money';

  @override
  String get homeBalancesSheetTotalLabel => 'YOUR MONEY';

  @override
  String get homeBalancesSheetExcludesNote =>
      'Does not include credit cards or investments';

  @override
  String homeBalancesSheetCurrencyCount(String currency, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count accounts',
      one: '1 account',
    );
    return '$currency · $_temp0';
  }

  @override
  String get homeAccountSheetSyncedPill => 'Synced';

  @override
  String get homeAccountSheetOfflinePill => 'No connection';

  @override
  String get homeAccountSheetNoAccountTitle => 'Back up your data';

  @override
  String get homeAccountSheetNoAccountBody =>
      'That way you won\'t lose them if you switch phones';

  @override
  String get homeAccountSheetActivateBackup => 'Activate backup';

  @override
  String get homeExitConfirmTitle => 'Leave Billetudo?';

  @override
  String get homeExitConfirmMessage =>
      'You can come back anytime, your data stays saved.';

  @override
  String get homeExitConfirmAction => 'Exit';

  @override
  String get comingSoonTitle => 'Coming soon';

  @override
  String get comingSoonMessage =>
      'We are building this section. It will be here very soon.';

  @override
  String get comingSoonBadge => 'Coming soon';

  @override
  String get comingSoonUnderstood => 'Got it';

  @override
  String get moreTitle => 'More';

  @override
  String get moreAccountsDescription => 'Manage your accounts and balances';

  @override
  String get moreCategoriesDescription => 'Organize your income and expenses';

  @override
  String get moreDebts => 'Debts';

  @override
  String get moreDebtsDescription => 'Track your debts and payments';

  @override
  String get debtsTitle => 'Debts';

  @override
  String get debtsAdd => 'Add debt';

  @override
  String get debtsLoading => 'Loading your debts';

  @override
  String get debtsSummaryTitle => 'Summary';

  @override
  String get debtsSectionTitle => 'Your debts';

  @override
  String get debtsEmptyMessage => 'You don\'t have any debts yet';

  @override
  String get debtsEmptyDescription =>
      'Track what you owe or what you\'re owed to follow your payoff progress in one place.';

  @override
  String get debtsErrorTitle => 'We couldn\'t load your debts';

  @override
  String get debtDetailErrorTitle => 'We couldn\'t load this debt';

  @override
  String get debtDirectionIOwe => 'I owe';

  @override
  String get debtDirectionOwedToMe => 'Owed to me';

  @override
  String debtProgressPaid(int pct) {
    return '$pct% paid';
  }

  @override
  String debtProgressCollected(int pct) {
    return '$pct% collected';
  }

  @override
  String debtAmountOf(String amount) {
    return 'of $amount';
  }

  @override
  String debtDueOn(String date) {
    return 'Due $date';
  }

  @override
  String debtPercentValue(int pct) {
    return '$pct%';
  }

  @override
  String get debtDetailBalanceLabel => 'Outstanding balance';

  @override
  String get debtDetailPaidLabel => 'paid';

  @override
  String get debtDetailCollectedLabel => 'collected';

  @override
  String get debtDetailPaidOfCapitalLabel => 'paid of principal';

  @override
  String get debtDetailCollectedOfCapitalLabel => 'collected of principal';

  @override
  String debtInterestAccruedNote(String amount) {
    return '+$amount interest accrued';
  }

  @override
  String debtDetailGrowth(String amount) {
    return 'Grows ~$amount/day';
  }

  @override
  String get debtDetailEstimated => 'estimated';

  @override
  String get debtDetailUpdateBalance => 'Update balance';

  @override
  String get debtDetailMovementsTitle => 'Movements';

  @override
  String get debtDetailRegisterPayment => 'Record payment';

  @override
  String get debtDetailCompleteDebt => 'Complete debt';

  @override
  String get debtInstallmentTitle => 'Next installment';

  @override
  String debtInstallmentBadge(String date) {
    return 'Installment · $date';
  }

  @override
  String get debtInstallmentScheduledBadge => 'Scheduled payment';

  @override
  String get debtConfigureInstallmentTitle => 'Set up installment';

  @override
  String get debtConfigureInstallmentSubtitle =>
      'Schedule this debt\'s installment';

  @override
  String get debtLedgerOpening => 'Opening balance';

  @override
  String get debtLedgerDisbursement => 'Disbursement';

  @override
  String get debtLedgerPaymentOwe => 'Payment on the debt';

  @override
  String get debtLedgerPaymentOwed => 'Payment received';

  @override
  String get debtLedgerInterest => 'Interest';

  @override
  String get debtLedgerAdjustment => 'Balance updated';

  @override
  String debtLedgerRunning(String amount) {
    return 'Balance $amount';
  }

  @override
  String get debtLedgerTagEstimated => 'Estimated';

  @override
  String get debtLedgerTagNoAccount => 'Doesn\'t affect accounts';

  @override
  String get debtEditTooltip => 'Edit debt';

  @override
  String get debtDetailTitleFallback => 'Debt';

  @override
  String get debtFormNewTitle => 'New debt';

  @override
  String get debtFormEditTitle => 'Edit debt';

  @override
  String get debtFormDirectionLabel => 'Do you owe or are you owed?';

  @override
  String get debtFormOpeningBalanceLabel => 'Opening balance';

  @override
  String get debtFormErrorAmountZero =>
      'The opening balance must be greater than zero';

  @override
  String get debtFormNameLabel => 'Debt name';

  @override
  String get debtFormNameHint => 'Car loan, loan to Andrés…';

  @override
  String get debtFormNameRequired => 'Give the debt a name';

  @override
  String get debtFormCounterpartyLabel => 'Counterparty';

  @override
  String get debtFormCounterpartyLabelIOwe => 'I owe';

  @override
  String get debtFormCounterpartyLabelOwedToMe => 'Owed by';

  @override
  String get debtFormCounterpartyHint => 'Bank, person…';

  @override
  String get debtFormStartDateLabel => 'Date';

  @override
  String get debtFormDueDateLabel => 'Due date';

  @override
  String get debtFormDueDateHint => 'No date';

  @override
  String get debtFormErrorDueBeforeStart =>
      'The due date must be after the start date';

  @override
  String get debtFormInterestLabel => 'Annual interest (optional)';

  @override
  String get debtFormInterestHint => '0';

  @override
  String get debtFormInterestError => 'Check the interest rate';

  @override
  String get debtFormAccrualModeLabel => 'Interest mode';

  @override
  String get debtFormAccrualManual => 'Manual';

  @override
  String get debtFormAccrualAuto => 'Automatic';

  @override
  String get debtFormAccrualHint =>
      'Manual: you enter the bank\'s figure. Automatic estimates the daily growth (estimated).';

  @override
  String get debtFormCreateCta => 'Create debt';

  @override
  String get debtFormSaveCta => 'Save changes';

  @override
  String get debtFormDelete => 'Delete debt';

  @override
  String get debtCurrencySheetTitle => 'Currency';

  @override
  String debtCurrencyPill(String code, String name) {
    return '$code · $name';
  }

  @override
  String get debtDeleteSheetTitle => 'Delete this debt?';

  @override
  String get debtDeleteSheetMessage => 'You can restore it from the trash.';

  @override
  String debtContext(String name, String direction) {
    return '$name · $direction';
  }

  @override
  String debtDateToday(String date) {
    return 'Today, $date';
  }

  @override
  String get debtPaymentTitle => 'Register payment';

  @override
  String get debtPaymentAmountLabel => 'Payment';

  @override
  String get debtPaymentAddToAccountLabel => 'Add to an account?';

  @override
  String get debtPaymentAddToAccountHintYes =>
      'It will move the balance and count in your stats';

  @override
  String get debtPaymentAddToAccountHintNo =>
      'This payment lowers the debt but won\'t move any account.';

  @override
  String get debtPaymentLinkExisting => 'Already recorded it? Link a movement';

  @override
  String get debtPaymentDateLabel => 'Date';

  @override
  String get debtPaymentNoteLabel => 'Note (optional)';

  @override
  String get debtPaymentNoteHint => 'Add a note';

  @override
  String get debtPaymentCategoryLabel => 'Category';

  @override
  String get debtPaymentCategoryNone => 'Choose a category';

  @override
  String get debtPaymentSelectAccount => 'Choose an account';

  @override
  String get debtPaymentAccountPickerTitle => 'Choose an account';

  @override
  String debtOpeningMovementNote(String debtName) {
    return 'Debt: $debtName';
  }

  @override
  String get debtPaymentCta => 'Register payment';

  @override
  String get debtPaymentError =>
      'We couldn\'t register the payment. Try again.';

  @override
  String get debtUpdateBalanceTitle => 'Update balance';

  @override
  String get debtUpdateBalanceNewLabel => 'New balance';

  @override
  String get debtUpdateBalanceEstimatedLabel => 'Estimated balance today';

  @override
  String get debtUpdateBalanceAdjustLabel => 'Adjustment recorded';

  @override
  String get debtUpdateBalanceHint =>
      'Records an adjustment on the debt to match the bank\'s figure. It moves no account.';

  @override
  String get debtUpdateBalanceDateLabel => 'Adjustment date';

  @override
  String get debtUpdateBalanceCta => 'Save balance';

  @override
  String get debtUpdateBalanceError =>
      'We couldn\'t update the balance. Try again.';

  @override
  String debtLinkBannerTitle(String debt) {
    return 'Link to $debt';
  }

  @override
  String get debtLinkBannerBody =>
      'Choose a movement you already recorded; we attribute it to this debt instead of creating a new one.';

  @override
  String get debtLinkError => 'We couldn\'t link the movement. Try again.';

  @override
  String debtOpeningLinkBannerTitle(String debt) {
    return 'Link the opening record of $debt';
  }

  @override
  String get debtOpeningLinkBannerTitleNoName => 'Link the opening record';

  @override
  String get debtOpeningLinkBannerBody =>
      'Choose the movement you already recorded: it will be this debt\'s opening record, at its amount, without creating a new movement.';

  @override
  String get debtOpeningLinkError =>
      'We couldn\'t link that movement. Choose another one or try again.';

  @override
  String get debtOpeningLinkEmptyMessage => 'No movements you can link yet';

  @override
  String get debtOpeningChange => 'Change';

  @override
  String get debtOpeningLinkedMovementFallback => 'Movement';

  @override
  String get debtOpeningRemoveLink => 'Remove link';

  @override
  String debtOpeningLinkedSubtitle(String date, String category) {
    return '$date · $category';
  }

  @override
  String debtOpeningLinkedSubtitleSolo(String date) {
    return '$date';
  }

  @override
  String get debtInitialRegistroTitle =>
      'Create an initial record for this debt?';

  @override
  String get debtInitialRegistroMessage =>
      'If you create it, the balance of the account you pick will change.';

  @override
  String get debtInitialRegistroSoloDeuda => 'No, just the debt';

  @override
  String get debtInitialRegistroChooseAccount => 'Yes, pick account';

  @override
  String get debtUpdateRegistroTitle => 'Update the record too?';

  @override
  String debtUpdateRegistroMessage(String from, String to) {
    return 'Changing the opening balance will update the initial record from $from to $to.';
  }

  @override
  String get debtUpdateRegistroConfirm => 'Update';

  @override
  String get debtOpeningLinkSnackbar => 'Initial balance · no account linked';

  @override
  String get debtEntryDeleteSheetTitle => 'Delete this movement?';

  @override
  String get debtEntryDeleteSheetMessage => 'You can restore it later.';

  @override
  String get debtEntryEditTitle => 'Edit movement';

  @override
  String get debtEntryEditDateLabel => 'Date';

  @override
  String get debtEntryEditNoteLabel => 'Note (optional)';

  @override
  String get debtEntryEditNoteReadLabel => 'Note';

  @override
  String get debtEntryEditBalanceLabel => 'Balance after';

  @override
  String get debtEntryEditCta => 'Save changes';

  @override
  String get debtEntryEditDeleteLink => 'Delete movement';

  @override
  String get debtEntryEditError => 'We couldn\'t save the changes. Try again.';

  @override
  String get debtMenuTooltip => 'More options';

  @override
  String get debtActionClose => 'Close debt';

  @override
  String get debtActionComplete => 'Complete debt';

  @override
  String get debtFormErrorDirectionLocked =>
      'You can\'t change this debt\'s direction because it already has movements recorded beyond its opening.';

  @override
  String get debtActionError => 'We couldn\'t complete that action. Try again.';

  @override
  String get debtActionCloseSuccess => 'Debt completed';

  @override
  String get debtCloseSheetTitle => 'Close this debt?';

  @override
  String debtCloseSheetMessageIOwe(String amount, String counterparty) {
    return 'You owe $counterparty $amount. Closing it will remove it from your active debts and stop reminding you to pay it.';
  }

  @override
  String debtCloseSheetMessageIOweNoCounterparty(String amount) {
    return 'You owe $amount. Closing it will remove it from your active debts and stop reminding you to pay it.';
  }

  @override
  String debtCloseSheetMessageOwedToMe(String counterparty, String amount) {
    return '$counterparty owes you $amount. Closing it will remove it from your active debts and stop reminding you to collect it.';
  }

  @override
  String debtCloseSheetMessageOwedToMeNoCounterparty(String amount) {
    return 'You are owed $amount. Closing it will remove it from your active debts and stop reminding you to collect it.';
  }

  @override
  String get debtCloseInfoLabel => 'Balance pending at close';

  @override
  String get debtCloseCta => 'Close debt';

  @override
  String get debtCelebrationTitleIOwe =>
      'Congrats! You don\'t owe anything anymore';

  @override
  String get debtCelebrationTitleOwedToMe =>
      'Congrats! Nothing left to collect';

  @override
  String debtCelebrationMessageIOwe(
      String name, String amount, String duration) {
    return 'You finished paying off $name. You paid $amount in total over $duration.';
  }

  @override
  String debtCelebrationMessageOwedToMe(
      String name, String amount, String duration) {
    return 'You finished collecting $name. You collected $amount in total over $duration.';
  }

  @override
  String get debtCelebrationStatTotalPaidIOwe => 'Total paid';

  @override
  String get debtCelebrationStatTotalPaidOwedToMe => 'Total collected';

  @override
  String get debtCelebrationStatDuration => 'Duration';

  @override
  String get debtCelebrationDismiss => 'Not now';

  @override
  String get debtCelebrationComplete => 'Complete';

  @override
  String debtDurationMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count months',
      one: '1 month',
    );
    return '$_temp0';
  }

  @override
  String debtDurationDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get debtDirectionIOwePast => 'Owed';

  @override
  String get debtDirectionOwedToMePast => 'Was owed';

  @override
  String debtCardStatusPaid(String date) {
    return 'Paid · $date';
  }

  @override
  String debtCardStatusClosed(String date) {
    return 'Closed · $date';
  }

  @override
  String get debtsTabActive => 'Active';

  @override
  String get debtsTabClosed => 'Closed';

  @override
  String get debtsClosedPaidLabel => 'I paid';

  @override
  String get debtsClosedCollectedLabel => 'I was paid';

  @override
  String get debtsClosedEmptyMessage => 'You haven\'t closed any debt yet';

  @override
  String get debtsActiveEmptyMessage => 'You have no active debts';

  @override
  String get moreScheduledPayments => 'Scheduled payments';

  @override
  String get moreScheduledPaymentsDescription =>
      'Automatic payments and income';

  @override
  String get moreReports => 'Charts and reports';

  @override
  String get moreReportsDescription => 'See your finances in charts';

  @override
  String get moreGoalsDescription => 'Save toward your goals';

  @override
  String get moreImportExport => 'Import and export';

  @override
  String get moreImportExportDescription => 'Save a copy or bring in your data';

  @override
  String get moreSettings => 'Settings';

  @override
  String get moreSettingsDescription => 'Preferences and your account';

  @override
  String get moreSignOut => 'Sign out';

  @override
  String get authContinueWithGoogle => 'Continue with Google';

  @override
  String get authContinueWithApple => 'Continue with Apple';

  @override
  String get authContinueWithoutAccount => 'Continue without an account';

  @override
  String get authLoginTitle => 'Never lose your progress';

  @override
  String get authLoginSubtitle =>
      'An automatic backup of your accounts and transactions, ready whenever you need it.';

  @override
  String get authTrustRow =>
      'Use the app from any phone without losing your history';

  @override
  String get authGoogleLoading => 'Connecting to Google…';

  @override
  String get authAppleLoading => 'Connecting to Apple…';

  @override
  String get authGoogleErrorSnackbar => 'We couldn\'t sign you in with Google';

  @override
  String get authAppleErrorSnackbar => 'We couldn\'t sign you in with Apple';

  @override
  String get authAccountConflictTitle =>
      'Another account\'s data is on this device';

  @override
  String get authAccountConflictMessage =>
      'To continue with this account, the other account\'s data saved on this device has to be deleted first. Any changes that haven\'t been uploaded to the cloud will be lost.';

  @override
  String get authAccountConflictConfirmCta => 'Delete and continue';

  @override
  String get authMergeTitle => 'Your data is safe';

  @override
  String get authMergeSubtitle =>
      'We combined everything you already had saved with your account. Nothing was lost along the way.';

  @override
  String get authMergeStatAccounts => 'Accounts';

  @override
  String get authMergeStatTransactions => 'Transactions';

  @override
  String get authMergeStatCategories => 'Categories';

  @override
  String get authMergeCaption => 'Your devices will stay automatically synced';

  @override
  String get authMergeCta => 'Go to my finances';

  @override
  String get authMergeErrorTitle => 'We couldn\'t merge your data';

  @override
  String get authMergeErrorMessage =>
      'Your data is still safe on this device. Try again once you have a connection.';

  @override
  String get authSignOutSheetTitle => 'Sign out';

  @override
  String get authSignOutSheetMessage =>
      'Your accounts and transactions will stay saved on this phone. You\'ll stop syncing until you sign in again.';

  @override
  String get authSignOutSheetMessageDeleting =>
      'You\'ll stop syncing until you sign in again.';

  @override
  String get authSignOutCta => 'Sign out';

  @override
  String get authSignOutDeleteCta => 'Delete and sign out';

  @override
  String get authSignOutDeleteOptInTitle => 'Also delete this phone\'s data';

  @override
  String get authSignOutDeleteOptInSubtitle =>
      'Your cloud account stays untouched: sign in again and you get it all back.';

  @override
  String get authSignOutUnsyncedTitle =>
      'Some changes haven\'t been uploaded yet';

  @override
  String authSignOutUnsyncedBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count changes are still saved only on this phone. If you delete now, those changes won\'t make it to the cloud.',
      one:
          '1 change is still saved only on this phone. If you delete now, that change won\'t make it to the cloud.',
    );
    return '$_temp0';
  }

  @override
  String get authSignOutWipeErrorMessage =>
      'We signed you out, but couldn\'t delete this phone\'s data. It\'s still here.';

  @override
  String get authSignOutFailedMessage =>
      'We couldn\'t sign you out, so nothing was deleted from this phone. Please try again.';

  @override
  String get authDeleteStep1Title => 'Delete your account';

  @override
  String get authDeleteStep1Message =>
      'This action is irreversible. All your cloud data will be permanently deleted: accounts, transactions, categories and everything else tied to your account.';

  @override
  String get authDeleteStep1Cta => 'Delete account';

  @override
  String get authDeleteStep1ErrorTitle => 'We couldn\'t delete your account';

  @override
  String get authDeleteStep1ErrorMessage =>
      'There was a problem connecting to the server and we couldn\'t complete the request. Your data is still safe on this device — try again.';

  @override
  String get authDeleteStep1SignedOutWarningTitle => 'You\'re not signed in';

  @override
  String get authDeleteStep1SignedOutWarningBody =>
      'If you also want to delete your cloud account, sign in first. If you continue without signing in, we\'ll only delete the information stored on this device.';

  @override
  String get authDeleteStep2Title =>
      'What should we do with your data on this phone?';

  @override
  String get authDeleteStep2Subtitle =>
      'Your cloud account has already been deleted. Choose what happens to what\'s still saved here, on this device.';

  @override
  String get authDeleteStep2LocalOnlySubtitle =>
      'You weren\'t signed in, so we\'re only going to delete what\'s saved on this device — your cloud account wasn\'t affected. Choose what happens to the local data.';

  @override
  String get authDeleteStep2NeverSignedInSubtitle =>
      'You\'ve never signed in on this device, so there\'s no cloud account. Choose what happens to what\'s saved here.';

  @override
  String get authDeleteStep2KeepTitle => 'Keep my data on this device';

  @override
  String get authDeleteStep2KeepSubtitle =>
      'Keep using billetudo without an account, with what you already logged.';

  @override
  String get authDeleteStep2DeleteTitle => 'Also delete this device\'s data';

  @override
  String get authDeleteStep2DeleteSubtitle =>
      'Erases all of your local history.';

  @override
  String get authDeleteStep2Cta => 'Continue';

  @override
  String get authDeleteStep3Title => 'Done, your account was deleted';

  @override
  String get authDeleteStep3Subtitle =>
      'We no longer have any of your data in the cloud. You can keep using billetudo whenever you want, with or without an account.';

  @override
  String get authDeleteStep3LocalOnlyTitle =>
      'Done, we deleted your data on this device';

  @override
  String get authDeleteStep3LocalOnlySubtitle =>
      'Since you weren\'t signed in, your cloud account still exists. If you also want to delete it, sign in and repeat this process.';

  @override
  String get authDeleteStep3NeverSignedInTitle =>
      'Done, we deleted your data on this device';

  @override
  String get authDeleteStep3NeverSignedInSubtitle =>
      'We deleted the information saved on this device. You can keep using billetudo whenever you want, with or without an account.';

  @override
  String get authDeleteStep3Cta => 'Go to home';

  @override
  String get authSessionProviderGoogle => 'Signed in with Google';

  @override
  String get authSessionProviderApple => 'Signed in with Apple';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsAccountSection => 'Account and backup';

  @override
  String get settingsBackupTitle => 'Back up to the cloud';

  @override
  String get settingsBackupSubtitle => 'Keep your data safe';

  @override
  String get settingsBudgetSection => 'Budget';

  @override
  String get settingsPreferencesSection => 'Preferences';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsAppearanceLight => 'Light';

  @override
  String get settingsAppearanceDark => 'Dark';

  @override
  String get settingsAppearanceSystem => 'System';

  @override
  String get settingsCurrency => 'Currency';

  @override
  String get settingsCurrencySubtitle =>
      'Choose the currency you log your transactions in';

  @override
  String get settingsQuickAccessOrder => 'Quick-access order';

  @override
  String get settingsQuickAccessOrderSubtitle =>
      'Choose the order of Home\'s quick-access shortcuts';

  @override
  String get settingsQuickAccessOrderTitle => 'Quick access';

  @override
  String get settingsQuickAccessOrderHint =>
      'Press and hold to drag and reorder';

  @override
  String get settingsWidgetTitle => 'Quick-capture widget';

  @override
  String get settingsWidgetSubtitle =>
      'Add it to your home screen to log an expense or income in one tap, without opening the app. Press and hold your home screen, tap Widgets and look for Billetudo.';

  @override
  String get settingsDeleteAccount => 'Delete account';

  @override
  String get budgetsTitle => 'Budgets';

  @override
  String get budgetsAdd => 'New budget';

  @override
  String get budgetsNewCta => '+ New budget';

  @override
  String get budgetsEmptyMessage => 'You don\'t have any budgets yet';

  @override
  String get budgetsEmptyCta => 'Create budget';

  @override
  String get budgetsEmptyDescription =>
      'Create one to keep an effortless eye on your spending';

  @override
  String get budgetsLoading => 'Loading your budgets';

  @override
  String get budgetsErrorTitle => 'We couldn\'t load your budgets';

  @override
  String get budgetsMenuHistory => 'View history';

  @override
  String get budgetsMenuTooltip => 'More options';

  @override
  String get budgetRemainingLabel => 'You have left';

  @override
  String get budgetOverspentLabel => 'Over by';

  @override
  String get budgetAtRiskLabel => 'Could exceed by';

  @override
  String budgetResetsOn(String date) {
    return 'resets on $date';
  }

  @override
  String budgetEndsOn(String date) {
    return 'ends on $date';
  }

  @override
  String get budgetScopeGlobal => 'All spending';

  @override
  String get budgetScopeStranded => 'No valid scope';

  @override
  String budgetScopeAccounts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count accounts',
      one: '$count account',
    );
    return '$_temp0';
  }

  @override
  String budgetScopeCategories(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count categories',
      one: '$count category',
    );
    return '$_temp0';
  }

  @override
  String budgetPercent(int pct) {
    return '$pct%';
  }

  @override
  String budgetDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days left',
      one: '$count day left',
      zero: 'Last day',
    );
    return '$_temp0';
  }

  @override
  String budgetEndsInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ends in $count days',
      one: 'Ends in $count day',
      zero: 'Last day',
    );
    return '$_temp0';
  }

  @override
  String budgetProgressBreakdown(String spent, String amount) {
    return '$spent of $amount';
  }

  @override
  String get budgetActivityTitle => 'This period\'s transactions';

  @override
  String budgetActivityCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions',
      one: '$count transaction',
    );
    return '$_temp0';
  }

  @override
  String get budgetActivityEmpty => 'No transactions in this period';

  @override
  String get budgetActivityNettedTransferTitle => 'Internal transfer';

  @override
  String get budgetScheduledLabel => 'Scheduled';

  @override
  String budgetScheduledEntrySub(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count upcoming payments',
      one: '$count upcoming payment',
    );
    return '$_temp0';
  }

  @override
  String budgetScheduledEntrySubRisk(String amount) {
    return 'Would go over budget by $amount';
  }

  @override
  String budgetScheduledCaption(String amount, int pct) {
    return '+ $amount scheduled (reaches $pct% if it goes through)';
  }

  @override
  String budgetScheduledCaptionRisk(String amount, String overage) {
    return '+ $amount scheduled — would go over budget by $overage';
  }

  @override
  String budgetScheduledFreeCaption(String amount) {
    return '$amount would be free if you approve the scheduled payments';
  }

  @override
  String get budgetScheduledSheetTitle => 'Scheduled payments for this period';

  @override
  String get budgetScheduledSheetSeeAll => 'See all scheduled payments';

  @override
  String budgetScheduledSheetHint(String amount) {
    return '$amount of what\'s set aside this period.';
  }

  @override
  String get budgetScheduledSheetEmpty =>
      'No scheduled payments in this period yet';

  @override
  String budgetScheduledRowSubtitle(String date, String accountName) {
    return 'Next: $date · $accountName';
  }

  @override
  String get budgetOneOffWindow => 'Single window';

  @override
  String get budgetPeriodPreviousTooltip => 'Previous period';

  @override
  String get budgetPeriodNextTooltip => 'Next period';

  @override
  String get budgetPeriodStatusCurrent => 'current';

  @override
  String get budgetPeriodStatusPast => 'past';

  @override
  String get budgetPeriodStatusFuture => 'upcoming';

  @override
  String get budgetActionClose => 'Close (save to history)';

  @override
  String get budgetActionDelete => 'Delete';

  @override
  String get budgetActionDeleteBudget => 'Delete budget';

  @override
  String get budgetActionAdjustAmount => 'Adjust amount — this period';

  @override
  String get budgetDetailActionsSubtitle => 'Budget actions';

  @override
  String get budgetActionUseAsFeatured => 'Feature on Home';

  @override
  String get budgetActionUseAsFeaturedSubtitle =>
      'Replaces the budget you currently have featured, if any.';

  @override
  String get budgetActionRemoveFeatured => 'Remove from Home';

  @override
  String get budgetDeleteConfirmMessage =>
      'This budget will be deleted. You can undo this right after deleting.';

  @override
  String get budgetFormNewTitle => 'New budget';

  @override
  String get budgetFormEditTitle => 'Edit budget';

  @override
  String get budgetFormNameLabel => 'Name';

  @override
  String get budgetFormIconNameLabel => 'Icon and name';

  @override
  String budgetFormRowValue(String label, String value) {
    return '$label: $value';
  }

  @override
  String get budgetFormScopeAllHint =>
      'Covers all your spending: every account and category.';

  @override
  String get budgetFormNameHint => 'e.g. Monthly groceries';

  @override
  String get budgetErrorName => 'Enter a name for the budget.';

  @override
  String get budgetErrorAmount => 'Enter an amount greater than zero.';

  @override
  String get budgetErrorEndDate => 'Choose an end date after the start date.';

  @override
  String get budgetFormIconLabel => 'Icon';

  @override
  String get budgetFormAmountLabel => 'Amount';

  @override
  String get budgetFormRepeatLabel => 'Repeat';

  @override
  String get budgetFormRepeatPeriodic => 'Recurring';

  @override
  String get budgetFormRepeatOneOff => 'One-off';

  @override
  String get budgetFormPeriodLabel => 'Frequency';

  @override
  String get budgetPeriodWeekly => 'Weekly';

  @override
  String get budgetPeriodBiweekly => 'Fortnightly';

  @override
  String get budgetPeriodMonthly => 'Monthly';

  @override
  String get budgetPeriodYearly => 'Yearly';

  @override
  String get budgetFormStartLabel => 'Start';

  @override
  String get budgetFormEndLabel => 'End';

  @override
  String get budgetFormEndHint => 'Pick a date';

  @override
  String get budgetFormRepeatUntilLabel => 'Repeat until';

  @override
  String get budgetFormForever => 'Forever';

  @override
  String get budgetFormUntilDate => 'Until a date';

  @override
  String get budgetFormScopeLabel => 'Scope';

  @override
  String get budgetFormScopeAll => 'All';

  @override
  String get budgetFormScopeCustom => 'Custom';

  @override
  String get budgetFormAccountsRow => 'Accounts';

  @override
  String get budgetFormCategoriesRow => 'Categories';

  @override
  String get budgetScopeAllAccounts => 'All accounts';

  @override
  String get budgetScopeAllCategories => 'All categories';

  @override
  String budgetFormThresholdRow(int pct) {
    return 'Alert me at $pct% of the budget';
  }

  @override
  String get budgetFormThresholdOff => 'Don\'t alert me';

  @override
  String get budgetFormCreateCta => 'Create budget';

  @override
  String get budgetFormSaveCta => 'Save changes';

  @override
  String get budgetThresholdTitle => 'Alert me when I\'ve spent…';

  @override
  String get budgetThresholdHint =>
      'We\'ll send you a local notice when you reach that % — free of charge.';

  @override
  String get budgetThresholdRecommended => 'Recommended';

  @override
  String get budgetThresholdCustom => 'Custom';

  @override
  String get budgetThresholdCustomSubtitle => 'Set your own %';

  @override
  String get budgetThresholdCustomTitle => 'Set your own %';

  @override
  String get budgetThresholdCustomHint =>
      'Adjust the percentage in steps of 5.';

  @override
  String get budgetThresholdOffSubtitle => 'Turns off this budget\'s alert';

  @override
  String get budgetThresholdDecrease => 'Lower the percentage';

  @override
  String get budgetThresholdIncrease => 'Raise the percentage';

  @override
  String get budgetIconSheetTitle => 'Choose icon';

  @override
  String get budgetIconSheetHint =>
      'The icon shows on a neutral background — no color per budget.';

  @override
  String get budgetsHistoryTitle => 'History';

  @override
  String get budgetsHistoryEmpty => 'You haven\'t closed any budgets';

  @override
  String get budgetsHistoryEmptyDescription =>
      'When you close one, you\'ll find it here to review or reactivate';

  @override
  String get budgetsHistoryLoading => 'Loading your history';

  @override
  String get budgetDetailLoading => 'Loading the budget';

  @override
  String get budgetFormLoading => 'Loading the form';

  @override
  String budgetClosedOn(String date) {
    return 'Closed $date';
  }

  @override
  String get budgetsHistorySubtitle => 'Closed budgets';

  @override
  String get budgetsHistoryHint =>
      'You keep them without deleting. Reactivate them whenever you want.';

  @override
  String get budgetsMenuOptions => 'Options';

  @override
  String get budgetsMenuHistorySubtitle => 'Closed budgets';

  @override
  String get budgetsMenuEnableEnvelope => 'Turn on envelope mode';

  @override
  String get budgetsMenuEnableEnvelopeSubtitle =>
      'Split all your income into envelopes';

  @override
  String get budgetsMenuDisableEnvelopeSubtitle => 'Back to the normal list';

  @override
  String get budgetsEnvelopeBadge => 'Envelope mode';

  @override
  String budgetsEnvelopeIncome(String income) {
    return 'Income $income';
  }

  @override
  String budgetsEnvelopeAssigned(String assigned) {
    return 'Assigned $assigned';
  }

  @override
  String budgetsEnvelopeNudge(String amount) {
    return 'Almost there: give the remaining $amount a job.';
  }

  @override
  String budgetsEnvelopeNudgeOver(String amount) {
    return 'You assigned $amount more than came in. Adjust an envelope whenever you like.';
  }

  @override
  String get budgetAssignedLabel => 'Assigned';

  @override
  String get budgetReactivate => 'Reactivate';

  @override
  String get budgetResultWithin => 'Ended within budget';

  @override
  String budgetResultOverspent(String amount) {
    return 'Over by $amount';
  }

  @override
  String deleteImpactBudgets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Used in $count budgets.',
      one: 'Used in 1 budget.',
    );
    return '$_temp0';
  }

  @override
  String get settingsEnvelopeMode => 'Envelope mode';

  @override
  String get settingsEnvelopeModeSubtitle =>
      'Split your entire income into envelopes';

  @override
  String get settingsEnvelopeWhatIs => 'What is it?';

  @override
  String get envelopeInfoTitle => 'What is envelope mode?';

  @override
  String get envelopeInfoBody =>
      'It\'s a way of budgeting where you give every cent a job. You split all of the month\'s income into \'envelopes\' — your budgets — until nothing is left unassigned.';

  @override
  String get envelopeInfoBulletJobs =>
      'That\'s how you decide where your money goes before you spend it: spend, save or pay off debt.';

  @override
  String get envelopeInfoBulletZero =>
      'When \'Unassigned\' reaches \$0, every cent has a purpose.';

  @override
  String get envelopeInfoReassure =>
      'It\'s optional and blocks nothing. Turn it on or off whenever you like.';

  @override
  String get envelopeInfoActivate => 'Turn on envelope mode';

  @override
  String get envelopeInfoGotIt => 'Got it';

  @override
  String get budgetsMenuDisableEnvelope => 'Turn off envelope mode';

  @override
  String get budgetsEnvelopeUnassignedLabel => 'Unassigned this month';

  @override
  String get budgetsEnvelopeOverLabel => 'Over-assigned';

  @override
  String get budgetsEnvelopeAllAssigned => 'Every cent has a job';

  @override
  String get firstLaunchOfflineTitle => 'Connect to continue';

  @override
  String get firstLaunchOfflineSubtitle =>
      'We need an internet connection to finish setting up your account. Try again once you have signal.';

  @override
  String get firstLaunchOfflineRetrying => 'Retrying...';

  @override
  String get splashLoadingCaption => 'Loading your finances...';

  @override
  String get brandWordmark => 'Billetudo';

  @override
  String get scheduledPaymentsTitle => 'Scheduled payments';

  @override
  String get scheduledPaymentsAdd => 'New scheduled payment';

  @override
  String get scheduledPaymentsLoading => 'Loading your scheduled payments';

  @override
  String get scheduledPaymentUntitled => 'Scheduled payment';

  @override
  String get scheduledPaymentsEmptyMessage =>
      'You have no scheduled payments yet';

  @override
  String get scheduledPaymentsErrorTitle =>
      'We couldn\'t load your scheduled payments';

  @override
  String get scheduledPaymentsErrorLocalFirst =>
      'Your data is still stored on your device. Try again.';

  @override
  String scheduledPaymentsActiveCount(int count) {
    return 'Active · $count';
  }

  @override
  String get scheduledPendingTitle => 'Pending confirmation';

  @override
  String get scheduledPendingEmpty =>
      'You don\'t have any payments to confirm.';

  @override
  String get scheduledReviewAll => 'Review all';

  @override
  String get scheduledPendingBadge => 'Pending confirmation';

  @override
  String get scheduledOnceBadge => 'One-time payment';

  @override
  String get scheduledInactiveBadge => 'Inactive';

  @override
  String get scheduledConfirmationSheetTitle => 'Confirm payment';

  @override
  String get scheduledConfirmationSheetConfirm => 'Confirm';

  @override
  String get scheduledConfirmationSheetSkip => 'Skip';

  @override
  String get scheduledConfirmationSheetSnooze => 'Snooze';

  @override
  String scheduledGuidedReviewPosition(int position, int total) {
    return 'Payment $position of $total';
  }

  @override
  String get scheduledUndoSkipMessage => 'Payment skipped';

  @override
  String get scheduledUndoSnoozeMessage => 'Payment snoozed';

  @override
  String get scheduledSnoozeSheetTitle => 'Snooze payment';

  @override
  String get scheduledSnoozeSheetSave => 'Snooze';

  @override
  String get scheduledDeleteSheetTitle => 'Delete this scheduled payment?';

  @override
  String get scheduledDeleteSheetMessage =>
      'Future payments stop being generated. The transactions it already generated stay in your history.';

  @override
  String get scheduledDeleteSheetTitleInstallment => 'Delete this installment?';

  @override
  String get scheduledDeleteSheetMessageInstallment =>
      'The installment stops being scheduled. The debt and the payments it already recorded stay in your history.';

  @override
  String get scheduledPaymentFormNewTitle => 'New scheduled payment';

  @override
  String get scheduledPaymentFormEditTitle => 'Edit scheduled payment';

  @override
  String get scheduledPaymentFormNextDateLabel => 'First payment';

  @override
  String get scheduledPaymentFormOnceDateLabel => 'Payment date';

  @override
  String get scheduledPaymentFormModeSectionLabel => 'When the date arrives';

  @override
  String get scheduledPaymentFormTagNew => 'Tag';

  @override
  String get scheduledPaymentFormFrequencyLabel => 'Frequency';

  @override
  String get scheduledPaymentFormCategoryMoreLabel => 'Other';

  @override
  String get scheduledPaymentErrorAccount => 'Choose an account.';

  @override
  String get scheduledPaymentErrorAmount =>
      'Enter an amount greater than zero.';

  @override
  String get scheduledPaymentErrorTransferAccount =>
      'Choose the destination account.';

  @override
  String get scheduledPaymentErrorCategory => 'Choose a category.';

  @override
  String get scheduledPaymentInstallmentAmountExceedsError =>
      'The installment can\'t be larger than the debt balance.';

  @override
  String get scheduledPaymentFormNotFoundError =>
      'This scheduled payment no longer exists. You may have already deleted it.';

  @override
  String get scheduledPaymentFormSaveError =>
      'We couldn\'t save your changes. Please try again.';

  @override
  String get scheduledPaymentFormIntervalStepperLabel => 'Repeat every';

  @override
  String get scheduledPaymentFormEndDateLabel => 'Ends';

  @override
  String get scheduledPaymentFormEndDateNone => 'Forever';

  @override
  String get scheduledPaymentFormModeAutomaticTitle => 'Automatic';

  @override
  String get scheduledPaymentFormModeAutomaticSubtitle =>
      'Records itself when the date arrives';

  @override
  String get scheduledPaymentFormModeManualTitle => 'Manual';

  @override
  String get scheduledPaymentFormModeManualSubtitle =>
      'For now, you\'ll need to confirm it yourself';

  @override
  String get scheduledPaymentFormDeleteAction => 'Delete scheduled payment';

  @override
  String get scheduledPaymentInstallmentTitle => 'Set up installment';

  @override
  String get scheduledPaymentInstallmentEditTitle => 'Edit installment';

  @override
  String get scheduledPaymentInstallmentDeleteAction => 'Delete installment';

  @override
  String get scheduledPaymentInstallmentBanner =>
      'This creates a scheduled payment linked to this debt. Confirm or postpone it in Scheduled payments.';

  @override
  String get scheduledPaymentDetailLinkedDebtLabel => 'Installment of';

  @override
  String get scheduledPaymentDetailLinkedGoalEyebrow => 'LINKED GOAL';

  @override
  String get scheduledPaymentDetailLinkedGoalLabel => 'Contribution to';

  @override
  String get scheduledDebtChipLabel => 'Debt';

  @override
  String get scheduledFrequencyOnce => 'Once only';

  @override
  String get scheduledFrequencyDaily => 'every day';

  @override
  String get scheduledFrequencyWeekly => 'every week';

  @override
  String get scheduledFrequencyMonthly => 'every month';

  @override
  String get scheduledFrequencyYearly => 'every year';

  @override
  String get scheduledFrequencyChipOnce => 'Once';

  @override
  String get scheduledFrequencyChipDaily => 'Day';

  @override
  String get scheduledFrequencyChipWeekly => 'Week';

  @override
  String get scheduledFrequencyChipMonthly => 'Month';

  @override
  String get scheduledFrequencyChipYearly => 'Year';

  @override
  String get scheduledPaymentDetailTitle => 'Detail';

  @override
  String scheduledPaymentDetailNextPayment(String date) {
    return 'Next payment: $date';
  }

  @override
  String get scheduledPaymentDetailHistoryTitle => 'History';

  @override
  String get scheduledPaymentDetailHistoryEmpty =>
      'No transaction has been generated for this scheduled payment yet.';

  @override
  String get scheduledSkippedBadge => 'Skipped';

  @override
  String get scheduledRecoverAction => 'Recover';

  @override
  String get scheduledRecoverMessage => 'Payment recovered';

  @override
  String get scheduledPaymentDetailHeroLabel => 'NEXT PAYMENT';

  @override
  String scheduledPaymentDetailRecurrenceOnce(String date) {
    return 'Just once on $date';
  }

  @override
  String scheduledPaymentDetailRecurrenceForever(String unit, String date) {
    return 'Repeats $unit from $date, forever';
  }

  @override
  String scheduledPaymentDetailRecurrenceUntil(
      String unit, String date, String endDate) {
    return 'Repeats $unit from $date, until $endDate';
  }

  @override
  String get scheduledRecurrenceUnitDaily => 'every day';

  @override
  String scheduledRecurrenceUnitDailyInterval(int interval) {
    return 'every $interval days';
  }

  @override
  String get scheduledRecurrenceUnitWeekly => 'every week';

  @override
  String scheduledRecurrenceUnitWeeklyInterval(int interval) {
    return 'every $interval weeks';
  }

  @override
  String get scheduledRecurrenceUnitMonthly => 'every month';

  @override
  String scheduledRecurrenceUnitMonthlyInterval(int interval) {
    return 'every $interval months';
  }

  @override
  String get scheduledRecurrenceUnitYearly => 'every year';

  @override
  String scheduledRecurrenceUnitYearlyInterval(int interval) {
    return 'every $interval years';
  }

  @override
  String get scheduledPaymentDetailModeLabel => 'Recording mode';

  @override
  String get scheduledPaymentDetailModeAutomatic => 'Automatic';

  @override
  String get scheduledPaymentDetailModeManual => 'Manual';

  @override
  String get scheduledPaymentDetailAccountLabel => 'Account';

  @override
  String get scheduledPaymentDetailStatusLabel => 'Status';

  @override
  String get scheduledPaymentDetailStatusActive => 'Active';

  @override
  String get scheduledPaymentDetailStatusFinished => 'Finished';

  @override
  String get scheduledPaymentDetailHeroLabelExecuted => 'PAYMENT MADE';

  @override
  String get scheduledPaymentDetailConfirmNowCta => 'Confirm now';

  @override
  String get scheduledPaymentDetailConfirmNowError =>
      'We couldn\'t confirm this payment now. Please try again.';

  @override
  String get scheduledPaymentDetailTagsLabel => 'Tags';

  @override
  String get scheduledPaymentDetailTagsEmpty => 'No tags';

  @override
  String get scheduledPaymentBridgeTitle => 'Is this a scheduled payment?';

  @override
  String get scheduledPaymentBridgeMessage =>
      'You picked a future date. A future-dated movement is saved as a scheduled payment, so it only applies once the day arrives.';

  @override
  String get scheduledPaymentBridgeAccept => 'Yes, schedule it';

  @override
  String get scheduledPaymentBridgeDecline => 'Change the date';

  @override
  String scheduledFinishedCount(int count) {
    return 'Finished · $count';
  }

  @override
  String get scheduledFinishedCaption =>
      'They no longer create transactions. The ones they already created stay in your accounts.';

  @override
  String get scheduledFinishedCardChip => 'Finished';

  @override
  String get scheduledFinishedErrorTitle =>
      'We couldn\'t load your finished payments';

  @override
  String scheduledFinishedLastPayment(String date) {
    return 'Last payment · $date';
  }

  @override
  String get scheduledPaymentsNoActiveMessage =>
      'You don\'t have any active scheduled payments right now';

  @override
  String scheduledPaymentsNoActiveDescription(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Your $count finished payments are still available under \"Finished\".',
      one: 'Your finished payment is still available under \"Finished\".',
    );
    return '$_temp0';
  }

  @override
  String scheduledPendingCardOverflow(int count) {
    return 'See the other $count pending';
  }

  @override
  String scheduledPendingCardTitle(int count) {
    return 'Pending confirmation $count';
  }

  @override
  String get scheduledPendingCardCaption =>
      'They haven\'t affected your balance yet';

  @override
  String get scheduledPaymentsEmptyCta => 'Schedule a payment';

  @override
  String get scheduledManualNotifyChip => 'We\'ll remind you';

  @override
  String get scheduledDueToday => 'Due today';

  @override
  String get scheduledDueOneDayAgo => '1 day ago';

  @override
  String scheduledDueDaysAgo(int count) {
    return '$count days ago';
  }

  @override
  String scheduledDueInDays(int count) {
    return 'in $count days';
  }

  @override
  String get scheduledDueInOneDay => 'in 1 day';

  @override
  String scheduledConfirmationSheetScopeNote(String amount) {
    return 'What you edit applies to this payment only. The template stays the same and next month it will propose $amount again.';
  }

  @override
  String scheduledConfirmationSheetAccumulatedTitle(
      int count, String template) {
    return 'You have $count unconfirmed payments for $template';
  }

  @override
  String scheduledConfirmationSheetAccumulatedSub(String date, int others) {
    String _temp0 = intl.Intl.pluralLogic(
      others,
      locale: localeName,
      other: 'The other $others stay on your list.',
      one: 'The other one stays on your list.',
    );
    return 'You\'re now confirming the oldest one, from $date. $_temp0';
  }

  @override
  String get scheduledConfirmationSheetAmountLabel => 'Amount to record';

  @override
  String get scheduledConfirmationSheetTransferAmountLabel =>
      'Amount to transfer';

  @override
  String get scheduledConfirmationSheetSourceAccountLabel => 'From account';

  @override
  String get scheduledConfirmationSheetTargetAccountLabel => 'To account';

  @override
  String get scheduledDetailActionsSheetSubtitle => 'Scheduled payment actions';

  @override
  String get scheduledDetailActionsSnooze => 'Snooze this payment';

  @override
  String get scheduledDetailActionsDelete => 'Delete scheduled payment';

  @override
  String get scheduledDetailActionsDeleteInstallment => 'Delete installment';

  @override
  String get scheduledSnoozeSheetSectionTitle => 'Pick the new date';

  @override
  String get scheduledConfirmationSheetEditTooltip => 'Edit template';

  @override
  String get scheduledConfirmationSheetViewDetails =>
      'View history and details';

  @override
  String get scheduledGuidedReviewExit => 'Exit';

  @override
  String get scheduledGuidedReviewConfirmNext => 'Confirm and next';

  @override
  String scheduledSnoozeContextLine(String date) {
    return 'Was due on $date · move it forward';
  }

  @override
  String get budgetAdjustSheetTitle => 'Adjust amount';

  @override
  String budgetAdjustCurrentAmountInline(String amount) {
    return 'Current $amount';
  }

  @override
  String budgetAdjustNewAmountLabel(String range) {
    return 'New amount · $range';
  }

  @override
  String budgetAdjustExplainer(String resumeDate, String originalAmount) {
    return 'On $resumeDate it goes back to $originalAmount automatically.';
  }

  @override
  String get budgetAdjustApplyCta => 'Apply changes';

  @override
  String get budgetAdjustRemoveCta => 'Revert adjustment';

  @override
  String get budgetAdjustBannerLabel => 'Amount adjustment';

  @override
  String budgetAdjustBannerSub(String amount, String range) {
    return '$amount · $range';
  }

  @override
  String get budgetAdjustScheduledSnackbar =>
      'Adjustment scheduled for the selected period.';

  @override
  String get budgetAdjustUpdatedSnackbar => 'Adjustment updated.';

  @override
  String get budgetAdjustCancelledSnackbar =>
      'Adjustment reverted — the period goes back to the usual amount.';

  @override
  String get goalsTitle => 'Goals';

  @override
  String get goalsAdd => 'New goal';

  @override
  String get goalsErrorTitle => 'We couldn\'t load your goals';

  @override
  String get goalsEmptyMessage => 'Choose something to save for';

  @override
  String get goalsEmptyDescription =>
      'Give your money a purpose. Start with an idea or create your own.';

  @override
  String get goalsEmptyTemplatesTitle => 'Start with a template';

  @override
  String get goalsEmptyCustomCta => 'Create a custom goal';

  @override
  String get goalsArchivedCta => 'Archived goals';

  @override
  String get goalsArchivedTitle => 'Archived goals';

  @override
  String get goalsArchivedEmptyMessage => 'You haven\'t archived any goal yet';

  @override
  String get goalsArchivedEmptyDescription =>
      'When you finish or pause a goal, archive it: it keeps its progress and history, and leaves your main list.';

  @override
  String goalCoherenceMessage(String amount) {
    return 'Your goals exceed the account\'s real balance by $amount';
  }

  @override
  String goalMomentumStreak(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks weeks in a row',
      one: '1 week in a row',
    );
    return '$_temp0';
  }

  @override
  String get goalMomentumStreakSub =>
      'Your best contributing streak. Keep it up!';

  @override
  String get goalMomentumBrokenTitle => 'Pick your saving streak back up';

  @override
  String goalMomentumBrokenSub(int weeks) {
    String _temp0 = intl.Intl.pluralLogic(
      weeks,
      locale: localeName,
      other: '$weeks weeks since your last contribution · come back whenever',
      one: '1 week since your last contribution · come back whenever',
    );
    return '$_temp0';
  }

  @override
  String goalMomentumMilestone(int pct, String goalName, String amount) {
    return 'Next milestone: $pct% on $goalName · $amount to go';
  }

  @override
  String goalCardRemaining(String amount) {
    return '$amount to go';
  }

  @override
  String goalCardCompleted(String amount) {
    return 'You saved $amount';
  }

  @override
  String goalCardMeta(int pct) {
    return '$pct% complete';
  }

  @override
  String get goalCardChapterClosed => 'Achieved · chapter closed';

  @override
  String get goalDetailTitle => 'Goal';

  @override
  String goalDetailRemaining(String amount) {
    return '$amount to go';
  }

  @override
  String goalDetailAchieved(String amount) {
    return 'You saved $amount';
  }

  @override
  String goalDetailSavedOfTarget(String saved, String target) {
    return '$saved saved of $target';
  }

  @override
  String get goalActionsTooltip => 'More actions';

  @override
  String get goalEditTooltip => 'Edit goal';

  @override
  String get goalActionEditSubtitle => 'Name, target, date or account';

  @override
  String get goalActionArchive => 'Archive goal';

  @override
  String get goalActionArchiveSubtitle =>
      'Leaves the list and keeps its history';

  @override
  String get goalActionUnarchive => 'Unarchive goal';

  @override
  String get goalActionUnarchiveSubtitle => 'Returns to your main list';

  @override
  String get goalActionDeleteLabel => 'Delete goal';

  @override
  String get goalActionDeleteSubtitle => 'Goes to trash; you can undo it';

  @override
  String get goalRowUnarchive => 'Unarchive';

  @override
  String get goalRowCompletedBadge => 'Achieved';

  @override
  String goalRowArchivedOn(String account, String date) {
    return '$account · archived on $date';
  }

  @override
  String goalRowArchivedOnNoAccount(String date) {
    return 'Archived on $date';
  }

  @override
  String goalRowTargetOf(String amount) {
    return 'of $amount';
  }

  @override
  String get goalArchiveSheetTitle => 'Archive this goal?';

  @override
  String get goalArchiveSheetMessage =>
      'It leaves your main list and stops accepting new movements. You can unarchive it any time.';

  @override
  String get goalArchiveConfirm => 'Archive';

  @override
  String get goalUnarchiveSheetTitle => 'Unarchive this goal?';

  @override
  String get goalUnarchiveSheetMessage =>
      'It returns to your main list and you can contribute and withdraw again.';

  @override
  String get goalUnarchiveConfirm => 'Unarchive';

  @override
  String get goalDeleteSheetTitle => 'Delete this goal?';

  @override
  String get goalDeleteSheetMessage =>
      'It moves to the trash. You can restore it as long as you haven\'t emptied the trash.';

  @override
  String goalMovementsTitle(int count) {
    return 'Movements ($count)';
  }

  @override
  String get goalMovementsSectionTitle => 'Movements';

  @override
  String get goalMovementsEmpty =>
      'You haven\'t recorded any movements for this goal yet.';

  @override
  String get goalMovementContribution => 'Contribution';

  @override
  String get goalMovementWithdrawal => 'Withdrawal';

  @override
  String get goalMovementDateLabel => 'Date';

  @override
  String get goalMovementNoteLabel => 'Note (optional)';

  @override
  String get goalMovementNoteHint => 'Add a note';

  @override
  String get goalMovementError => 'We couldn\'t save the movement. Try again.';

  @override
  String goalDateToday(String date) {
    return 'Today, $date';
  }

  @override
  String get goalContributeTitle => 'Register contribution';

  @override
  String goalContributeTitleWithName(String name) {
    return 'Contribute to $name';
  }

  @override
  String get goalContributeSubtitle => 'Adds to your goal\'s progress.';

  @override
  String get goalContributeAmountLabel => 'Contribution';

  @override
  String get goalContributeCta => 'Contribute';

  @override
  String get goalWithdrawTitle => 'Register withdrawal';

  @override
  String goalWithdrawTitleWithName(String name) {
    return 'Withdraw from $name';
  }

  @override
  String get goalWithdrawSubtitle => 'Taking money out of a goal is normal.';

  @override
  String get goalWithdrawAmountLabel => 'Withdrawal';

  @override
  String get goalMoveFundsToggleLabel => 'Move money from an account?';

  @override
  String get goalMoveFundsToggleHintContribute =>
      'Only records your goal\'s progress; no account is touched.';

  @override
  String get goalMoveFundsToggleHintWithdraw =>
      'Only records the withdrawal; no account is touched.';

  @override
  String get goalMoveFundsToggleHintContributeOn =>
      'This creates a transfer: the origin account\'s balance goes down and the goal\'s goes up.';

  @override
  String get goalMoveFundsToggleHintContributeOnBudget =>
      'This creates a transfer into your goal\'s account.';

  @override
  String get goalMoveFundsToggleHintWithdrawOn =>
      'This creates a transfer: it leaves your goal and enters the destination account.';

  @override
  String get goalContributeSourceAccountLabel => 'Origin account';

  @override
  String get goalWithdrawDestinationAccountLabel => 'Destination account';

  @override
  String get goalAccountFieldPlaceholder => 'Choose an account';

  @override
  String get goalBudgetToggleLabel => 'Include in your budget?';

  @override
  String get goalBudgetToggleHintOff =>
      'It won\'t count in your budgets or reports.';

  @override
  String get goalBudgetToggleHintOnContribute =>
      'Counts as an expense in the origin account and as income in the goal\'s.';

  @override
  String get goalBudgetToggleHintOnWithdraw =>
      'Counts as income in the destination account, per your budgets.';

  @override
  String get goalLinkTransactionCta => 'Link a movement';

  @override
  String goalLinkBannerTitle(String name) {
    return 'Link to $name';
  }

  @override
  String get goalLinkBannerBody =>
      'Choose a movement you already registered; we\'ll attribute it to this goal, not create a new one.';

  @override
  String get goalLinkError => 'We couldn\'t link the movement. Try again.';

  @override
  String get goalRecurringContributionEntryTitle =>
      'Set up a recurring contribution';

  @override
  String get goalRecurringContributionEntrySubtitle =>
      'Automate your contributions with a scheduled payment';

  @override
  String goalRecurringContributionDecisionTitle(String name) {
    return 'Recurring contribution to $name';
  }

  @override
  String get goalRecurringContributionDecisionSubtitle =>
      'It will be linked to the goal: every scheduled payment adds to your progress automatically.';

  @override
  String get goalRecurringContributionCreateNewCta => 'Create a new one';

  @override
  String get goalRecurringContributionLinkExistingCta =>
      'Link an existing scheduled payment';

  @override
  String get goalRecurringContributionFormTitle => 'Recurring contribution';

  @override
  String get goalRecurringContributionAmountLabel => 'Contribution amount';

  @override
  String get goalRecurringContributionSourceAccountLabel => 'Source account';

  @override
  String get goalRecurringContributionFrequencyLabel => 'Frequency';

  @override
  String get goalRecurringContributionSubmitCta =>
      'Create recurring contribution';

  @override
  String get goalRecurringContributionSaveError =>
      'We couldn\'t create the recurring contribution. Try again.';

  @override
  String get goalRecurringContributionBanner =>
      'This creates a scheduled payment linked to this goal. Confirm or postpone it in Scheduled payments.';

  @override
  String get goalRecurringContributionPickerTitle => 'Link a scheduled payment';

  @override
  String get goalRecurringContributionPickerSubtitle =>
      'Choose one of your scheduled payments; we\'ll attribute it to this goal, not create a new one.';

  @override
  String get goalRecurringContributionPickerEmpty =>
      'You have no scheduled payments available to link.';

  @override
  String get goalRecurringContributionLinkError =>
      'We couldn\'t link the scheduled payment. Try again.';

  @override
  String get goalWithdrawCta => 'Withdraw';

  @override
  String get goalAdjustDateCta => 'Adjust the date';

  @override
  String goalWithdrawAvailableLabel(String amount) {
    return 'Available in the goal: $amount';
  }

  @override
  String get goalWithdrawUseMaxCta => 'Use it all';

  @override
  String get goalWithdrawErrorExceedsSaved =>
      'You can\'t withdraw more than what you\'ve saved in this goal.';

  @override
  String get goalQuickAmountLabel => 'QUICK CONTRIBUTION';

  @override
  String get goalQuickAmountAddCta => 'New';

  @override
  String get goalQuickAmountFieldLabel => 'Amount';

  @override
  String get goalQuickAmountDeletedMessage => 'Quick amount deleted';

  @override
  String get goalQuickAmountUndoAction => 'Undo';

  @override
  String get goalNewQuickAmountTitle => 'New quick amount';

  @override
  String get goalNewQuickAmountSubtitle =>
      'Save an amount to contribute it with a tap next time.';

  @override
  String get goalNewQuickAmountCta => 'Create chip';

  @override
  String get goalProjectionNoTargetDate => 'No target date set';

  @override
  String get goalProjectionOverdue =>
      'The date you picked already passed and your goal is still on track. Set a new one and we\'ll re-project your arrival.';

  @override
  String get goalProjectionInsufficientHistory =>
      'Contribute a bit more to see your savings pace';

  @override
  String goalProjectionMonthlyNeeded(String amount, String date) {
    return '$amount a month gets you to your goal on $date.';
  }

  @override
  String goalProjectionOnPace(String month) {
    return 'At your pace, you\'ll get there in $month';
  }

  @override
  String goalMilestoneTitle(int pct) {
    return 'You reached $pct%!';
  }

  @override
  String goalMilestonePercent(int pct) {
    return '$pct%';
  }

  @override
  String goalMilestoneMessage(String name) {
    return 'Keep it up with $name. Every contribution brings you closer.';
  }

  @override
  String get goalMilestoneCta => 'Keep saving';

  @override
  String get goalCompletedBadge => 'Goal achieved';

  @override
  String goalCompletedTitle(String name) {
    return 'You achieved $name!';
  }

  @override
  String goalCompletedMessage(String amount) {
    return 'You saved $amount in total. This achievement stays with you.';
  }

  @override
  String get goalCompletedCreateNext => 'Create the next goal';

  @override
  String get goalCompletedArchive => 'Archive goal';

  @override
  String get goalFormNewTitle => 'New goal';

  @override
  String get goalFormEditTitle => 'Edit goal';

  @override
  String get goalFormTargetLabel => 'Target';

  @override
  String get goalFormErrorTargetZero => 'The target must be greater than zero';

  @override
  String get goalFormNameLabel => 'Name';

  @override
  String get goalFormNameHint => 'E.g. Trip to Cartagena';

  @override
  String get goalFormNameRequired => 'Name is required';

  @override
  String get goalFormAccountLabel => 'Linked account (recommended)';

  @override
  String get goalFormAccountHint => 'Choose an account';

  @override
  String get goalFormAccountPickerTitle => 'Choose an account';

  @override
  String get goalFormTargetDateLabel => 'Target date (optional)';

  @override
  String get goalFormTargetDateHint => 'Choose a date after today';

  @override
  String get goalFormErrorTargetDatePast => 'The date must be after today';

  @override
  String get goalFormInitialSavedLabel =>
      'Already have something saved? (optional)';

  @override
  String get goalFormCreateCta => 'Create goal';

  @override
  String get goalFormSaveCta => 'Save changes';

  @override
  String get goalCurrencySheetTitle => 'Choose the currency';

  @override
  String get goalIconSheetTitle => 'Choose an icon';

  @override
  String get goalIconSheetHint =>
      'The icon shows on a neutral background — goals don\'t carry a color.';

  @override
  String get goalFormIconAndNameLabel => 'Icon and name';

  @override
  String goalFormCurrencyHintLocked(String account, String currency) {
    return 'The currency is set by the linked account ($account, $currency). Change the account if you need another currency.';
  }

  @override
  String get goalFormCurrencyHintUnlocked =>
      'Choose your goal\'s currency. Linking an account will lock it to that account\'s own.';

  @override
  String get goalFormInitialSavedHint =>
      'We save it as the first entry in the history, so your goal starts complete.';

  @override
  String goalAccountFilterLabel(String accountName) {
    return 'Goals in $accountName';
  }

  @override
  String get goalAccountFilterClearTooltip => 'Clear filter';

  @override
  String get goalCoherenceLink => 'See this account\'s goals';

  @override
  String goalDetailSavedOfTargetNoAccount(String saved, String target) {
    return '$saved of $target · no linked account';
  }

  @override
  String get goalDetailAccountUnavailableMessage =>
      'The account you had linked is no longer available. Your history is still complete and this goal switches to manual tracking.';

  @override
  String get goalDetailAccountUnavailableLink => 'Link another account';

  @override
  String get goalMovementDetailTitle => 'Movement detail';

  @override
  String get goalMovementDetailHint =>
      'You can correct or delete it. If the movement has a transfer behind it, it updates along with it.';

  @override
  String get goalMovementDetailDateLabel => 'Date';

  @override
  String get goalMovementDetailOriginAccountLabel => 'Origin account';

  @override
  String get goalMovementDetailTransferLabel => 'Transfer';

  @override
  String goalMovementDetailTransferValue(String origin, String destination) {
    return '$origin → $destination';
  }

  @override
  String get goalMovementDetailNoteLabel => 'Note';

  @override
  String get goalMovementEditTitle => 'Edit movement';

  @override
  String get goalMovementEditHint =>
      'Fix the amount, date, or note of this movement. It doesn\'t create or delete movements.';

  @override
  String get goalMovementAmountLabel => 'Amount';

  @override
  String get goalMovementKindContributionLower => 'contribution';

  @override
  String get goalMovementKindWithdrawalLower => 'withdrawal';

  @override
  String goalDeleteMovementTitle(String kind, String amount) {
    return 'Delete this $kind of $amount?';
  }

  @override
  String goalDeleteMovementMessageTransfer(String origin, String destination) {
    return 'The goal\'s progress is recalculated without it. Since this movement has a transfer behind it, that transfer is also deleted and $origin\'s and $destination\'s balances go back to what they were.';
  }

  @override
  String goalDeleteMovementMessageManual(String kind) {
    return 'The goal\'s progress is recalculated without it. This $kind was a manual entry, so none of your accounts change balance.';
  }

  @override
  String goalDeleteMovementMessageCompletedTransfer(
      String kind, String goalName, String origin, String destination) {
    return 'This $kind is part of what completed $goalName: deleting it puts the goal back in progress until you complete it again. The transfer behind it is also deleted and $origin\'s and $destination\'s balances go back to what they were.';
  }

  @override
  String goalDeleteMovementMessageCompletedManual(
      String kind, String goalName) {
    return 'This $kind is part of what completed $goalName: deleting it puts the goal back in progress until you complete it again. It was a manual entry, so none of your accounts change balance.';
  }

  @override
  String get syncStatusTitle => 'Sync status';

  @override
  String syncHeroAttentionTitle(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString changes are only on this phone',
      one: '1 change is only on this phone',
    );
    return '$_temp0';
  }

  @override
  String syncHeroAttentionKicker(String since) {
    return 'Not uploaded to the cloud since $since';
  }

  @override
  String get syncHeroAttentionKickerNever => 'Not uploaded to the cloud yet';

  @override
  String syncHeroAttentionBody(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'We have them complete here. Until they upload, the cloud has no copy of them: if you change phones or reinstall the app, those $countString changes would not come back.',
      one:
          'We have it complete here. Until it uploads, the cloud has no copy of it: if you change phones or reinstall the app, that change would not come back.',
    );
    return '$_temp0';
  }

  @override
  String get syncHeroStaleTitle => 'No contact with the cloud';

  @override
  String get syncHeroStaleBody =>
      'Nothing is waiting: what you already recorded is safe in the cloud. But until there is contact again, anything you record from now on stays only on this phone.';

  @override
  String get syncHeroSyncedTitle => 'Everything is synced';

  @override
  String get syncHeroSyncedKicker => 'Nothing waiting to upload';

  @override
  String get syncHeroSyncedBody =>
      'Your data is complete on this phone and there is also a copy in the cloud. If you change phones, you get it back by signing in.';

  @override
  String get syncHeroNeverTitle => 'Not synced yet';

  @override
  String get syncHeroNeverKicker => 'You just signed in';

  @override
  String get syncHeroNeverBody =>
      'Your data is complete on this phone. As soon as there is a connection it uploads on its own; you don\'t have to do anything.';

  @override
  String get syncHeroOfflineTitle => 'No connection';

  @override
  String get syncHeroOfflineKicker =>
      'It resumes on its own when the signal is back';

  @override
  String get syncHeroOfflineBody =>
      'Your data is saved on this phone and nothing is lost meanwhile. Whatever is left to upload syncs on its own as soon as the connection returns.';

  @override
  String get syncHeroOfflineCaption =>
      'It will retry on its own as soon as there is a connection.';

  @override
  String get syncHeroSignedOutTitle => 'No session started';

  @override
  String get syncHeroSignedOutKicker => 'Your data lives only on this phone';

  @override
  String get syncHeroSignedOutBody =>
      'Everything is complete here and the app works the same without an account. The only thing missing is the copy in the cloud: without it, a phone change or a reinstall would have nowhere to recover your data from.';

  @override
  String get syncSignInCta => 'Sign in';

  @override
  String get syncRetryNowCta => 'Retry now';

  @override
  String get syncSyncNowCta => 'Sync now';

  @override
  String get syncSyncingCta => 'Syncing…';

  @override
  String syncLastSyncLabel(String relative) {
    return 'Last sync: $relative';
  }

  @override
  String syncLastSuccessfulSyncLabel(String relative) {
    return 'Last successful sync: $relative';
  }

  @override
  String get syncNeverSyncedLabel => 'Not synced yet';

  @override
  String get syncNoActiveSyncLabel => 'No active sync';

  @override
  String syncTimeAgo(String duration) {
    return '$duration ago';
  }

  @override
  String get syncDurationMoment => 'a moment';

  @override
  String syncDurationMinutes(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString minutes',
      one: '1 minute',
    );
    return '$_temp0';
  }

  @override
  String syncDurationHours(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString hours',
      one: '1 hour',
    );
    return '$_temp0';
  }

  @override
  String syncDurationDays(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get syncSectionPending => 'What is waiting';

  @override
  String syncSectionPendingLink(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    return 'See all $countString';
  }

  @override
  String get syncSectionDiagnostics => 'Diagnostics';

  @override
  String get syncSectionBackupAndDiagnostics => 'Copy and diagnostics';

  @override
  String get syncSectionMeanwhile => 'Meanwhile';

  @override
  String get syncSaveCopyTitle => 'Save a copy';

  @override
  String get syncSaveCopyDescription =>
      'A file with everything of yours, ready to load back.';

  @override
  String syncSaveCopyDescriptionAttention(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Those $countString changes live only here. A copy puts them out of harm\'s way.',
      one: 'That change lives only here. A copy puts it out of harm\'s way.',
    );
    return '$_temp0';
  }

  @override
  String get syncSaveCopyDescriptionStale =>
      'Anything you record from now on stays here until contact returns. A copy keeps it safe.';

  @override
  String get syncSaveCopyDescriptionSignedOut =>
      'Without an account, a copy file is the only way not to depend on this phone.';

  @override
  String get syncSaveCopyChip => 'Restorable in the app';

  @override
  String get syncTechnicalLogTitle => 'Technical log';

  @override
  String get syncTechnicalLogSubtitle => 'To send to support if needed';

  @override
  String get syncExportExcelTitle => 'Export to Excel';

  @override
  String get syncExportExcelSubtitle => 'To view them in a spreadsheet';

  @override
  String get syncPendingListTitle => 'Changes not uploaded';

  @override
  String syncPendingListSummary(num count, String since) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString changes waiting · the oldest, since $since',
      one: '1 change waiting · since $since',
    );
    return '$_temp0';
  }

  @override
  String syncPendingRowTitle(String kind, String label) {
    return '$kind · $label';
  }

  @override
  String syncPendingRowMeta(num attempts, String date) {
    final intl.NumberFormat attemptsNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String attemptsString = attemptsNumberFormat.format(attempts);

    String _temp0 = intl.Intl.pluralLogic(
      attempts,
      locale: localeName,
      other: 'Waiting since $date · $attemptsString attempts',
      one: 'Waiting since $date · 1 attempt',
    );
    return '$_temp0';
  }

  @override
  String get syncEntityTransaction => 'Movement';

  @override
  String get syncEntityAccount => 'Account';

  @override
  String get syncEntityBudget => 'Budget';

  @override
  String get syncEntityGoal => 'Goal';

  @override
  String get syncEntityGoalContribution => 'Goal contribution';

  @override
  String get syncEntityDebt => 'Debt';

  @override
  String get syncEntityDebtEntry => 'Debt payment';

  @override
  String get syncEntityScheduledPayment => 'Scheduled payment';

  @override
  String get syncEntityCategory => 'Category';

  @override
  String get syncEntityTag => 'Tag';

  @override
  String get syncEntitySettings => 'Settings';

  @override
  String get syncEntityOther => 'Change';

  @override
  String syncDetailWaiting(String duration) {
    return 'Waiting for $duration';
  }

  @override
  String syncDetailAttempts(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString upload attempts',
      one: '1 upload attempt',
    );
    return '$_temp0';
  }

  @override
  String get syncDetailRisk =>
      'The cloud does not have a copy of this change yet: if you reinstall the app or change phones, it would not come back.';

  @override
  String get syncDetailRetry => 'Retry';

  @override
  String get syncDetailDiscard => 'Discard';

  @override
  String get syncDiscardConfirmTitle => 'Discard this change?';

  @override
  String get syncDiscardConfirmMessage =>
      'This can\'t be undone. It only removes the local copy of this change — the rest of your information on this phone is untouched.';

  @override
  String get syncPendingEmptyMessage => 'Nothing waiting to upload';

  @override
  String get syncPendingEmptyDescription =>
      'Everything you recorded already reached the cloud.';

  @override
  String syncDiscardAllLinkLabel(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Discard all ($countString)',
      one: 'Discard all (1)',
    );
    return '$_temp0';
  }

  @override
  String syncDiscardAllConfirmTitle(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Discard the $countString pending changes?',
      one: 'Discard the pending change?',
    );
    return '$_temp0';
  }

  @override
  String syncDiscardAllConfirmMessage(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$countString pending changes are about to be discarded. This can\'t be undone. It only removes the local copy of those specific operations — the rest of your information on this phone is untouched.',
      one:
          '1 pending change is about to be discarded. This can\'t be undone. It only removes the local copy of that specific operation — the rest of your information on this phone is untouched.',
    );
    return '$_temp0';
  }

  @override
  String get syncDiscardAllConfirmButton => 'Discard all';

  @override
  String syncLogSheetSubtitle(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Last $countString lines · useful for support',
      one: 'Last line · useful for support',
      zero: 'No lines yet · nothing to report',
    );
    return '$_temp0';
  }

  @override
  String get syncLogPrivacyNote =>
      'The log does not include amounts or the names of your movements: only dates, codes and retries.';

  @override
  String get syncLogEmpty => 'Nothing logged yet.';

  @override
  String get syncLogCopy => 'Copy';

  @override
  String get syncLogShare => 'Share';

  @override
  String get syncLogShareSubject => 'Billetudo sync log';

  @override
  String get syncLogCopied => 'Log copied';

  @override
  String syncRetrySuccess(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'All up to date · $countString changes uploaded',
      one: 'All up to date · 1 change uploaded',
    );
    return '$_temp0';
  }

  @override
  String get syncRetryPartial =>
      'We couldn\'t upload everything. It is still saved on this phone.';

  @override
  String get syncRetryPartialAction => 'See detail';

  @override
  String get homeSyncAttention => 'Changes not uploaded';

  @override
  String homeSyncSheetStalledTitle(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString changes are only on this phone',
      one: '1 change is only on this phone',
    );
    return '$_temp0';
  }

  @override
  String get homeSyncSheetStalledMessage =>
      'We couldn\'t save them to the cloud. They are complete here, but the cloud does not have a copy of them yet.';

  @override
  String get homeSyncSheetStaleTitle => 'No contact with the cloud';

  @override
  String homeSyncSheetStaleMessage(String duration) {
    return 'Nothing is waiting: what you already recorded is safe in the cloud. But we\'ve had no contact for $duration, so anything you record from now on stays only on this phone.';
  }

  @override
  String get homeSyncSheetTooLongTitle => 'Syncing is taking a while';

  @override
  String homeSyncSheetTooLongMessage(String duration) {
    return 'We have been trying to upload your changes for $duration. Nothing is missing on this phone; what has not happened yet is the copy in the cloud.';
  }

  @override
  String get homeSyncSheetDetails => 'See details';

  @override
  String get settingsSyncStatus => 'Sync status';

  @override
  String get importExportHubTitle => 'Import and export';

  @override
  String get importExportHubErrorTitle => 'We couldn\'t load this screen';

  @override
  String get importExportHeroTitle => 'Save a copy of your data';

  @override
  String get importExportHeroKicker => 'A .billetudo.json file';

  @override
  String get importExportCloudNote =>
      'It\'s different from the cloud backup: this copy stays on your device and needs no account.';

  @override
  String get importExportHeroBody =>
      'Transactions, accounts, budgets, goals, debts and scheduled payments in one file of your own. If you switch phones, the app loads it back exactly as it was.';

  @override
  String importExportCopyStatusLastSaved(String date) {
    return 'Last copy: $date';
  }

  @override
  String get importExportCopyStatusNeverSaved =>
      'You haven\'t saved a copy yet';

  @override
  String get importExportSaveCopyCta => 'Save a copy';

  @override
  String get importExportPrivacyNote =>
      'The copy is saved unencrypted and without the account number. You choose where to keep it.';

  @override
  String get importExportSectionOtherActions => 'Export and import';

  @override
  String get importExportExportCsvTitle => 'Export to CSV';

  @override
  String get importExportExportPageTitle => 'Export your data';

  @override
  String get importExportExportCsvSubtitle =>
      'For Excel or Sheets · does not restore the app';

  @override
  String get importExportImportCsvTitle => 'Import from a CSV';

  @override
  String get importExportImportCsvSubtitle =>
      'Your bank, Wallet, Mint or any file';

  @override
  String get importExportRestoreTitle => 'Restore from a copy';

  @override
  String get importExportRestoreSubtitle => 'Load a .billetudo.json file back';

  @override
  String get importExportSectionRecentImports => 'Recent imports';

  @override
  String get importExportSeeAll => 'See all';

  @override
  String importExportBatchMeta(int count, String relative) {
    return '$count transactions · $relative';
  }

  @override
  String get importExportBatchRevertedBadge => 'Reverted';

  @override
  String importExportRelativeDays(int n) {
    return '$n days ago';
  }

  @override
  String importExportRelativeHours(int n) {
    return '$n hours ago';
  }

  @override
  String get importExportRelativeJustNow => 'just now';

  @override
  String get importExportEmptyHeroTitle => 'Bring your history';

  @override
  String get importExportEmptyHeroBody =>
      'Import a CSV from Wallet, Mint or your bank and you decide what each column means. If you\'re coming from another phone, restore your copy and everything comes back exactly as it was.';

  @override
  String get importExportEmptyImportCta => 'Import a CSV';

  @override
  String get importExportSectionOtherOptions => 'Other options';

  @override
  String get importExportEmptyExportRowTitle => 'Export and save copies';

  @override
  String get importExportEmptyExportRowSubtitle =>
      'These turn on with your first transaction. From there you\'ll be able to get a CSV or save a full copy. It\'s different from the cloud backup: the copy stays on your device.';

  @override
  String get importExportExportEmptyTitle =>
      'You don\'t have transactions to export yet';

  @override
  String get importExportExportEmptyBody =>
      'As soon as you record your first transaction, you\'ll be able to export it.';

  @override
  String get importExportScopeTransactions => 'Transactions';

  @override
  String get importExportScopeTransactionsHint =>
      'Includes your transactions in the file';

  @override
  String get importExportScopeAccounts => 'Accounts';

  @override
  String get importExportScopeAccountsHint => 'Includes your account structure';

  @override
  String get importExportScopeCategories => 'Categories';

  @override
  String get importExportScopeCategoriesHint =>
      'Includes your category structure';

  @override
  String get importExportAllHistory => 'Entire history';

  @override
  String get importExportAllHistoryHint =>
      'Ignores the date filter and exports everything';

  @override
  String get importExportPickDateRange => 'Choose date range';

  @override
  String get importExportZipNotice =>
      'Choosing more than one delivers a single .zip file.';

  @override
  String get importExportExportCta => 'Export';

  @override
  String get importExportFiltersTitle => 'Transaction filters';

  @override
  String get importExportFiltersSubtitle =>
      'Only apply if you export Transactions.';

  @override
  String get importExportFilterSearchPlaceholder => 'Search by text';

  @override
  String get importExportFilterAllAccounts => 'All accounts';

  @override
  String get importExportProgressExportingTitle => 'Exporting your data…';

  @override
  String get importExportProgressImportingTitle =>
      'Importing your transactions…';

  @override
  String get importExportProgressRestoringTitle => 'Restoring your copy…';

  @override
  String get importExportProgressSavingCopyTitle => 'Saving your copy…';

  @override
  String get importExportSaveCopyDoneTitle => 'Your copy is ready';

  @override
  String get importExportSaveCopyDoneBody =>
      'Save it to your device or share it however you like.';

  @override
  String get importExportSaveCopyActionSave => 'Save';

  @override
  String get importExportSaveCopyActionShare => 'Share';

  @override
  String importExportProgressCaption(int processed, int total) {
    return '$processed of $total rows';
  }

  @override
  String get importExportProgressHint =>
      'Don\'t close the app while this finishes. You can cancel without losing what you already had.';

  @override
  String get importExportIoErrorWriteTitle => 'We couldn\'t save the file';

  @override
  String get importExportIoErrorWriteBody =>
      'It might be a lack of space or write permission on your device. We removed the partial file so nothing is left half-done — your data in the app is safe.';

  @override
  String get importExportIoErrorUnreadableTitle =>
      'We couldn\'t read this file';

  @override
  String get importExportIoErrorUnreadableBody =>
      'It doesn\'t look like a valid CSV, or it\'s empty. Try exporting it again from your bank or the other app. Your data in Billetudo is untouched.';

  @override
  String get importExportChooseAnotherFile => 'Choose another file';

  @override
  String get importExportSelectFileTitle => 'Select your CSV file';

  @override
  String get importExportSelectFileBody =>
      'Accepts any CSV: you decide what each column means in the next step.';

  @override
  String get importExportSelectFileCta => 'Choose file';

  @override
  String get importExportStepMapping => 'Column mapping';

  @override
  String get importExportStepDestinations => 'Resolve destinations';

  @override
  String get importExportStepPreview => 'Preview';

  @override
  String get importExportStepSummary => 'Summary';

  @override
  String importExportTemplateMatched(String name) {
    return 'We recognized \"$name\"\'s format — confirm to continue';
  }

  @override
  String get importExportFieldNotUsed => 'Don\'t use';

  @override
  String get importExportFieldRequired => 'Required';

  @override
  String get importExportFieldOptional => 'Optional';

  @override
  String importExportFieldPreview(String value) {
    return 'Preview: $value';
  }

  @override
  String get importExportFormatDetectedTitle => 'Detected format';

  @override
  String get importExportFormatDateLabel => 'Date format';

  @override
  String get importExportFormatDecimalLabel => 'Decimal convention';

  @override
  String get importExportFormatSignLabel =>
      'Expense or income is expressed with';

  @override
  String get importExportDateOrderYmd => 'YYYY/MM/DD';

  @override
  String get importExportDateOrderDmy => 'DD/MM/YYYY';

  @override
  String get importExportDateOrderMdy => 'MM/DD/YYYY';

  @override
  String get importExportDecimalDot => '1,234.56 (decimal point)';

  @override
  String get importExportDecimalComma => '1.234,56 → 1234.56 (decimal comma)';

  @override
  String get importExportSignByTypeColumn => 'Type column (income or expense)';

  @override
  String get importExportSignByAmountSign => 'Amount sign (negative = expense)';

  @override
  String get importExportLivePreviewLabel =>
      'Here\'s how your first real row reads';

  @override
  String get importExportFieldsSectionTitle => 'Fields';

  @override
  String get importExportFieldPickerTitle => 'What field is this column?';

  @override
  String get importExportFieldId => 'Id';

  @override
  String get importExportFieldDate => 'Date';

  @override
  String get importExportFieldAmount => 'Amount';

  @override
  String get importExportFieldType => 'Type';

  @override
  String get importExportFieldCurrency => 'Currency';

  @override
  String get importExportFieldAccount => 'Account';

  @override
  String get importExportFieldTransferAccount => 'Transfer account';

  @override
  String get importExportFieldCategory => 'Category';

  @override
  String get importExportFieldSubcategory => 'Subcategory';

  @override
  String get importExportFieldNote => 'Note';

  @override
  String get importExportFieldTags => 'Tags';

  @override
  String get importExportDestinationsNoneTitle =>
      'Everything matches what you already have';

  @override
  String get importExportDestinationsAllInvalidTitle =>
      'Nothing to resolve yet';

  @override
  String importExportDestinationsAllInvalidBody(int count) {
    return 'None of the $count rows could be read with the current mapping — go back and check the previous step before continuing.';
  }

  @override
  String get importExportDestinationsReviewMappingCta => 'Review mapping';

  @override
  String get importExportMappingModeAutomatic => 'Automatic';

  @override
  String get importExportMappingModeManual => 'Manual';

  @override
  String get importExportMappingModeAutoSummaryTitle =>
      'Here\'s how we\'ll read your file';

  @override
  String get importExportMappingModeAutoConfirmCta => 'Confirm mapping';

  @override
  String get importExportMappingModeAutoIncompleteHint =>
      'We still can\'t tell date, amount or account apart — switch to Manual to map them.';

  @override
  String get importExportDateFormatOptionIso => 'YYYY-MM-DD';

  @override
  String get importExportDateFormatOptionDmySlash => 'DD/MM/YYYY';

  @override
  String get importExportDateFormatOptionDmyDash => 'DD-MM-YYYY';

  @override
  String get importExportDateFormatOptionDmyDot => 'DD.MM.YYYY';

  @override
  String get importExportDateFormatOptionMdySlash => 'MM/DD/YYYY';

  @override
  String get importExportDateFormatOptionMdyDash => 'MM-DD-YYYY';

  @override
  String get importExportDateFormatOptionMdyDot => 'MM.DD.YYYY';

  @override
  String importExportDateFormatPreviewUnreadable(String value) {
    return '\"$value\" couldn\'t be read with this format';
  }

  @override
  String get importExportTypeValuesResultIncome =>
      'This row would read as income';

  @override
  String get importExportTypeValuesResultExpense =>
      'This row would read as an expense';

  @override
  String get importExportTypeValuesResultTransfer =>
      'This row would read as a transfer';

  @override
  String get importExportTypeValuesResultNoMatch =>
      'We couldn\'t classify your first row with these values';

  @override
  String get importExportTypeValuesIncomeLabel => 'Value that means \"income\"';

  @override
  String get importExportTypeValuesExpenseLabel =>
      'Value that means \"expense\"';

  @override
  String get importExportTypeValuesTransferLabel =>
      'Value that means \"transfer\"';

  @override
  String get importExportDestinationNotFound =>
      'Doesn\'t exist in your app yet';

  @override
  String get importExportDestinationCreateNew => 'Create new';

  @override
  String get importExportDestinationMapExisting => 'Map to existing';

  @override
  String get importExportDestinationsPickerEmpty => 'You don\'t have any yet';

  @override
  String get importExportDestinationsSectionAccounts => 'Accounts';

  @override
  String get importExportDestinationsSectionCategories => 'Categories';

  @override
  String get importExportDestinationsSectionTags => 'Tags';

  @override
  String get importExportDestinationsNewAccountsNote =>
      'Accounts you create here start at \$0 with type Other — their real balance is rebuilt from the transactions you import.';

  @override
  String get importExportStatRead => 'read';

  @override
  String get importExportStatWillImport => 'to import';

  @override
  String get importExportStatDuplicates => 'duplicates';

  @override
  String get importExportStatErrors => 'invalid';

  @override
  String get importExportOmitAllDuplicates => 'Skip all';

  @override
  String get importExportIncludeAllDuplicates => 'Import all';

  @override
  String get importExportDuplicateExact => 'Already imported';

  @override
  String get importExportDuplicateProbable =>
      'Possible duplicate: same amount and date';

  @override
  String importExportInvalidRowsCount(int n) {
    return 'See $n rows with an error';
  }

  @override
  String importExportRowNumber(int n) {
    return 'Row $n';
  }

  @override
  String get importExportIssueMissingAccount => 'Missing account';

  @override
  String get importExportIssueMissingDate => 'Missing date';

  @override
  String get importExportIssueInvalidDate => 'Unrecognized date';

  @override
  String get importExportIssueMissingAmount => 'Missing amount';

  @override
  String get importExportIssueInvalidAmount => 'Unrecognized amount';

  @override
  String get importExportIssueInvalidType => 'Unrecognized type';

  @override
  String get importExportConfirmImportCta => 'Confirm import';

  @override
  String importExportImportRowsCta(int count) {
    return 'Import $count transactions';
  }

  @override
  String importExportDuplicatesSectionTitle(int count) {
    return 'Possible duplicates ($count)';
  }

  @override
  String get importExportSaveTemplateToggleLabel =>
      'Save this mapping template';

  @override
  String get importExportSaveTemplateToggleHint =>
      'You\'ll reuse it with a tap next time you import from this same source.';

  @override
  String get importExportSaveTemplateNameLabel => 'Template name';

  @override
  String get importExportSaveTemplateNameHint => 'E.g. Bank CSV';

  @override
  String get importExportSummaryTitle => 'Import complete';

  @override
  String importExportSummarySubtitle(String fileName) {
    return '$fileName was processed and is already available in your transactions.';
  }

  @override
  String get importExportSummaryImported => 'Imported';

  @override
  String get importExportSummarySkippedDuplicate => 'Skipped as duplicates';

  @override
  String get importExportSummarySkippedError => 'Skipped due to errors';

  @override
  String get importExportSummaryAccountsCreated => 'Accounts created';

  @override
  String get importExportSummaryCategoriesCreated => 'Categories created';

  @override
  String get importExportSummaryTagsCreated => 'Tags created';

  @override
  String get importExportSummarySeeSkipped => 'See skipped';

  @override
  String importExportSummarySeeSkippedWithCount(int count) {
    return 'See $count skipped and why';
  }

  @override
  String get importExportSkippedSheetTitle => 'What didn\'t get imported';

  @override
  String importExportSkippedDuplicateReason(int count) {
    return '$count for a possible duplicate: same id, or same amount and date, as a transaction you already had.';
  }

  @override
  String importExportSkippedErrorReason(int count) {
    return '$count for data we couldn\'t read: an incomplete or invalid date, amount or account in the file.';
  }

  @override
  String get importExportBatchesTitle => 'Imports';

  @override
  String get importExportBatchesErrorTitle => 'We couldn\'t load your imports';

  @override
  String get importExportBatchesEmptyTitle =>
      'You haven\'t imported anything yet';

  @override
  String get importExportBatchesEmptyBody =>
      'When you import a file, it will show up here.';

  @override
  String get importExportUndoConfirmTitle => 'Undo this import?';

  @override
  String importExportUndoConfirmBody(String file, int count) {
    return 'The $count rows \"$file\" brought in will be removed. Anything you kept using outside this import stays.';
  }

  @override
  String get importExportUndoConfirmCta => 'Undo import';

  @override
  String get importExportUndoConfirmKeepNote =>
      'Accounts and categories this import created are kept when you undo it — only the transactions it brought in are removed.';

  @override
  String get importExportRestorePickFileBody =>
      'Choose a .billetudo.json file to see what it holds before restoring anything.';

  @override
  String get importExportRestorePickFileCta => 'Choose file';

  @override
  String importExportRestoreSummaryTitle(String date) {
    return 'Copy from $date';
  }

  @override
  String get importExportRestoreSheetTitle => 'Restore copy';

  @override
  String importExportRestoreSheetSubtitle(
      String date, int version, String appVersion) {
    return 'Copy from $date · version $version · made with Billetudo $appVersion';
  }

  @override
  String importExportRestoreRowCounts(int n) {
    return 'Brings $n rows in total';
  }

  @override
  String get importExportRestoreStatAccounts => 'accounts';

  @override
  String get importExportRestoreStatCategories => 'categories';

  @override
  String get importExportRestoreStatTransactions => 'transactions';

  @override
  String get importExportRestoreStatBudgets => 'budgets';

  @override
  String get importExportRestoreStatGoals => 'goals';

  @override
  String get importExportRestoreStatDebts => 'debts';

  @override
  String get importExportRestoreChoiceLabel =>
      'What do we do with your current data?';

  @override
  String get importExportRestoreChoiceHint =>
      'Merge combines by id: new rows are created, existing ones are updated. Replace everything erases your current data (and the cloud\'s, if you\'re signed in) and leaves only the copy\'s content.';

  @override
  String get importExportReplaceAllConfirmTitle => 'This can\'t be undone';

  @override
  String importExportReplaceAllConfirmBody(String date) {
    return 'You\'re about to replace ALL your current data with the copy from $date. If you\'re signed in, this also erases your data in the cloud.';
  }

  @override
  String get importExportRestoreModeMerge => 'Merge';

  @override
  String get importExportRestoreModeMergeHint =>
      'Combines with what you already have. Won\'t duplicate if you restore it again.';

  @override
  String get importExportRestoreModeReplace => 'Replace everything';

  @override
  String get importExportRestoreCta => 'Restore';

  @override
  String get importExportRestoreModeReplaceHint =>
      'Erases your local data and leaves exactly what the copy holds. Irreversible.';

  @override
  String get importExportReplaceAllAck =>
      'I understand this erases my current data, including the cloud if I\'m signed in, and cannot be undone.';

  @override
  String get importExportRestoreConfirmMergeCta => 'Restore and merge';

  @override
  String get importExportRestoreConfirmReplaceCta => 'Replace everything';

  @override
  String get importExportRestoreErrorTitle => 'We couldn\'t validate this file';

  @override
  String get importExportRestoreErrorBody =>
      'It might not be a Billetudo copy, or it may be from a newer version. Your data in the app is untouched.';

  @override
  String get importExportRestoreExecutionErrorTitle =>
      'We couldn\'t complete the restore';

  @override
  String get importExportRestoreExecutionErrorBody =>
      'The file was valid, but something failed partway through. The restore is cancelled entirely when that happens — your current data was not changed. Try again.';

  @override
  String get importExportRestoreDoneTitle => 'Restore complete';

  @override
  String get importExportRestoreCreated => 'Created';

  @override
  String get importExportRestoreUpdated => 'Updated';

  @override
  String get importExportRestoreSkipped => 'Skipped';

  @override
  String get reportsTabSummary => 'Summary';

  @override
  String get reportsTabCashflow => 'Cash flow';

  @override
  String get reportsTabNetWorth => 'Net worth';

  @override
  String get reportsTabCategories => 'Categories';

  @override
  String reportsPeriodLastMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Last $count months',
      one: 'Last month',
    );
    return '$_temp0';
  }

  @override
  String reportsPeriodDaysWithData(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days with data',
      one: '$count day with data',
    );
    return '$_temp0';
  }

  @override
  String reportsPeriodSinceDate(String date) {
    return 'Since $date';
  }

  @override
  String get reportsPeriodSheetTitle => 'Filter period';

  @override
  String get reportsPeriodGranularityMonth => 'Month';

  @override
  String get reportsPeriodGranularityYear => 'Year';

  @override
  String get reportsPeriodClear => 'Clear';

  @override
  String get reportsCashflowCardTitle => 'Cash flow';

  @override
  String get reportsCashflowCardSubtitle =>
      'Income vs. expenses, month by month';

  @override
  String get reportsCashflowIncomeLabel => 'Income';

  @override
  String get reportsCashflowExpenseLabel => 'Expenses';

  @override
  String get reportsCashflowDebtLegendLabel => 'Debt movements';

  @override
  String reportsCashflowPositiveLabel(String periodPhrase) {
    return 'You saved in $periodPhrase';
  }

  @override
  String reportsCashflowNegativeLabel(String periodPhrase) {
    return 'Balance for $periodPhrase';
  }

  @override
  String reportsCashflowShortHistoryLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Balance of your first $count days',
      one: 'Balance of your first day',
    );
    return '$_temp0';
  }

  @override
  String reportsCashflowPeriodPhraseLastMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'the last $count months',
      one: 'the last month',
    );
    return '$_temp0';
  }

  @override
  String get reportsCashflowPeriodPhraseGeneric => 'the selected period';

  @override
  String reportsCashflowNegativeExplainer(String amount, String periodPhrase) {
    return '$amount more went out than came in during $periodPhrase. Below you can see which months weighed the most.';
  }

  @override
  String get reportsCashflowViewCategoriesLink => 'See where it went';

  @override
  String reportsCashflowCurrentMonthNote(String month, int day) {
    return '$month is still in progress: it goes up to the $day.';
  }

  @override
  String get reportsCashflowDebtToggleLabel => 'Separate debt movements';

  @override
  String get reportsCashflowDebtToggleHint =>
      'Shown as a separate series, never hidden.';

  @override
  String get reportsCashflowShortHistoryNote =>
      'We adjusted the view to the days you already logged. Once you complete your first month, you\'ll see the month-by-month comparison.';

  @override
  String get reportsNetWorthCardTitle => 'Net worth';

  @override
  String get reportsNetWorthCaption =>
      'Liquid is what you can use today. Total subtracts what you owe and adds what you\'re owed.';

  @override
  String get reportsNetWorthLegendLiquid => 'Liquid net worth';

  @override
  String get reportsNetWorthLegendTotal => 'Total net worth';

  @override
  String get reportsNetWorthFigureLiquidLabel => 'Liquid';

  @override
  String get reportsNetWorthFigureTotalLabel => 'Total';

  @override
  String reportsNetWorthHeroSemantics(String liquidLabel, String liquidAmount,
      String totalLabel, String totalAmount) {
    return '$liquidLabel: $liquidAmount. $totalLabel: $totalAmount.';
  }

  @override
  String get reportsNetWorthInterestNote =>
      'A debt\'s interest lowers your net worth, but it doesn\'t show in Cash flow: it\'s not money that left an account.';

  @override
  String get reportsNetWorthArchivedToggleLabel => 'Include archived accounts';

  @override
  String get reportsNetWorthArchivedToggleHint =>
      'Today they\'re left out of both figures.';

  @override
  String reportsNetWorthSubtitle(String from, String to, String currency) {
    return 'From the close of $from to $to · $currency';
  }

  @override
  String get reportsCategoriesCardTitle => 'Spending breakdown';

  @override
  String reportsCategoriesSubtitle(
      int count, String range, String isSubcategory) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subcategories · $range',
      one: '$count subcategory · $range',
    );
    String _temp1 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count categories · $range',
      one: '$count category · $range',
    );
    String _temp2 = intl.Intl.selectLogic(
      isSubcategory,
      {
        'true': '$_temp0',
        'other': '$_temp1',
      },
    );
    return '$_temp2';
  }

  @override
  String reportsCategoriesTopLabel(String name, int pct) {
    return 'Top spend: $name · $pct%';
  }

  @override
  String get reportsCategoriesUncategorized => 'No category';

  @override
  String reportsCategoriesRowSemantics(String name, int pct, String amount) {
    return '$name, $pct%, $amount';
  }

  @override
  String reportsPercentValue(int pct) {
    return '$pct%';
  }

  @override
  String get reportsCategoriesViewSubcategories => 'Drill down';

  @override
  String get reportsCategoriesBack => 'Back';

  @override
  String reportsCategoriesMovementsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count movements',
      one: '$count movement',
    );
    return '$_temp0';
  }

  @override
  String get reportsDashboardBudgetsTitle => 'Budgets';

  @override
  String reportsDashboardBudgetsSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count active budgets · own cycles',
      one: '$count active budget · own cycles',
    );
    return '$_temp0';
  }

  @override
  String get reportsDashboardGoalsTitle => 'Goals';

  @override
  String reportsDashboardGoalsSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count goals in progress',
      one: '$count goal in progress',
    );
    return '$_temp0';
  }

  @override
  String reportsGoalSummaryAmountOfTarget(String saved, String target) {
    return '$saved of $target';
  }

  @override
  String get reportsDashboardBudgetsEmptySubtitle =>
      'You haven\'t created any yet';

  @override
  String get reportsDashboardBudgetsEmptyMessage =>
      'Once you create a budget, you\'ll see how much is left in the cycle here.';

  @override
  String get reportsDashboardGoalsEmptySubtitle =>
      'You haven\'t created any yet';

  @override
  String get reportsDashboardGoalsEmptyMessage =>
      'Your savings goals will show their progress here, all together.';

  @override
  String get reportsDashboardCrossLinkDebts =>
      'See how your debts are progressing';

  @override
  String reportsDashboardHeroBudgetsAvailable(String amount) {
    return '$amount available';
  }

  @override
  String reportsDashboardHeroGoalsSaved(String amount) {
    return '$amount saved';
  }

  @override
  String get reportsEmptyTitle => 'No movements yet in this period';

  @override
  String get reportsEmptyMessage =>
      'Log an expense or income and you\'ll see how your money moves month by month here.';

  @override
  String get reportsSyncNoticeMessage =>
      'You have unsynced changes. What you see here is complete and saved on your phone.';

  @override
  String get reportsExportTooltip => 'Export as image';

  @override
  String get reportsExportError => 'We couldn\'t export the chart. Try again.';

  @override
  String reportsExportShareText(String title) {
    return '$title chart — billetudo';
  }

  @override
  String get reportsChartSkeletonLoadingLabel => 'Loading chart';

  @override
  String get reportsAccountFilterAll => 'All accounts';

  @override
  String reportsAccountFilterSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count accounts',
      one: '1 account',
    );
    return '$_temp0';
  }

  @override
  String get accountTypeSheetTitle => 'Choose the account type';

  @override
  String get onboardingWelcomeHeadline =>
      'Everything essential. Free. Forever.';

  @override
  String get onboardingWelcomeSubhead =>
      'Your data lives on your phone. Cloud backup is optional.';

  @override
  String get onboardingWelcomeCta => 'Get started';

  @override
  String get onboardingAlreadyHaveAccount => 'I already have an account';

  @override
  String get onboardingAccountHeadline => 'Create your first account';

  @override
  String get onboardingAccountSubhead =>
      'Start with this suggestion or change it to your liking.';

  @override
  String get onboardingAccountDefaultName => 'Savings';

  @override
  String get onboardingAccountCta => 'Create account';

  @override
  String get onboardingAccountSkip => 'Skip for now';

  @override
  String get onboardingBackupHeadline => 'Back up your data, whenever you want';

  @override
  String get onboardingBackupBody =>
      'Today your data lives only on this phone. Backup is free and saves it to the cloud, ready to recover if you switch devices or reinstall — without it, it stays only here.';

  @override
  String get onboardingBackupFootnote =>
      'Turn it on later in Settings → Back up.';

  @override
  String get onboardingBackupCta => 'Turn on backup';

  @override
  String get onboardingBackupSkip => 'Later';

  @override
  String get onboardingClosingHeadline => 'Your wallet is ready';

  @override
  String get onboardingClosingSubheadWithAccount =>
      'Record your first movement and start taking control of your money.';

  @override
  String get onboardingClosingSubheadNoAccount =>
      'You need an account to record movements. Create your first one in a moment.';

  @override
  String get onboardingClosingCtaTransaction => 'Record your first movement';

  @override
  String get onboardingClosingCtaAccount => 'Create your first account';

  @override
  String get onboardingClosingSkip => 'I\'ll do it later';

  @override
  String get tutorialGotIt => 'Got it';

  @override
  String get tutorialsMenuViewHelp => 'View help';

  @override
  String get budgetsMenuViewHelpSubtitle => 'Go over how budgets work';

  @override
  String get goalsMenuViewHelpSubtitle => 'Go over how goals work';

  @override
  String get debtsMenuViewHelpSubtitle => 'Go over how debts work';

  @override
  String get scheduledPaymentsMenuViewHelpSubtitle =>
      'Go over how scheduled payments work';

  @override
  String get goalsMenuTooltip => 'More options';

  @override
  String get goalsMenuOptions => 'Options';

  @override
  String get goalsMenuArchived => 'View archived';

  @override
  String get debtsMenuTooltip => 'More options';

  @override
  String get debtsMenuOptions => 'Options';

  @override
  String get scheduledPaymentsMenuTooltip => 'More options';

  @override
  String get scheduledPaymentsMenuOptions => 'Options';

  @override
  String get settingsShowHelpOnEntry => 'Show help when entering a section';

  @override
  String get settingsShowHelpOnEntrySubtitle =>
      'Explains each section the first time you open it.';

  @override
  String get tutorialBudgetsTitle => 'How budgets work';

  @override
  String get tutorialBudgetsPoint1Heading => 'One budget per period';

  @override
  String get tutorialBudgetsPoint1Body =>
      'You set an amount to spend in a period (weekly, biweekly, monthly, or just once) and see how much is left as it goes.';

  @override
  String get tutorialBudgetsPoint2Heading => 'With whatever scope you choose';

  @override
  String get tutorialBudgetsPoint2Body =>
      'It can cover all your spending, or focus on just one account or category.';

  @override
  String get tutorialBudgetsPoint3Heading => 'Envelope mode, for more control';

  @override
  String get tutorialBudgetsPoint3Body =>
      'Spread your whole income across your categories, so every dollar has a job from the start.';

  @override
  String get tutorialBudgetsCta => 'Create my first budget';

  @override
  String get tutorialGoalsTitle => 'How goals work';

  @override
  String get tutorialGoalsPoint1Heading => 'What a goal is for';

  @override
  String get tutorialGoalsPoint1Body =>
      'Use it to save for something specific, like a trip, an emergency fund, or a gift, and see your progress anytime.';

  @override
  String get tutorialGoalsPoint2Heading =>
      'Progress is built from your contributions';

  @override
  String get tutorialGoalsPoint2Body =>
      'Every time you log a contribution, your progress goes up. It\'s not a number you edit — it\'s the sum of what you\'ve contributed.';

  @override
  String get tutorialGoalsPoint3Heading =>
      'A contribution can move money, or not';

  @override
  String get tutorialGoalsPoint3Body =>
      'You can contribute by moving real money from an account, or just log it without touching your balance (handy if you already set that money aside elsewhere).';

  @override
  String get tutorialGoalsCta => 'Create my first goal';

  @override
  String get tutorialDebtsTitle => 'How debts work';

  @override
  String get tutorialDebtsPoint1Heading => 'What a debt is for';

  @override
  String get tutorialDebtsPoint1Body =>
      'Keep track of money you owe (to a bank, a card, or a person) or that\'s owed to you, without doing the math by hand.';

  @override
  String get tutorialDebtsPoint2Heading => 'You log it, the app does the math';

  @override
  String get tutorialDebtsPoint2Body =>
      'You note what you borrowed, what you\'ve paid off, and any interest that adds up, and the app figures out how much is left to pay on its own.';

  @override
  String get tutorialDebtsPoint3Heading => 'A payment can move money, or not';

  @override
  String get tutorialDebtsPoint3Body =>
      'You can deduct a payment from one of your accounts, or just log it without moving money (handy if someone else paid for you, or it was in cash).';

  @override
  String get tutorialDebtsCta => 'Register my first debt';

  @override
  String get tutorialScheduledPaymentsTitle => 'How scheduled payments work';

  @override
  String get tutorialScheduledPaymentsPoint1Heading => 'What they\'re for';

  @override
  String get tutorialScheduledPaymentsPoint1Body =>
      'They help you not forget payments that repeat, like rent, a subscription, or an installment, and let the app log them for you if you want.';

  @override
  String get tutorialScheduledPaymentsPoint2Heading => 'Automatic or manual';

  @override
  String get tutorialScheduledPaymentsPoint2Body =>
      'An automatic one logs itself on its date. A manual one alerts you and you confirm it before it counts (handy if the amount changes each time).';

  @override
  String get tutorialScheduledPaymentsPoint3Heading => 'The due-dates tray';

  @override
  String get tutorialScheduledPaymentsPoint3Body =>
      'That\'s where you see all your pending payments in one place and confirm them when they\'re due.';

  @override
  String get tutorialScheduledPaymentsCta => 'Schedule my first payment';

  @override
  String get tutorialDebtLinkMovementTitle => 'Link an existing transaction';

  @override
  String get tutorialDebtLinkMovementPoint1Heading =>
      'It doesn\'t create a new transaction';

  @override
  String get tutorialDebtLinkMovementPoint1Body =>
      'It attributes one you already logged, so it isn\'t duplicated.';

  @override
  String get tutorialGoalLinkMovementTitle => 'Link an existing transaction';

  @override
  String get tutorialGoalLinkMovementPoint1Heading =>
      'It doesn\'t create a new transaction';

  @override
  String get tutorialGoalLinkMovementPoint1Body =>
      'It attributes one you already logged, so it isn\'t duplicated.';

  @override
  String get tutorialDebtPaymentToggleTitle => 'Add the payment to an account?';

  @override
  String get tutorialDebtPaymentTogglePoint1Heading => 'If you choose \"Yes\"';

  @override
  String get tutorialDebtPaymentTogglePoint1Body =>
      'The payment also deducts the amount from the account you choose, like a real transaction.';

  @override
  String get tutorialDebtPaymentTogglePoint2Heading => 'If you choose \"No\"';

  @override
  String get tutorialDebtPaymentTogglePoint2Body =>
      'The debt still goes down, but no balance is touched (handy if you paid in cash or someone else paid for you).';

  @override
  String get tutorialGoalContributionToggleTitle =>
      'Move money from an account?';

  @override
  String get tutorialGoalContributionTogglePoint1Heading =>
      'If you choose \"Yes\"';

  @override
  String get tutorialGoalContributionTogglePoint1Body =>
      'The contribution deducts the real amount from an account, like a transfer.';

  @override
  String get tutorialGoalContributionTogglePoint2Heading =>
      'If you choose \"No\"';

  @override
  String get tutorialGoalContributionTogglePoint2Body =>
      'The contribution is only logged on the goal, without touching any balance (handy if you already set that money aside elsewhere).';

  @override
  String get tutorialDebtScheduledInstallmentTitle =>
      'The installment lives in Scheduled payments';

  @override
  String get tutorialDebtScheduledInstallmentPoint1Heading =>
      'Set it up here, confirm it there';

  @override
  String get tutorialDebtScheduledInstallmentPoint1Body =>
      'You set it up from this debt, but it\'s confirmed from the Scheduled payments tray, like any other payment.';

  @override
  String get tutorialDebtScheduledInstallmentPoint2Heading =>
      'One transaction, two effects';

  @override
  String get tutorialDebtScheduledInstallmentPoint2Body =>
      'When you confirm it, a single transaction lowers your account balance and pays down the debt at the same time.';

  @override
  String get tutorialBudgetableTransferTitle =>
      'Count this transfer in your budget?';

  @override
  String get tutorialBudgetableTransferPoint1Heading => 'Why you\'d mark it';

  @override
  String get tutorialBudgetableTransferPoint1Body =>
      'Some transfers really are part of your spending plan, even if they\'re not a real expense (for example, moving money to the account you use to spend during the month).';

  @override
  String get tutorialBudgetableTransferPoint2Heading =>
      'What changes when you mark it';

  @override
  String get tutorialBudgetableTransferPoint2Body =>
      'It\'s subtracted from your budget just like an expense, even though the money is still yours — just in another account.';

  @override
  String get tutorialEnvelopeModeTitle => 'How envelope mode works';

  @override
  String get tutorialEnvelopeModePoint1Heading => 'What it\'s for';

  @override
  String get tutorialEnvelopeModePoint1Body =>
      'Spread your whole income across your categories, so every dollar has a job from the start.';

  @override
  String get tutorialEnvelopeModePoint2Heading => 'What changes on the screen';

  @override
  String get tutorialEnvelopeModePoint2Body =>
      'Instead of one free-form amount, you see how much is left in each category on its own.';

  @override
  String get tutorialBudgetFeaturedChoiceTitle =>
      'Choose which budget to feature';

  @override
  String get tutorialBudgetFeaturedChoicePoint1Heading =>
      'One at a time on Home';

  @override
  String get tutorialBudgetFeaturedChoicePoint1Body =>
      'The featured budget is the one shown on Home\'s hero. Now that you have more than one, you get to pick which.';

  @override
  String get tutorialBudgetFeaturedChoicePoint2Heading => 'Change it anytime';

  @override
  String get tutorialBudgetFeaturedChoicePoint2Body =>
      'Open a budget and use its ⋮ menu to feature it or remove it. It\'s reversible whenever you want.';

  @override
  String get aiChatTitle => 'Billetudo';

  @override
  String get aiChatHistoryTooltip => 'History';

  @override
  String get aiChatNewConversationTooltip => 'New conversation';

  @override
  String get aiChatBetaBadge => 'Beta';

  @override
  String get aiChatDisclaimer =>
      'AI-generated answers. This is not financial advice.';

  @override
  String get aiChatComposerHint => 'Message Billetudo…';

  @override
  String get aiChatEmptyTitle => 'Where should we start?';

  @override
  String get aiChatEmptySubtitle => 'Pick a question or write what you need.';

  @override
  String get aiChatSuggestionMonthProgress => 'How am I doing this month?';

  @override
  String get aiChatSuggestionBuildBudget => 'Help me build a budget';

  @override
  String get aiChatSuggestionGoalsSaved => 'How much have I saved in my goals?';

  @override
  String get aiChatSuggestionBiggestSpend => 'Where did most of my money go?';

  @override
  String get aiChatErrorTitle => 'I couldn\'t reply';

  @override
  String get aiChatErrorBody => 'We couldn\'t send your message. Try again.';

  @override
  String get aiChatMessageFailed => 'Couldn\'t be sent. Try again.';

  @override
  String get aiChatCopyMessage => 'Copy';

  @override
  String get aiSignedOutTitle => 'Assistant';

  @override
  String get aiSignedOutHeadline => 'Sign in to use the assistant';

  @override
  String get aiSignedOutBody =>
      'The assistant needs your session to connect and reply. Sign in to start chatting.';

  @override
  String get aiConsentTitle => 'Before you start';

  @override
  String get aiConsentHeadline => 'Billetudo uses a Google model to answer you';

  @override
  String get aiConsentBody =>
      'Your message and a summary of your finances (no notes or bank-identifying data) are sent to Google to generate the reply. Your account is never shared, and nothing is executed without you confirming it.';

  @override
  String get aiConsentAccept => 'Accept and continue';

  @override
  String get aiConsentDecline => 'No, thanks';

  @override
  String get aiConsentViewHistory => 'View my past conversations';

  @override
  String get aiConversationReadTitle => 'Saved conversation';

  @override
  String get aiConversationReadBannerMessage =>
      'You\'re viewing a saved conversation. To write a new message, reactivate the assistant.';

  @override
  String get aiConversationReadReactivateCta => 'Reactivate assistant';

  @override
  String get aiConversationReadErrorTitle =>
      'We couldn\'t load this conversation';

  @override
  String get aiHistoryTitle => 'History';

  @override
  String get aiHistoryDeleteAllTooltip => 'Delete all';

  @override
  String get aiHistoryDeleteAllConfirm => 'Delete all';

  @override
  String get aiHistoryDeleteOneSheetMessage =>
      'This conversation will be permanently deleted from your history. This cannot be undone.';

  @override
  String get aiHistoryDeleteAllSheetMessage =>
      'All your conversations with Billetudo will be permanently deleted. This cannot be undone.';

  @override
  String get aiHistoryEmptyMessage =>
      'You don\'t have any conversations with Billetudo yet';

  @override
  String get aiHistoryEmptyCta => 'New conversation';

  @override
  String get aiHistoryErrorTitle => 'We couldn\'t load your history';

  @override
  String get aiHistoryRowDelete => 'Delete';

  @override
  String get aiHistoryRowUntitled => 'Untitled conversation';

  @override
  String get aiHistoryRowYesterday => 'Yesterday';

  @override
  String get aiProposalKickerPending => 'Suggestion';

  @override
  String get aiProposalKickerConfirmed => 'Confirmed';

  @override
  String get aiProposalKickerDismissed => 'Dismissed';

  @override
  String get aiProposalKickerFailed => 'Couldn\'t be saved';

  @override
  String get aiProposalFootnotePending => 'Nothing is saved until you confirm.';

  @override
  String get aiProposalFootnoteConfirmedTransaction =>
      'Applied to your transactions.';

  @override
  String get aiProposalFootnoteConfirmedBudget => 'Your budget is now created.';

  @override
  String get aiProposalFootnoteConfirmedGoal => 'Your goal is now created.';

  @override
  String get aiProposalFootnoteConfirmedCategory =>
      'Your category is now created.';

  @override
  String get aiProposalFootnoteDismissed => 'No changes were saved.';

  @override
  String get aiProposalFootnoteFailed =>
      'There was a problem saving this. Your data is still safe on your device.';

  @override
  String get aiProposalActionDiscard => 'Discard';

  @override
  String get aiProposalActionConfirm => 'Confirm';

  @override
  String get aiProposalActionRetry => 'Retry';

  @override
  String get aiProposalConfirmedRowTransaction =>
      'It\'s already in your transactions';

  @override
  String get aiProposalConfirmedRowBudget => 'Budget created';

  @override
  String get aiProposalConfirmedRowGoal => 'Goal created';

  @override
  String get aiProposalConfirmedRowCategory => 'Category created';

  @override
  String get aiProposalUnsupported =>
      'This app version can\'t act on this suggestion yet.';

  @override
  String get aiProposalAmount => 'Amount';

  @override
  String get aiProposalPeriod => 'Period';

  @override
  String get aiProposalCategory => 'Category';

  @override
  String get aiProposalScopeAllCategories => 'All categories';

  @override
  String aiProposalScopeSomeCategories(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString categories',
      one: '1 category',
    );
    return '$_temp0';
  }

  @override
  String get aiProposalGoalTarget => 'Target amount';

  @override
  String get aiProposalGoalDate => 'Target date';

  @override
  String get aiProposalGoalNoDate => 'No deadline';

  @override
  String get aiProposalCategoryType => 'Type';

  @override
  String get aiProposalCategoryScope => 'Placement';

  @override
  String get aiProposalCategoryScopeRoot => 'Main category';

  @override
  String get aiProposalCategoryScopeSub => 'Subcategory';

  @override
  String get aiProposalTransactionType => 'Type';

  @override
  String get aiProposalTransactionDate => 'Date';

  @override
  String get aiProposalTransactionAccount => 'Account';

  @override
  String get aiProposalTransactionAccountUnknown => 'Selected account';

  @override
  String get aiProposalTransactionDebt => 'Debt';

  @override
  String get aiProposalDebtUnknown => 'Selected debt';

  @override
  String get aiProposalDebtLinkExplainer =>
      'No new movement is created and no money moves: the movement already hit your account. This only makes it count towards the debt\'s balance.';

  @override
  String get aiProposalFootnoteConfirmedDebtLink =>
      'The movement now counts towards your debt.';

  @override
  String get aiProposalConfirmedRowDebtLink => 'Attributed to the debt';

  @override
  String get aiMessageActionReport => 'Report';

  @override
  String get aiReportSheetTitle => 'Report message';

  @override
  String get aiReportSheetMessage =>
      'Tell us what\'s wrong with this response. It helps us improve Billetudo.';

  @override
  String get aiReportReasonOffensive => 'Offensive';

  @override
  String get aiReportReasonWrong => 'Incorrect';

  @override
  String get aiReportReasonHarmful => 'Harmful';

  @override
  String get aiReportReasonPrivacy => 'Privacy';

  @override
  String get aiReportReasonOther => 'Other';

  @override
  String get aiReportCommentLabel => 'Comment (optional)';

  @override
  String get aiReportCommentHint => 'Tell us more…';

  @override
  String get aiReportPrivacyNote =>
      'We\'ll send this message to our team to review it. The rest of your conversation stays only on your device.';

  @override
  String get aiReportSubmit => 'Send';

  @override
  String get aiReportSuccessMessage => 'Thanks, we\'ll review this message.';

  @override
  String get aiReportErrorUnauthenticated =>
      'You need to sign in to report a message.';

  @override
  String get aiReportErrorGeneric =>
      'We couldn\'t send your report. Try again.';

  @override
  String get settingsAiSection => 'AI assistant';

  @override
  String get settingsCloudTranscription => 'Transcribe my voice in the cloud';

  @override
  String settingsCloudTranscriptionSubtitle(String vendor) {
    return 'When this phone can\'t turn speech into text on its own, the audio is sent to $vendor just to transcribe it. billetudo doesn\'t store or sync it.';
  }

  @override
  String get settingsAiNotesAccess => 'Let the assistant read my notes';

  @override
  String get settingsAiNotesAccessSubtitle =>
      'Even when it\'s off, the assistant still searches your records: the search runs on your device and only structured data travels, never the text of your notes.';

  @override
  String get settingsAiNotesAccessSheetTitle =>
      'Let the assistant read your notes?';

  @override
  String get settingsAiNotesAccessSheetMessage =>
      'Your notes are free text: they often hold people\'s names and details of your life. If you turn this on, the note travels to Google Gemini along with your question so the assistant understands what you call things: finding “the power bill” when the note says “electricity invoice”. You can turn it off whenever you want.';

  @override
  String get settingsAiNotesAccessSheetConfirm => 'Turn on';

  @override
  String get settingsPrivacyPolicy => 'Privacy policy';

  @override
  String get settingsPrivacyPolicySubtitle =>
      'What data we keep, what is shared and with whom';

  @override
  String get settingsTermsOfUse => 'Terms of use';

  @override
  String get settingsTermsOfUseSubtitle => 'The rules for using Billetudo';

  @override
  String get settingsAiConsentWithdraw => 'Withdraw AI consent';

  @override
  String get settingsAiConsentWithdrawSubtitle =>
      'You stop sharing data with the assistant. You can turn it back on whenever you want.';

  @override
  String get settingsAiConsentWithdrawSheetTitle => 'Withdraw your consent?';

  @override
  String get settingsAiConsentWithdrawSheetMessage =>
      'The assistant stops being available and nothing else is sent to Google Gemini. \"Let the assistant read my notes\" is turned off too. Your records and your saved conversations stay on your device. You can turn it back on whenever you want.';

  @override
  String get settingsAiConsentWithdrawSheetConfirm => 'Withdraw';

  @override
  String get legalAcceptanceSheetTitle => 'Your privacy matters to us';

  @override
  String get legalAcceptanceSheetMessage =>
      'Before you save anything, see how we take care of your information.';

  @override
  String get legalAcceptanceSheetDeclaration =>
      'By accepting you confirm you read the Terms of use and the Privacy policy.';

  @override
  String get legalAcceptanceSheetAccept => 'I accept the terms and the policy';

  @override
  String get legalAcceptanceSheetDecline => 'Not now';

  @override
  String legalViewerMeta(int version, String date) {
    return 'Version $version · Updated on $date';
  }

  @override
  String get legalReacceptanceBothTitle =>
      'We updated the Terms of use and the Privacy policy';

  @override
  String get legalReacceptanceBothMessage =>
      'They changed since the last time you accepted them. Take a look to keep using Billetudo.';

  @override
  String get legalReacceptanceBothAccept => 'I accept the terms and the policy';

  @override
  String get legalReacceptanceSingleTermsTitle => 'We updated the Terms of use';

  @override
  String get legalReacceptanceSingleTermsMessage =>
      'They changed since the last time you accepted them. Take a look to keep using Billetudo.';

  @override
  String get legalReacceptanceSingleTermsAccept => 'I accept the new terms';

  @override
  String get legalReacceptanceSinglePrivacyTitle =>
      'We updated the Privacy policy';

  @override
  String get legalReacceptanceSinglePrivacyMessage =>
      'It changed since the last time you accepted it. Take a look to keep using Billetudo.';

  @override
  String get legalReacceptanceSinglePrivacyAccept => 'I accept the new policy';

  @override
  String get legalReacceptanceDecline => 'I don\'t accept';

  @override
  String get legalReacceptanceFootnote =>
      'Your data stays saved on this phone. Nothing gets deleted.';

  @override
  String get legalReacceptanceStep2Title =>
      'Without accepting we can\'t continue';

  @override
  String get legalReacceptanceStep2Message =>
      'Take the time you need. Everything you recorded is yours and you can download it whenever you want.';

  @override
  String get legalReacceptanceStep2Export => 'Export my data';

  @override
  String get legalReacceptanceStep2Back => 'Back to the terms';

  @override
  String get captureNoticesTitle => 'Notices';

  @override
  String get captureSectionTitle => 'Captures to confirm';

  @override
  String get captureSectionCaption =>
      'They do not affect your balance yet. They are recorded only when you confirm them.';

  @override
  String get captureSectionCaptionCompact =>
      'They do not affect your balance until you confirm.';

  @override
  String captureOverflowLabel(int count) {
    return 'See the other $count captures';
  }

  @override
  String get captureEmptyTitle => 'All caught up';

  @override
  String get captureEmptyDescription =>
      'You have nothing to review. When your bank notifies you of a purchase, or a payment comes up, it will show up here.';

  @override
  String get captureNoticesEmptyTitle => 'All clear';

  @override
  String get captureNoticesEmptyDescription => 'You have no pending notices.';

  @override
  String get captureNoIssuersTitle => 'We are not listening to any app yet';

  @override
  String get captureNoIssuersDescription =>
      'Choose which bank apps you want us to read purchase notices from. Without that, nothing shows up here.';

  @override
  String get captureNoIssuersCta => 'Choose apps';

  @override
  String get captureBackgroundCardTitle => 'Capture may stop';

  @override
  String get captureBackgroundCardSubtitle =>
      'Your phone can close Billetudo when you\'re not using it. If that happens, notices won\'t arrive until you open it.';

  @override
  String get captureBackgroundReviewCta => 'Review';

  @override
  String get captureBackgroundSnoozeCta => 'Not now';

  @override
  String get captureBackgroundEmptyTitle => 'Notices may not be arriving';

  @override
  String get captureBackgroundEmptyDescription =>
      'Your phone can close Billetudo when you\'re not using it. Turn on two system settings and we\'ll keep reading even when it\'s closed.';

  @override
  String get captureBackgroundEmptyCta => 'Review capture';

  @override
  String get captureBackgroundSheetTitle => 'Background capture';

  @override
  String get captureBackgroundSheetBody =>
      'For Billetudo to read notices while closed, your phone must not be shutting it down. Two settings fix that.';

  @override
  String get captureBackgroundBatteryTitle => 'Allow battery';

  @override
  String get captureBackgroundBatterySubtitle =>
      'Keeps the system from putting it to sleep';

  @override
  String get captureBackgroundBatteryAllowed => 'Allowed';

  @override
  String get captureBackgroundAutostartTitle => 'Open autostart';

  @override
  String captureBackgroundAutostartSubtitle(String brand) {
    return 'On $brand, so it listens again';
  }

  @override
  String captureBackgroundLastCapture(String when) {
    return 'Last capture: $when';
  }

  @override
  String get captureBackgroundNoCaptureYet =>
      'We haven\'t received any notice yet.';

  @override
  String captureBackgroundSheetFooter(String when) {
    return 'Last capture: $when If something doesn\'t arrive, add it by hand.';
  }

  @override
  String get captureBackgroundSheetFooterNoCapture =>
      'We haven\'t received any notice yet. If something doesn\'t arrive, add it by hand.';

  @override
  String get captureBackgroundConfirmCta => 'Done, I turned it on';

  @override
  String captureBackgroundActionRowSemantics(String title, String subtitle) {
    return '$title. $subtitle';
  }

  @override
  String get captureBackgroundFieldLabel => 'Background capture';

  @override
  String captureBackgroundFieldActive(String when) {
    return 'Active · last capture $when';
  }

  @override
  String get captureBackgroundFieldActiveNoCapture =>
      'Active · waiting for the first notice';

  @override
  String get captureBackgroundFieldChecking => 'Checking the status…';

  @override
  String get captureBackgroundFieldAttention => 'Check two system settings';

  @override
  String get captureBackgroundFieldNeedsSetup =>
      'First turn on your bank notices';

  @override
  String get captureBackgroundFieldSnoozed => 'Silenced for 14 days';

  @override
  String get captureNotBalancePill => 'Does not add to your balance';

  @override
  String captureIssuerLabel(String issuer) {
    return 'Notice from $issuer';
  }

  @override
  String get captureConfirmAction => 'Confirm';

  @override
  String get captureNoAccount => 'No account';

  @override
  String get captureNoMerchant => 'Movement without description';

  @override
  String captureSubtitle(String account, String when) {
    return '$account · $when';
  }

  @override
  String get captureDuplicatePill => 'Possible duplicate';

  @override
  String get captureDuplicateSameAction => 'It is the same one';

  @override
  String get captureDuplicateOtherAction => 'It is another purchase';

  @override
  String captureDuplicateExistingSubtitle(
      String category, String account, String when) {
    return '$category · $account · $when';
  }

  @override
  String get captureGhostBlockTitle => 'Pending confirmation';

  @override
  String captureGhostBlockCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count proposals · do not add up',
      one: '1 proposal · does not add up',
    );
    return '$_temp0';
  }

  @override
  String get captureDiscardedMessage => 'Capture discarded';

  @override
  String get captureDiscardAction => 'Discard capture';

  @override
  String get captureDiscardSwipeLabel => 'Discard';

  @override
  String get captureBellTooltip => 'Notices';

  @override
  String get captureAccountCardLast4Label => 'Card\'s last 4 digits (optional)';

  @override
  String get captureAccountCardLast4Hint => 'E.g. 4321';

  @override
  String get captureAccountCardLast4Helper =>
      'When your bank notifies you of a purchase, we use these 4 digits to suggest this account.';

  @override
  String get captureAccountCardLast4Error => 'It must be exactly 4 digits.';

  @override
  String get capturePermissionHeader => 'Your bank\'s alerts';

  @override
  String get capturePermissionTitle => 'Read your bank\'s alerts';

  @override
  String get capturePermissionBody =>
      'When your bank notifies you of a purchase, the app proposes it with the amount and merchant already filled in. You confirm and it\'s recorded.';

  @override
  String get capturePermissionFactAppsTitle => 'Only the apps you pick';

  @override
  String get capturePermissionFactAppsDescription =>
      'You decide which bank apps are read. Chats, email and everything else stays out.';

  @override
  String get capturePermissionFactDataTitle => 'Only amount, merchant and date';

  @override
  String get capturePermissionFactDataDescription =>
      'The notification text is not stored anywhere, not even on your phone.';

  @override
  String get capturePermissionFactConfirmTitle =>
      'Nothing is recorded without you';

  @override
  String get capturePermissionFactConfirmDescription =>
      'Every detected purchase waits for your confirmation before touching your balances.';

  @override
  String get capturePermissionFactSyncTitle =>
      'Backed up like any other movement';

  @override
  String get capturePermissionFactSyncDescription =>
      'Those three fields travel to your account just like a movement you type by hand.';

  @override
  String get capturePermissionSystemWarning =>
      'Android will warn you that the app can see all your notifications. That\'s the only way the system grants this permission; the app only reads the apps you turn on.';

  @override
  String get capturePermissionOpenSettingsCta => 'Go to Android Settings';

  @override
  String get capturePermissionDeclineCta => 'Not now, thanks';

  @override
  String get captureSeeHowItWorksCta => 'See how it works';

  @override
  String get captureDisabledTitle => 'Reading alerts is turned off';

  @override
  String get captureDisabledBody =>
      'You can turn it on whenever you want. In the meantime everything stays the same: you record your movements as always and your balances don\'t change.';

  @override
  String get captureDisabledPendingNote =>
      'The captures you already had are still in your inbox. You can review them even with this turned off.';

  @override
  String get captureDisabledOpenSettingsCta => 'Turn on in Android Settings';

  @override
  String get captureBackgroundLinkLabel => 'Background capture settings';

  @override
  String get captureIssuersHeader => 'Apps that are read';

  @override
  String get captureIssuersScopeNote =>
      'Only alerts from the apps you turn on here are read. The rest are never opened.';

  @override
  String get captureIssuersNoneActive => 'None active yet';

  @override
  String get captureIssuersTurnOffAll => 'Turn all off';

  @override
  String get captureIssuersClosedCatalogNote =>
      'Don\'t see your bank? For now we only read alerts from these apps. The catalog will keep growing.';

  @override
  String get captureIssuersNoAppsTitle => 'You don\'t have any of these apps';

  @override
  String get captureIssuersNoAppsDescription =>
      'For now we read alerts from Nu, Nequi and Google Wallet. When you install one, it\'ll show up here for you to turn on.';

  @override
  String get captureIssuersErrorTitle => 'We couldn\'t load your apps';

  @override
  String get captureIssuerNuDescription => 'Purchases with your Nu card';

  @override
  String get captureIssuerNequiDescription =>
      'Purchases, transfers and top-ups';

  @override
  String get captureIssuerGoogleWalletDescription => 'Phone payments (NFC)';

  @override
  String get captureIssuerGenericDescription => 'Purchase alerts from this app';

  @override
  String get captureOfferMessage =>
      'When your bank notifies you of a purchase, I\'ll leave it ready for you to confirm: amount, merchant and date already filled in.';

  @override
  String get captureOfferScopeNote =>
      'It won\'t catch everything: cash sends no alert and some banks aren\'t on the list yet. This adds to recording by hand, it doesn\'t replace it.';

  @override
  String get captureOfferDismissCta => 'Not now';

  @override
  String get captureSettingsTitle => 'Your bank\'s alerts';

  @override
  String get captureSettingsSubtitleChecking => 'Checking status…';

  @override
  String get captureSettingsSubtitleOff => 'Off · turn it on whenever you want';

  @override
  String get captureSettingsSubtitleNoIssuers => 'On, but no apps picked yet';

  @override
  String captureIssuersActiveCount(int count, int total) {
    return '$count of $total active';
  }

  @override
  String captureSettingsSubtitleListening(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Listening to $count apps',
      one: 'Listening to 1 app',
    );
    return '$_temp0';
  }

  @override
  String captureBlockReviewAction(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Review the $count captures',
      one: 'Review 1 capture',
    );
    return '$_temp0';
  }

  @override
  String get captureDuplicateVerdictSameAmount => 'Same amount';

  @override
  String captureDuplicateVerdictMinutesBefore(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes before',
      one: '1 minute before',
      zero: 'Less than 1 minute before',
    );
    return '$_temp0';
  }

  @override
  String captureDuplicateVerdictMinutesAfter(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes after',
      one: '1 minute after',
      zero: 'Less than 1 minute after',
    );
    return '$_temp0';
  }

  @override
  String captureDuplicateVerdictHoursBefore(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours hours before',
      one: '1 hour before',
    );
    return '$_temp0';
  }

  @override
  String captureDuplicateVerdictHoursAfter(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours hours after',
      one: '1 hour after',
    );
    return '$_temp0';
  }

  @override
  String captureDuplicateVerdictDaysBefore(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days before',
      one: '1 day before',
    );
    return '$_temp0';
  }

  @override
  String captureDuplicateVerdictDaysAfter(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days after',
      one: '1 day after',
    );
    return '$_temp0';
  }

  @override
  String get captureDuplicateVerdictSameAccount => 'same account';

  @override
  String get captureDuplicateExistingKicker => 'Already recorded';

  @override
  String get captureDuplicateNoCategory => 'No category';

  @override
  String get captureDuplicateConsequenceCaption =>
      'If you discard it, you can undo it · Reviewing saves nothing';

  @override
  String captureGroupedSourceLabel(String wallet, String bank) {
    return 'One single payment · $wallet + $bank';
  }

  @override
  String get captureGroupedSameIssuerLabel =>
      'Two alerts for the same movement';

  @override
  String get captureIssuerUnknown => 'another app';

  @override
  String captureSuggestedCategoryLabel(String category) {
    return 'Suggested: $category';
  }

  @override
  String get captureVoiceListening => 'Listening…';

  @override
  String get captureVoicePreparing => 'Getting the microphone ready…';

  @override
  String get captureVoiceStopping => 'Saving what we heard…';

  @override
  String get captureVoiceHint => 'Try something like “spent twenty on lunch”';

  @override
  String get captureVoicePrivacyCaption =>
      'The audio isn\'t stored. It\'s only used to fill in the form.';

  @override
  String get captureVoicePartialCaption =>
      'When you\'re done we\'ll open the form with what we understood. You confirm.';

  @override
  String get captureVoiceCancel => 'Cancel';

  @override
  String get captureVoiceDone => 'Done';

  @override
  String get captureVoiceSoundLevelLabel => 'Microphone level';

  @override
  String get captureVoiceNoAmountTitle => 'We didn\'t catch the amount';

  @override
  String get captureVoiceNoAmountMessage =>
      'Nothing is lost: what you said goes to the form as a note.';

  @override
  String get captureVoiceRetry => 'Try again';

  @override
  String get captureVoiceWriteByHand => 'Type it instead';

  @override
  String get captureVoicePermissionTitle => 'The microphone is off';

  @override
  String get captureVoicePermissionMessage =>
      'We only use it while you dictate, to fill in the form for you. The audio isn\'t stored.';

  @override
  String get captureVoicePermissionFact1Title => 'Only while you dictate';

  @override
  String get captureVoicePermissionFact1Body =>
      'The microphone turns off as soon as you finish the phrase or cancel.';

  @override
  String get captureVoicePermissionFact2Title => 'The audio isn\'t stored';

  @override
  String get captureVoicePermissionFact2Body =>
      'It\'s used to understand the phrase and discarded right after. It\'s never backed up or synced.';

  @override
  String get captureVoicePermissionFact3Title => 'You can carry on without it';

  @override
  String get captureVoicePermissionFact3Body =>
      'Typing a record by hand works exactly the same, with or without a microphone.';

  @override
  String get captureVoicePermissionOpenSettings => 'Open settings';

  @override
  String get captureVoicePermissionAllow => 'Turn on the microphone';

  @override
  String get captureVoiceUnavailableTitle => 'Dictation isn\'t available here';

  @override
  String get captureVoiceUnavailableMessage =>
      'Your phone can\'t transcribe the app\'s language right now. Typing works exactly the same.';

  @override
  String get captureVoiceOnDeviceUnavailableMessage =>
      'Your phone can\'t transcribe without sending the audio to the internet, and we won\'t do that without asking you first. Typing works exactly the same.';

  @override
  String get captureVoiceNoConnectionMessage =>
      'Dictation needs a connection on this phone and there isn\'t one right now. Typing works exactly the same.';

  @override
  String get captureVoiceBusyMessage =>
      'Another app is using the microphone. You can dictate again once you close it.';

  @override
  String get captureVoiceDictate => 'Dictate';

  @override
  String get captureVoiceDictateTooltip => 'Dictate the record';

  @override
  String get captureVoiceFabLongPressHint => 'Press and hold to dictate';

  @override
  String get captureVoiceVendorGoogle => 'Google';

  @override
  String get captureVoiceVendorApple => 'Apple';

  @override
  String captureVoiceCloudConsentTitle(String vendor) {
    return 'To dictate, $vendor transcribes your voice';
  }

  @override
  String captureVoiceCloudConsentMessage(String vendor) {
    return 'This phone can\'t turn speech into text on its own. If you allow it, the audio is sent to $vendor just to transcribe it.';
  }

  @override
  String get captureVoiceCloudConsentFact1Title => 'The audio leaves the phone';

  @override
  String captureVoiceCloudConsentFact1Body(String vendor) {
    return '$vendor receives what you dictate and returns the text. That\'s the step this phone can\'t do by itself.';
  }

  @override
  String get captureVoiceCloudConsentFact2Title => 'billetudo keeps nothing';

  @override
  String get captureVoiceCloudConsentFact2Body =>
      'Neither the audio nor the transcription is saved, backed up or synced.';

  @override
  String get captureVoiceCloudConsentFact3Title => 'You confirm before saving';

  @override
  String get captureVoiceCloudConsentFact3Body =>
      'What you dictate only fills the form. Nothing is recorded until you review it.';

  @override
  String get captureVoiceCloudConsentAllow => 'Allow and dictate';

  @override
  String get captureVoiceCloudConsentReversible =>
      'You can change this decision whenever you want in Settings.';

  @override
  String get captureVoiceCloudConsentDeclinedMessage =>
      'You chose not to have your voice transcribed in the cloud, and we respect that. You can change it in Settings. Typing it by hand works just like always.';

  @override
  String captureVoiceAmountAssumption(String amount, String spoken) {
    return 'We assumed $amount from “$spoken”';
  }

  @override
  String get tutorialVoiceCaptureTitle => 'Dictate an expense without typing';

  @override
  String get tutorialVoiceCapturePoint1Heading => 'Press and hold the + button';

  @override
  String get tutorialVoiceCapturePoint1Body =>
      'On Home or Movements, keep your finger on the + button for a second and start talking.';

  @override
  String get tutorialVoiceCapturePoint2Heading =>
      'Say the whole phrase at once';

  @override
  String get tutorialVoiceCapturePoint2Body =>
      '“Spent twenty thousand on lunch with Nequi”. That gives us the amount, the category and the account.';

  @override
  String get tutorialVoiceCapturePoint3Heading => 'You always confirm';

  @override
  String get tutorialVoiceCapturePoint3Body =>
      'The app fills in the form with what it understood. Nothing is recorded until you tap save.';

  @override
  String get tutorialVoiceCaptureCta => 'Try it now';

  @override
  String get tutorialVoiceCaptureSecondaryLabel => 'Do it manually';

  @override
  String get notificationsChannelRemindersName => 'Payment reminders';

  @override
  String get notificationsChannelRemindersDescription =>
      'Alerts for the scheduled payments you set up.';

  @override
  String get notificationsChannelCapturesName => 'Record movements';

  @override
  String get notificationsChannelCapturesDescription =>
      'Nudges to record a movement when you asked for them.';

  @override
  String get notificationsChannelMilestonesName => 'Goal milestones';

  @override
  String get notificationsChannelMilestonesDescription =>
      'Alerts when one of your goals reaches a milestone.';

  @override
  String remindersNotificationBodyToday(String amount, String account) {
    return '$amount is paid today from $account';
  }

  @override
  String remindersNotificationBodyTomorrow(String amount, String account) {
    return '$amount is paid tomorrow from $account';
  }

  @override
  String remindersNotificationBodyInDays(
      int days, String amount, String account) {
    return '$amount is paid in $days days from $account';
  }

  @override
  String get remindersFieldSectionLabel => 'Reminder';

  @override
  String get remindersOptionNone => 'No reminder';

  @override
  String get remindersSheetCaption =>
      'We\'ll send you a notification before the date arrives.';

  @override
  String get remindersOptionOnDueDate => 'On the payment day';

  @override
  String get remindersOptionOneDayBefore => '1 day before';

  @override
  String get remindersOptionThreeDaysBefore => '3 days before';

  @override
  String get remindersOptionOneWeekBefore => 'A week before';

  @override
  String get remindersPermissionNotice =>
      'We saved your choice. To actually get the alert, turn on Billetudo notifications in your phone settings.';

  @override
  String get remindersChipOnDueDate => 'We\'ll remind you on the payment day';

  @override
  String get remindersChipOneDayBefore => 'We\'ll remind you 1 day before';

  @override
  String remindersChipDaysBefore(int days) {
    return 'We\'ll remind you $days days before';
  }

  @override
  String get remindersChipOneWeekBefore => 'We\'ll remind you a week before';

  @override
  String get notificationsSettingsPaymentReminders => 'Payment reminders';

  @override
  String get notificationsSettingsPaymentRemindersSubtitle =>
      'We tell you before a scheduled payment is due, as far ahead as you chose for each one.';

  @override
  String get notificationsSettingsUpcomingCharges => 'Upcoming charges';

  @override
  String get notificationsSettingsUpcomingChargesSubtitle =>
      'A heads-up when a payment you already scheduled is close.';

  @override
  String get notificationsSettingsPendingConfirmations => 'Payments to confirm';

  @override
  String get notificationsSettingsPendingConfirmationsSubtitle =>
      'When a manual payment is waiting for your confirmation.';

  @override
  String get notificationsSettingsGoalMilestones => 'Goal milestones';

  @override
  String get notificationsSettingsGoalMilestonesSubtitle =>
      'When you get halfway to a goal and when you complete it.';

  @override
  String insightGoalMilestoneTitle(String name, int percent) {
    return '$name is at $percent%';
  }

  @override
  String insightGoalCompletedTitle(String name) {
    return 'You reached your goal $name!';
  }

  @override
  String insightGoalMilestoneBody(String amount, String target) {
    return 'You\'ve saved $amount of $target';
  }

  @override
  String get settingsNotifications => 'Notifications';

  @override
  String get settingsNotificationsSubtitle =>
      'Payment reminders, upcoming charges and goals';

  @override
  String get notificationsSettingsIntro =>
      'You choose what we tell you about. Anything you turn off here stops arriving, and you can turn it back on whenever you want.';

  @override
  String get notificationsSettingsDeniedIntro =>
      'When you allow notifications again, these settings stay exactly as you left them. Nothing is lost.';

  @override
  String get notificationsPermissionDeniedTitle =>
      'Your phone has notifications turned off';

  @override
  String get notificationsPermissionDeniedBody =>
      'While the permission is off, no alert reaches you even if you leave these on. You can turn it on from your phone settings.';

  @override
  String get notificationsPermissionDeniedCta => 'Open phone settings';

  @override
  String insightUpcomingChargeTitleToday(Object name) {
    return '$name is charged today';
  }

  @override
  String insightUpcomingChargeTitleTomorrow(Object name) {
    return '$name is charged tomorrow';
  }

  @override
  String insightUpcomingChargeTitleInDays(Object days, Object name) {
    return '$name is charged in $days days';
  }

  @override
  String insightUpcomingChargeSubtitle(Object amount) {
    return '$amount · Scheduled payment';
  }

  @override
  String insightPendingConfirmationTitleToday(Object name) {
    return '$name was scheduled for today';
  }

  @override
  String insightPendingConfirmationTitleYesterday(Object name) {
    return '$name was scheduled for yesterday';
  }

  @override
  String insightPendingConfirmationTitleDaysAgo(Object days, Object name) {
    return '$name was scheduled $days days ago';
  }

  @override
  String insightPendingConfirmationSubtitle(Object amount) {
    return '$amount · Waiting for your confirmation';
  }

  @override
  String get insightActionViewPayment => 'View payment';

  @override
  String get insightActionRemindLater => 'Remind me later';

  @override
  String get insightActionConfirmPayment => 'Confirm payment';

  @override
  String get insightActionNotYet => 'Not yet';

  @override
  String get insightActionViewGoal => 'View goal';
}
