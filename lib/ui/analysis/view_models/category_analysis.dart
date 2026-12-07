import 'package:econoris_app/config/constantes.dart';
import 'package:econoris_app/domain/models/categories/category.dart';
import 'package:econoris_app/domain/models/categories/category_catalog.dart';
import 'package:econoris_app/domain/models/operations/operation.dart';
import 'package:econoris_app/ui/core/ui/operations/view_models/operation_stats_viewmodel.dart';
import 'package:econoris_app/ui/core/ui/utils/operation_sort.dart';

/// The flow of money that the analysis splits by category.
enum CashFlow {
  expenses,
  incomes;

  /// Whether the operation is part of this flow: an expense takes money out, an income brings money in.
  bool contains(Operation operation) {
    return switch (this) {
      CashFlow.expenses => operation.amount < 0,
      CashFlow.incomes => operation.amount > 0,
    };
  }

  /// Codes of the categories left out of the analysis of this flow, with their sub-categories.
  /// The money moved between accounts is neither spent nor earned. The expenses are the ones of the
  /// money management index: a negative income, such as the correction of a salary, is not spent either.
  Set<String> get leftOutCategoryCodes {
    return switch (this) {
      CashFlow.expenses => Constantes.unavailableMoneyManagementCategoryCodes,
      CashFlow.incomes => Constantes.movedMoneyCategoryCodes,
    };
  }

  /// The category under which the analysis shows an operation of this flow, or null if its category is unknown.
  /// The expenses are gathered by main category, whose sub-categories are detailed apart.
  /// Nearly every income belongs to the main category "Revenus": they are told apart by their own category.
  Category? analysedCategoryOf(
    Operation operation,
    CategoryCatalog categoryCatalog,
  ) {
    return switch (this) {
      CashFlow.expenses => categoryCatalog.findMainCategory(
        operation.categoryId,
      ),
      CashFlow.incomes => categoryCatalog.findById(operation.categoryId),
    };
  }
}

/// The amount of the operations of one category.
class CategoryAmount {
  const CategoryAmount({
    required this.category,
    required this.amount,
    required this.operationsCount,
  });

  /// The category, or null for the operations whose category is unknown.
  final Category? category;

  /// Sum of the operations: negative for the expenses, positive for the incomes.
  final double amount;

  final int operationsCount;
}

/// The operations of the financial month gathered under one category, compared with the previous month.
class CategoryTotal {
  const CategoryTotal({
    required this.category,
    required this.amount,
    required this.previousMonthAmount,
    required this.operations,
    required this.subCategoryAmounts,
  });

  /// The category, or null for the operations whose category is unknown.
  final Category? category;

  /// Sum of the operations of the month: negative for the expenses, positive for the incomes.
  final double amount;

  /// Sum of the operations of the same category over the previous financial month.
  final double previousMonthAmount;

  /// The operations of the month, the most recent first.
  final List<Operation> operations;

  /// The amounts of the categories of the operations, the largest first: the sub-categories,
  /// and the category itself for the operations that have no sub-category.
  final List<CategoryAmount> subCategoryAmounts;

  /// Change of the amount since the previous month, as a ratio: 0.12 for 12 % more.
  /// Null when the category had no operation in the previous month.
  double? get changeFromPreviousMonth {
    return _changeBetween(amount, previousMonthAmount);
  }

  /// Whether some operations belong to sub-categories, and not to the category itself.
  bool get hasSubCategories {
    return subCategoryAmounts.any(
      (subCategoryAmount) => subCategoryAmount.category?.id != category?.id,
    );
  }

  /// Share of the amount of the category that an amount of its operations takes, between 0 and 1.
  double shareOf(double amountOfOperations) {
    return _shareBetween(amountOfOperations, amount);
  }
}

/// The operations of a flow over a financial month, split by category and compared with the previous month.
class CategoryAnalysis {
  const CategoryAnalysis({
    required this.cashFlow,
    required this.startDate,
    required this.endDate,
    required this.total,
    required this.previousMonthTotal,
    required this.leftOutAmount,
    required this.categoryTotals,
  });

  /// Analyses the operations of [cashFlow] over the financial month [monthOffset] months away from the current one.
  /// The operations of the month before it must be loaded too: the analysis compares the two months.
  factory CategoryAnalysis.fromOperations({
    required List<Operation> operations,
    required int monthOffset,
    required CashFlow cashFlow,
    required CategoryCatalog categoryCatalog,
  }) {
    final shownMonth = FinancialDate(operations, monthOffset, categoryCatalog);
    final shownMonthOperations = _MonthOperations.during(
      shownMonth,
      operations: operations,
      cashFlow: cashFlow,
      categoryCatalog: categoryCatalog,
    );
    final previousMonthOperations = _MonthOperations.during(
      FinancialDate(operations, monthOffset - 1, categoryCatalog),
      operations: operations,
      cashFlow: cashFlow,
      categoryCatalog: categoryCatalog,
    );

    return CategoryAnalysis(
      cashFlow: cashFlow,
      startDate: shownMonth.startDate,
      endDate: shownMonth.endDate,
      total: shownMonthOperations.analysedTotal,
      previousMonthTotal: previousMonthOperations.analysedTotal,
      leftOutAmount: _sumOf(shownMonthOperations.leftOut),
      categoryTotals: _buildCategoryTotals(
        shownMonthOperations,
        previousMonthOperations,
        categoryCatalog,
      ),
    );
  }

  final CashFlow cashFlow;

  /// First and last days of the financial month.
  final DateTime startDate;
  final DateTime endDate;

  /// Sum of the analysed operations of the month: negative for the expenses, positive for the incomes.
  final double total;

  /// Sum of the analysed operations of the previous financial month.
  final double previousMonthTotal;

  /// Sum of the operations of the flow that the analysis leaves out: the money moved between accounts.
  final double leftOutAmount;

  /// The totals by category, the largest first.
  final List<CategoryTotal> categoryTotals;

  /// Whether the flow has no operation to analyse this month.
  bool get isEmpty => categoryTotals.isEmpty;

  /// Whether the previous month has operations of this flow to compare this month with.
  bool get canCompareWithPreviousMonth => previousMonthTotal != 0;

  /// Change of the total since the previous month, as a ratio: 0.12 for 12 % more.
  /// Null when the previous month had no operation of this flow.
  double? get changeFromPreviousMonth {
    return _changeBetween(total, previousMonthTotal);
  }

  /// Share of the total of the month that an amount of the same flow takes, between 0 and 1.
  double shareOf(double amount) {
    return _shareBetween(amount, total);
  }

  /// Finds the total of a category and its rank (0 for the largest), or null when the category
  /// has no operation this month. A null [categoryId] finds the operations whose category is unknown.
  ({CategoryTotal categoryTotal, int rank})? findCategoryTotal(
    int? categoryId,
  ) {
    final rank = categoryTotals.indexWhere(
      (categoryTotal) => categoryTotal.category?.id == categoryId,
    );
    if (rank < 0) {
      return null;
    }

    return (categoryTotal: categoryTotals[rank], rank: rank);
  }

  /*========*/
  /* TOTALS */
  /*========*/
  /// Totals the analysed operations of the month by category, the largest first.
  static List<CategoryTotal> _buildCategoryTotals(
    _MonthOperations shownMonthOperations,
    _MonthOperations previousMonthOperations,
    CategoryCatalog categoryCatalog,
  ) {
    final categoryTotals = shownMonthOperations.analysedByCategoryId.entries
        .map(
          (operationsOfCategory) => CategoryTotal(
            category: categoryCatalog.findById(operationsOfCategory.key),
            amount: _sumOf(operationsOfCategory.value),
            previousMonthAmount: _sumOf(
              previousMonthOperations.analysedOf(operationsOfCategory.key),
            ),
            operations: [...operationsOfCategory.value]..sort(operationSort),
            subCategoryAmounts: _buildSubCategoryAmounts(
              operationsOfCategory.value,
              categoryCatalog,
            ),
          ),
        )
        .toList();

    return categoryTotals..sort(
      (first, second) => _compareLargestFirst(first.amount, second.amount),
    );
  }

  /// Totals operations by their own category, the largest first.
  static List<CategoryAmount> _buildSubCategoryAmounts(
    List<Operation> operations,
    CategoryCatalog categoryCatalog,
  ) {
    final operationsByCategoryId = _groupBy(
      operations,
      (operation) => categoryCatalog.findById(operation.categoryId)?.id,
    );

    final subCategoryAmounts = operationsByCategoryId.entries
        .map(
          (operationsOfCategory) => CategoryAmount(
            category: categoryCatalog.findById(operationsOfCategory.key),
            amount: _sumOf(operationsOfCategory.value),
            operationsCount: operationsOfCategory.value.length,
          ),
        )
        .toList();

    return subCategoryAmounts..sort(
      (first, second) => _compareLargestFirst(first.amount, second.amount),
    );
  }
}

/// The operations of a flow over one financial month: the analysed ones, gathered by category,
/// and the ones that the analysis leaves out.
class _MonthOperations {
  const _MonthOperations({
    required this.analysedByCategoryId,
    required this.leftOut,
  });

  /// Splits the operations of [cashFlow] that are levied during [financialMonth].
  factory _MonthOperations.during(
    FinancialDate financialMonth, {
    required List<Operation> operations,
    required CashFlow cashFlow,
    required CategoryCatalog categoryCatalog,
  }) {
    final monthOperations = operations.where(
      (operation) =>
          cashFlow.contains(operation) && _isDuring(operation, financialMonth),
    );

    bool isLeftOut(Operation operation) => categoryCatalog.belongsToAny(
      operation.categoryId,
      cashFlow.leftOutCategoryCodes,
    );

    return _MonthOperations(
      analysedByCategoryId: _groupBy(
        monthOperations.where((operation) => !isLeftOut(operation)),
        (operation) => cashFlow.analysedCategoryOf(operation, categoryCatalog)?.id,
      ),
      leftOut: monthOperations.where(isLeftOut).toList(),
    );
  }

  /// The analysed operations, by id of the category the analysis shows them under: null for an unknown category.
  final Map<int?, List<Operation>> analysedByCategoryId;

  final List<Operation> leftOut;

  /// The analysed operations of a category, none if the category has no operation this month.
  List<Operation> analysedOf(int? categoryId) {
    return analysedByCategoryId[categoryId] ?? const [];
  }

  /// Sum of the analysed operations.
  double get analysedTotal {
    return analysedByCategoryId.values.fold<double>(
      0,
      (total, operationsOfCategory) => total + _sumOf(operationsOfCategory),
    );
  }

  /// Whether the operation is levied during the financial month: from its first day to the start of the next one.
  static bool _isDuring(Operation operation, FinancialDate financialMonth) {
    return !operation.levyDate.isBefore(financialMonth.startDate) &&
        operation.levyDate.isBefore(financialMonth.nextStartDate);
  }
}

/*=========*/
/* HELPERS */
/*=========*/
/// Sum of the amounts of the operations.
double _sumOf(Iterable<Operation> operations) {
  return operations.fold<double>(
    0,
    (total, operation) => total + operation.amount,
  );
}

/// Gathers the operations that share the same key, in the order of the operations.
Map<KeyT, List<Operation>> _groupBy<KeyT>(
  Iterable<Operation> operations,
  KeyT Function(Operation operation) keyOf,
) {
  final operationsByKey = <KeyT, List<Operation>>{};

  for (final operation in operations) {
    operationsByKey.putIfAbsent(keyOf(operation), () => []).add(operation);
  }

  return operationsByKey;
}

/// Orders two amounts of a same flow from the largest to the smallest, whatever their sign.
int _compareLargestFirst(double firstAmount, double secondAmount) {
  return secondAmount.abs().compareTo(firstAmount.abs());
}

/// Share of [total] that [amount] takes, between 0 and 1 when both belong to the same flow.
/// Nothing can take a share of an empty total: its shares are 0.
double _shareBetween(double amount, double total) {
  if (total == 0) {
    return 0;
  }

  return amount / total;
}

/// Change from [previousAmount] to [amount], as a ratio: 0.12 for 12 % more, for the expenses
/// as for the incomes. Null when there is nothing to compare with.
double? _changeBetween(double amount, double previousAmount) {
  if (previousAmount == 0) {
    return null;
  }

  return (amount - previousAmount) / previousAmount;
}
