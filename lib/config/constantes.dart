/// Classe de constantes utilisées dans l'application pour centraliser les paramètres et les clés de configuration.
class Constantes {
  /* Séléction des opérations ou des abonnements dans les listes d'accueil. */
  static const bool isOperationSelected = true;
  static const bool isSubscriptionSelected = true;

  /* Seuils et paramètres utilisés pour la détection des salaires dans les opérations. */
  static const int salaryWindowSafetyMarginDays = 4;

  /* The operations are loaded by pages of this number of calendar months, from the most recent ones:
     the application never waits for the whole history to start */
  static const int operationsPageMonthsCount = 3;

  /* Clés utilisées pour la sauvegarde du brouillon de création d'opération dans les SharedPreferences. */
  static const draftOperationAmountKey = 'draft_operation_amount_key';
  static const draftOperationLabelKey = 'draft_operation_label_key';
  static const draftOperationDateKey = 'draft_operation_date_key';
  static const draftOperationCategoryIdKey = 'draft_operation_category_id_key';
  static const draftOperationIsExpenseKey = 'draft_operation_is_expense_key';

  /* Clés utilisées pour la sauvegarde du brouillon de création d'abonnement dans les SharedPreferences. */
  static const draftSubscriptionAmountKey = 'draft_subscription_amount_key';
  static const draftSubscriptionLabelKey = 'draft_subscription_label_key';
  static const draftSubscriptionDateKey = 'draft_subscription_date_key';
  static const draftSubscriptionCategoryIdKey =
      'draft_subscription_category_id_key';
  static const draftSubscriptionIsExpenseKey =
      'draft_subscription_is_expense_key';

  /* Récurrences disponibles pour les abonnements. */
  static const List<String> subscriptionRecurrences = [
    'mensuel',
    'trimestriel',
    'semestriel',
    'annuel',
  ];

  /* Code of the salary category, which starts a financial month (see FinancialDate) */
  static const String salaryCategoryCode = 'income_salary';

  /* Shortest and longest financial month, in days: the salaries closer together than the shortest month
     belong to the same pay, and a next salary out of these bounds does not end the financial month */
  static const int minimumFinancialMonthDays = 22;
  static const int maximumFinancialMonthDays = 38;

  /* Codes of the categories of the money that the user keeps rather than spends: the analysis of the patrimony
     rebuilds it from the operations of these categories and of their sub-categories */
  static const String savingsCategoryCode = 'savings';
  static const String investmentCategoryCode = 'investment';
  static const String loansToRelativesCategoryCode =
      'transfers_loans_to_relatives';

  /* Code of the category of the dividends and the interests: the income that the patrimony brings */
  static const String investmentIncomeCategoryCode = 'income_investment';

  /* Codes of the categories of the money that is moved between accounts, neither spent nor earned:
     the analysis by category leaves out the operations of these categories and of their sub-categories */
  static const Set<String> movedMoneyCategoryCodes = {
    savingsCategoryCode,
    investmentCategoryCode,
    'transfers_internal',
    loansToRelativesCategoryCode,
  };

  /* Codes of the categories of the money that is moved but not spent: the money management index
     leaves out the expenses of these categories and of their sub-categories */
  static const Set<String> unavailableMoneyManagementCategoryCodes = {
    'income',
    ...movedMoneyCategoryCodes,
  };

  /* Codes of the categories of the money that comes back from another account but is not earned
     (an internal transfer, a withdrawal from the savings, a sale of investments, a loan paid back):
     the money management index leaves out the incomes of these categories and of their sub-categories */
  static const Set<String> unavailableMoneyManagementIncomeCategoryCodes =
      movedMoneyCategoryCodes;

  /* Bounds of the notification settings, the same as those of the API: the reminders come back every
     1 to 4 weeks, and the notification of the end of the month comes 5 to 10 days before the next salary */
  static const int maximumReminderWeekInterval = 4;
  static const int minimumMonthEndDaysBefore = 5;
  static const int maximumMonthEndDaysBefore = 10;
}
