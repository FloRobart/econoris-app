import 'package:econoris_app/config/constantes.dart';
import 'package:econoris_app/domain/models/categories/category.dart';
import 'package:econoris_app/domain/models/categories/category_catalog.dart';
import 'package:econoris_app/domain/models/operations/operation.dart';
import 'package:econoris_app/ui/analysis/view_models/operation_totals.dart';
import 'package:econoris_app/ui/core/ui/utils/operation_sort.dart';

/// The groups of categories whose operations build the patrimony, in display order.
enum WealthGroup {
  savings(Constantes.savingsCategoryCode),
  investments(Constantes.investmentCategoryCode),
  loansToRelatives(Constantes.loansToRelativesCategoryCode);

  const WealthGroup(this.categoryCode);

  /// Code of the category of the group: its sub-categories belong to the group too.
  final String categoryCode;

  /// The group of the category, or null when the category builds no patrimony.
  static WealthGroup? of(Category category, CategoryCatalog categoryCatalog) {
    return values
        .where(
          (group) =>
              categoryCatalog.belongsToAny(category.id, {group.categoryCode}),
        )
        .firstOrNull;
  }
}

/// The money of one category of the patrimony: what the user put in, minus what the user took back out.
///
/// An operation that takes money out of the account puts it in the category: a transfer to a savings account,
/// a purchase of shares, a loan to a relative. An operation that brings money back to the account takes it out.
class WealthCategoryBalance {
  WealthCategoryBalance({
    required this.category,
    required this.group,
    required List<Operation> operations,
  }) : operations = List.unmodifiable(
         <Operation>[...operations]..sort(operationSort),
       ),
       depositedAmount = -sumOfAmounts(
         operations.where((operation) => operation.amount < 0),
       ),
       withdrawnAmount = sumOfAmounts(
         operations.where((operation) => operation.amount > 0),
       );

  /// The category of the operations: a sub-category, or the category of the group itself.
  final Category category;

  final WealthGroup group;

  /// The operations up to today, the most recent first.
  final List<Operation> operations;

  /// Money put in the category.
  final double depositedAmount;

  /// Money taken back out of the category.
  final double withdrawnAmount;

  /// Money left in the category. It is negative when more money was taken out than put in since the first
  /// operation: a savings account can hold money from before the first operation of the user.
  double get balance => depositedAmount - withdrawnAmount;

  /// Day of the first operation of the category.
  DateTime get firstOperationDate => operations.last.levyDate;
}

/// The money of one group of the patrimony, split by category.
class WealthGroupBalance {
  WealthGroupBalance({required this.group, required this.categoryBalances})
    : balance = categoryBalances.fold<double>(
        0,
        (total, categoryBalance) => total + categoryBalance.balance,
      );

  final WealthGroup group;

  /// The categories of the group, the largest balance first.
  final List<WealthCategoryBalance> categoryBalances;

  /// Money left in the group.
  final double balance;
}

/// The patrimony at the end of a calendar month.
class WealthMonth {
  const WealthMonth({
    required this.month,
    required this.groupBalances,
    required this.netDeposit,
  });

  /// First day of the month.
  final DateTime month;

  /// Money left in each group at the end of the month, or today for the current month.
  /// A group whose first operation is later has no balance yet.
  final Map<WealthGroup, double> groupBalances;

  /// Money put in during the month, minus the money taken back out.
  final double netDeposit;

  /// Money left in [group].
  double balanceOf(WealthGroup group) => groupBalances[group] ?? 0;

  /// Money left in every group.
  double get total {
    return groupBalances.values.fold<double>(
      0,
      (total, balance) => total + balance,
    );
  }
}
