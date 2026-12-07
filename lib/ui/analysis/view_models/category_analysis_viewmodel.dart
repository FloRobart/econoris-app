import 'package:econoris_app/ui/analysis/view_models/analyse_once_loaded.dart';
import 'package:econoris_app/ui/analysis/view_models/category_analysis.dart';
import 'package:econoris_app/ui/core/ui/categories/view_models/category_viewmodel.dart';
import 'package:econoris_app/ui/core/ui/operations/view_models/financial_month_search_window.dart';
import 'package:econoris_app/ui/operations/view_models/month_change_card_viewmodel.dart';
import 'package:econoris_app/ui/operations/view_models/operation_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The flow of money that the analysis shows, chosen by the user: the expenses at first.
final analysisCashFlowProvider =
    NotifierProvider<AnalysisCashFlowViewModel, CashFlow>(
      AnalysisCashFlowViewModel.new,
    );

/// ViewModel of the switch between the expenses and the incomes of the analysis.
class AnalysisCashFlowViewModel extends Notifier<CashFlow> {
  @override
  CashFlow build() => CashFlow.expenses;

  void select(CashFlow cashFlow) {
    state = cashFlow;
  }
}

/// The analysis by category of the financial month shown by the month change card,
/// compared with the month before it.
final categoryAnalysisProvider = Provider<AsyncValue<CategoryAnalysis>>((ref) {
  final monthOffset = ref.watch(
    monthChangeCardViewModelProvider.select((state) => state.monthOffset),
  );
  final cashFlow = ref.watch(analysisCashFlowProvider);

  /* The month before the shown one starts earlier: once it is loaded, the shown month is loaded too */
  final previousMonthWindowStart = FinancialMonthSearchWindow(monthOffset - 1)
      .start;

  return analyseOnceLoaded(
    asyncLoadedOperations: ref.watch(operationViewModelProvider),
    asyncCategoryCatalog: ref.watch(categoryViewModelProvider),
    areNeededOperationsLoaded: (loadedOperations) =>
        loadedOperations.isLoadedSince(previousMonthWindowStart),
    analyse: (operations, categoryCatalog) => CategoryAnalysis.fromOperations(
      operations: operations,
      monthOffset: monthOffset,
      cashFlow: cashFlow,
      categoryCatalog: categoryCatalog,
    ),
  );
});
