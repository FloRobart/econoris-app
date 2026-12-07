import 'package:econoris_app/ui/analysis/view_models/analyse_once_loaded.dart';
import 'package:econoris_app/ui/analysis/view_models/wealth_analysis.dart';
import 'package:econoris_app/ui/core/ui/categories/view_models/category_viewmodel.dart';
import 'package:econoris_app/ui/operations/view_models/operation_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The patrimony rebuilt from the whole history of the operations, as of today.
/// It waits for every operation of the user, which the screen of the patrimony asks for
/// with [OperationViewModel.loadWholeHistory].
final wealthAnalysisProvider = Provider<AsyncValue<WealthAnalysis>>((ref) {
  return analyseOnceLoaded(
    asyncLoadedOperations: ref.watch(operationViewModelProvider),
    asyncCategoryCatalog: ref.watch(categoryViewModelProvider),
    areNeededOperationsLoaded: (loadedOperations) =>
        loadedOperations.isWholeHistoryLoaded,
    analyse: (operations, categoryCatalog) => WealthAnalysis.fromOperations(
      operations: operations,
      categoryCatalog: categoryCatalog,
      today: DateTime.now(),
    ),
  );
});
