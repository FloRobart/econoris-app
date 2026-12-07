import 'package:econoris_app/domain/models/categories/category_catalog.dart';
import 'package:econoris_app/ui/analysis/view_models/category_analysis.dart';
import 'package:econoris_app/ui/analysis/view_models/category_analysis_viewmodel.dart';
import 'package:econoris_app/ui/core/ui/categories/view_models/category_viewmodel.dart';
import 'package:econoris_app/ui/operations/view_models/loaded_operations.dart';
import 'package:econoris_app/ui/operations/view_models/operation_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../category_test_catalog.dart';
import '../analysis_test_operations.dart';

/// Gives the test categories without calling the API.
class _TestCategoryViewModel extends CategoryViewModel {
  @override
  Future<CategoryCatalog> build() async => buildTestCategoryCatalog();
}

/// Gives the loaded operations of the test, without calling the API.
class _TestOperationViewModel extends OperationViewModel {
  _TestOperationViewModel(this._loadedOperations);

  final LoadedOperations _loadedOperations;

  @override
  Future<LoadedOperations> build() async => _loadedOperations;
}

void main() {
  /// Starts the analysis of [loadedOperations], once the operations and the categories are given.
  Future<ProviderContainer> startAnalysis(
    LoadedOperations loadedOperations,
  ) async {
    final container = ProviderContainer.test(
      overrides: [
        categoryViewModelProvider.overrideWith(_TestCategoryViewModel.new),
        operationViewModelProvider.overrideWith(
          () => _TestOperationViewModel(loadedOperations),
        ),
      ],
    );
    await container.read(operationViewModelProvider.future);
    await container.read(categoryViewModelProvider.future);

    return container;
  }

  /// Operations loaded from today only, while the user has older ones: the month before is missing.
  LoadedOperations loadedFromTodayOnly(
    OlderOperationsLoading olderOperationsLoading,
  ) {
    return LoadedOperations(
      operations: [buildOperation(amount: -500, categoryId: rent.id)],
      loadedSince: DateTime.now(),
      oldestOperationDate: DateTime(2024, 3, 12),
      olderOperationsLoading: olderOperationsLoading,
    );
  }

  test('analyses the month once the month before it is loaded too', () async {
    final container = await startAnalysis(
      LoadedOperations(
        operations: [buildOperation(amount: -500, categoryId: rent.id)],
        loadedSince: DateTime(2024, 3, 1),
        oldestOperationDate: DateTime(2024, 3, 12),
      ),
    );

    final asyncAnalysis = container.read(categoryAnalysisProvider);

    expect(asyncAnalysis.value?.total, -500);
  });

  test(
    'waits for the month before the shown one, which it compares with',
    () async {
      final container = await startAnalysis(
        loadedFromTodayOnly(OlderOperationsLoading.inProgress),
      );

      expect(container.read(categoryAnalysisProvider).isLoading, isTrue);
    },
  );

  test(
    'fails when the month before the shown one could not be loaded',
    () async {
      final container = await startAnalysis(
        loadedFromTodayOnly(OlderOperationsLoading.failed),
      );

      expect(container.read(categoryAnalysisProvider).hasError, isTrue);
    },
  );

  test('analyses the incomes once the user switches to them', () async {
    final container = await startAnalysis(
      LoadedOperations(
        operations: [
          buildOperation(amount: -500, categoryId: rent.id),
          buildOperation(amount: 2000, categoryId: salary.id),
        ],
        loadedSince: DateTime(2024, 3, 1),
        oldestOperationDate: DateTime(2024, 3, 12),
      ),
    );

    container.read(analysisCashFlowProvider.notifier).select(CashFlow.incomes);

    expect(container.read(categoryAnalysisProvider).value?.total, 2000);
  });
}
