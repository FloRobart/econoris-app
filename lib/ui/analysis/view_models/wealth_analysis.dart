import 'package:econoris_app/config/constantes.dart';
import 'package:econoris_app/domain/models/categories/category.dart';
import 'package:econoris_app/domain/models/categories/category_catalog.dart';
import 'package:econoris_app/domain/models/operations/operation.dart';
import 'package:econoris_app/ui/analysis/view_models/investment_income.dart';
import 'package:econoris_app/ui/analysis/view_models/operation_totals.dart';
import 'package:econoris_app/ui/analysis/view_models/wealth_balances.dart';
import 'package:econoris_app/ui/core/ui/utils/operation_sort.dart';

/// The patrimony that the operations of the user rebuild, as of today: for each category of savings,
/// of investment and of loans to relatives, the money put in minus the money taken back out.
///
/// The operations only show the money that goes through the account: the interests and the gains that stay
/// on the savings and investment accounts, and the money that they held before the first operation, are not counted.
/// The dividends and the interests paid to the account are summed apart: they are an income, out of the patrimony.
class WealthAnalysis {
  const WealthAnalysis({
    required this.groupBalances,
    required this.months,
    required this.investmentIncome,
  });

  /// Rebuilds the patrimony from the operations levied up to [today], included.
  factory WealthAnalysis.fromOperations({
    required List<Operation> operations,
    required CategoryCatalog categoryCatalog,
    required DateTime today,
  }) {
    /* The upcoming operations have not moved any money yet */
    final tomorrow = DateTime(today.year, today.month, today.day + 1);
    final pastOperations = operations
        .where((operation) => operation.levyDate.isBefore(tomorrow))
        .toList();
    final wealthOperations = _wealthOperationsOf(
      pastOperations,
      categoryCatalog,
    );

    return WealthAnalysis(
      groupBalances: _buildGroupBalances(wealthOperations),
      months: _buildMonths(wealthOperations, today),
      investmentIncome: _buildInvestmentIncome(
        pastOperations,
        categoryCatalog,
        today,
      ),
    );
  }

  /// The groups that have operations, in display order.
  final List<WealthGroupBalance> groupBalances;

  /// The patrimony at the end of each calendar month, from the month before the first operation, when it was empty,
  /// to the current month, as of today. Empty when no operation builds a patrimony.
  final List<WealthMonth> months;

  /// The dividends and the interests, or null when none was paid.
  final InvestmentIncome? investmentIncome;

  /// Whether no operation builds a patrimony.
  bool get isEmpty => groupBalances.isEmpty;

  /// Money left in every group, today.
  double get total {
    return groupBalances.fold<double>(
      0,
      (total, groupBalance) => total + groupBalance.balance,
    );
  }

  /// Day of the first operation that builds the patrimony, or null when there is none.
  DateTime? get firstOperationDate {
    final firstOperationDates = _categoryBalances.map(
      (categoryBalance) => categoryBalance.firstOperationDate,
    );
    if (firstOperationDates.isEmpty) {
      return null;
    }

    return firstOperationDates.reduce(
      (first, second) => first.isBefore(second) ? first : second,
    );
  }

  /// Share of the patrimony that a balance takes, between 0 and 1.
  /// The shares are shares of the money held: a balance where more money was taken out than put in holds none.
  double shareOf(double balance) {
    final heldTotal = _categoryBalances
        .map((categoryBalance) => categoryBalance.balance)
        .where((categoryBalance) => categoryBalance > 0)
        .fold<double>(0, (total, heldBalance) => total + heldBalance);

    if (balance <= 0 || heldTotal <= 0) {
      return 0;
    }

    return balance / heldTotal;
  }

  /// Finds the balance of a category, or null when the category has no operation anymore.
  WealthCategoryBalance? findCategoryBalance(int categoryId) {
    return _categoryBalances
        .where((categoryBalance) => categoryBalance.category.id == categoryId)
        .firstOrNull;
  }

  /// The balances of every category, group after group.
  Iterable<WealthCategoryBalance> get _categoryBalances {
    return groupBalances.expand(
      (groupBalance) => groupBalance.categoryBalances,
    );
  }

  /*==========*/
  /* BALANCES */
  /*==========*/
  /// The operations that build the patrimony, with their category and their group.
  /// An operation of an unknown category is left out: nothing tells that it builds a patrimony.
  static List<_WealthOperation> _wealthOperationsOf(
    List<Operation> operations,
    CategoryCatalog categoryCatalog,
  ) {
    final wealthOperations = <_WealthOperation>[];

    for (final operation in operations) {
      final category = categoryCatalog.findById(operation.categoryId);
      if (category == null) {
        continue;
      }

      final group = WealthGroup.of(category, categoryCatalog);
      if (group == null) {
        continue;
      }

      wealthOperations.add((
        operation: operation,
        category: category,
        group: group,
      ));
    }

    return wealthOperations;
  }

  /// Splits the operations by group, then by category.
  static List<WealthGroupBalance> _buildGroupBalances(
    List<_WealthOperation> wealthOperations,
  ) {
    final groupBalances = <WealthGroupBalance>[];

    for (final group in WealthGroup.values) {
      final categoryBalances = _buildCategoryBalances(
        group,
        wealthOperations.where(
          (wealthOperation) => wealthOperation.group == group,
        ),
      );
      if (categoryBalances.isEmpty) {
        continue;
      }

      groupBalances.add(
        WealthGroupBalance(group: group, categoryBalances: categoryBalances),
      );
    }

    return groupBalances;
  }

  /// Totals the operations of a group by category, the largest balance first.
  static List<WealthCategoryBalance> _buildCategoryBalances(
    WealthGroup group,
    Iterable<_WealthOperation> groupOperations,
  ) {
    final operationsByCategoryId = <int, List<_WealthOperation>>{};
    for (final wealthOperation in groupOperations) {
      operationsByCategoryId
          .putIfAbsent(wealthOperation.category.id, () => [])
          .add(wealthOperation);
    }

    final categoryBalances = [
      for (final categoryOperations in operationsByCategoryId.values)
        WealthCategoryBalance(
          category: categoryOperations.first.category,
          group: group,
          operations: [
            for (final wealthOperation in categoryOperations)
              wealthOperation.operation,
          ],
        ),
    ];

    return categoryBalances
      ..sort((first, second) => second.balance.compareTo(first.balance));
  }

  /*========*/
  /* MONTHS */
  /*========*/
  /// The patrimony at the end of each month, from the month before the first operation to the current month.
  static List<WealthMonth> _buildMonths(
    List<_WealthOperation> wealthOperations,
    DateTime today,
  ) {
    if (wealthOperations.isEmpty) {
      return const [];
    }

    final netDepositsByMonth = _netDepositsByMonth(wealthOperations);
    final firstOperationMonth = netDepositsByMonth.keys.reduce(
      (first, second) => first.isBefore(second) ? first : second,
    );
    final currentMonth = _monthOf(today);

    final runningBalances = <WealthGroup, double>{};
    final months = <WealthMonth>[];

    /* The curve starts from an empty patrimony, the month before the first operation */
    var month = DateTime(
      firstOperationMonth.year,
      firstOperationMonth.month - 1,
    );
    while (!month.isAfter(currentMonth)) {
      final monthDeposits =
          netDepositsByMonth[month] ?? const <WealthGroup, double>{};
      monthDeposits.forEach((group, netDeposit) {
        runningBalances.update(
          group,
          (balance) => balance + netDeposit,
          ifAbsent: () => netDeposit,
        );
      });

      months.add(
        WealthMonth(
          month: month,
          groupBalances: Map.unmodifiable(runningBalances),
          netDeposit: monthDeposits.values.fold<double>(
            0,
            (total, netDeposit) => total + netDeposit,
          ),
        ),
      );
      month = DateTime(month.year, month.month + 1);
    }

    return months;
  }

  /// Money put in each group during each month, minus the money taken back out, by first day of the month.
  static Map<DateTime, Map<WealthGroup, double>> _netDepositsByMonth(
    List<_WealthOperation> wealthOperations,
  ) {
    final netDepositsByMonth = <DateTime, Map<WealthGroup, double>>{};

    for (final wealthOperation in wealthOperations) {
      final operation = wealthOperation.operation;
      final monthDeposits = netDepositsByMonth.putIfAbsent(
        _monthOf(operation.levyDate),
        () => {},
      );

      /* Money that leaves the account goes into the patrimony */
      monthDeposits.update(
        wealthOperation.group,
        (netDeposit) => netDeposit - operation.amount,
        ifAbsent: () => -operation.amount,
      );
    }

    return netDepositsByMonth;
  }

  /// First day of the calendar month of [date].
  static DateTime _monthOf(DateTime date) => DateTime(date.year, date.month);

  /*========*/
  /* INCOME */
  /*========*/
  /// The dividends and the interests paid up to today, or null when none was paid.
  static InvestmentIncome? _buildInvestmentIncome(
    List<Operation> pastOperations,
    CategoryCatalog categoryCatalog,
    DateTime today,
  ) {
    final incomeOperations =
        pastOperations
            .where(
              (operation) => categoryCatalog.belongsToAny(
                operation.categoryId,
                {Constantes.investmentIncomeCategoryCode},
              ),
            )
            .toList()
          ..sort(operationSort);
    if (incomeOperations.isEmpty) {
      return null;
    }

    final recentIncomeStart = DateTime(
      today.year,
      today.month - InvestmentIncome.recentMonthsCount,
      today.day,
    );

    return InvestmentIncome(
      operations: List.unmodifiable(incomeOperations),
      totalAmount: sumOfAmounts(incomeOperations),
      recentAmount: sumOfAmounts(
        incomeOperations.where(
          (operation) => operation.levyDate.isAfter(recentIncomeStart),
        ),
      ),
    );
  }
}

/// An operation that builds the patrimony, with its category and the group of its category.
typedef _WealthOperation = ({
  Operation operation,
  Category category,
  WealthGroup group,
});
