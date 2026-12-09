import 'package:econoris_app/domain/models/categories/category_catalog.dart';
import 'package:econoris_app/domain/models/notifications/month_end_summary.dart';
import 'package:econoris_app/domain/models/operations/operation.dart';
import 'package:econoris_app/ui/core/ui/operations/view_models/operation_stats_viewmodel.dart';

/* The current financial month, as in the statistics of the home screen */
const int _currentMonthOffset = 0;

/// The current financial month, computed like the statistics of the home screen: the notification
/// of its end gives the same money left to spend as the screen.
///
/// [operations] must hold every operation from the start of the previous calendar month.
MonthEndSummary buildCurrentMonthEndSummary(
  List<Operation> operations,
  CategoryCatalog categoryCatalog,
) {
  final financialDate = FinancialDate(
    operations,
    _currentMonthOffset,
    categoryCatalog,
  );
  final statistics = OperationStatsViewModel.fromOperations(
    operations,
    _currentMonthOffset,
    categoryCatalog,
  );

  return MonthEndSummary(
    startDate: financialDate.startDate,
    nextStartDate: financialDate.nextStartDate,
    possibleExpenses: statistics.monthlyPossibleExpenses,
    hasIncome: statistics.monthlyPositiveOperationsAmount > 0,
  );
}
