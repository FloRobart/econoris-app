import 'package:econoris_app/domain/models/operations/operation.dart';
import 'package:econoris_app/ui/analysis/view_models/category_analysis.dart';
import 'package:econoris_app/ui/core/ui/categories/view_models/category_viewmodel.dart';
import 'package:econoris_app/ui/core/ui/operations/view_models/financial_month_search_window.dart';
import 'package:econoris_app/ui/operations/view_models/loaded_operations.dart';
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
  final asyncOperations = _comparedMonthsOperationsOf(
    ref.watch(operationViewModelProvider),
    monthOffset,
  );

  /* Without the categories, every operation would be shown under an unknown category */
  final asyncCategoryCatalog = ref.watch(categoryViewModelProvider);

  return switch ((asyncOperations, asyncCategoryCatalog)) {
    (AsyncError(:final error, :final stackTrace), _) => AsyncError(
      error,
      stackTrace,
    ),
    (_, AsyncError(:final error, :final stackTrace)) => AsyncError(
      error,
      stackTrace,
    ),
    (
      AsyncData(value: final operations),
      AsyncData(value: final categoryCatalog),
    ) =>
      AsyncData(
        CategoryAnalysis.fromOperations(
          operations: operations,
          monthOffset: monthOffset,
          cashFlow: cashFlow,
          categoryCatalog: categoryCatalog,
        ),
      ),
    _ => const AsyncLoading(),
  };
});

/// The loaded operations, once every operation that the shown month and the month before it need is loaded.
AsyncValue<List<Operation>> _comparedMonthsOperationsOf(
  AsyncValue<LoadedOperations> asyncLoadedOperations,
  int monthOffset,
) {
  /* The month before the shown one starts earlier: once it is loaded, the shown month is loaded too */
  final previousMonthWindowStart = FinancialMonthSearchWindow(
    monthOffset - 1,
  ).start;

  return switch (asyncLoadedOperations) {
    AsyncData(value: final loadedOperations) => _operationsOnceLoadedSince(
      previousMonthWindowStart,
      loadedOperations,
    ),
    AsyncError(:final error, :final stackTrace) => AsyncError(
      error,
      stackTrace,
    ),
    _ => const AsyncLoading(),
  };
}

/// The operations, once every operation from [date] is loaded. A failed loading of the older operations
/// is an error, so that the screen tells it and lets the user try again.
AsyncValue<List<Operation>> _operationsOnceLoadedSince(
  DateTime date,
  LoadedOperations loadedOperations,
) {
  if (loadedOperations.isLoadedSince(date)) {
    return AsyncData(loadedOperations.operations);
  }

  if (loadedOperations.olderOperationsLoading ==
      OlderOperationsLoading.failed) {
    return AsyncError(
      Exception('The older operations could not be loaded'),
      StackTrace.current,
    );
  }

  return const AsyncLoading();
}
