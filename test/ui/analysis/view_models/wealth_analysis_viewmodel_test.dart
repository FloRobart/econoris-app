import 'package:econoris_app/domain/models/categories/category_catalog.dart';
import 'package:econoris_app/ui/analysis/view_models/wealth_analysis_viewmodel.dart';
import 'package:econoris_app/ui/core/ui/categories/view_models/category_viewmodel.dart';
import 'package:econoris_app/ui/operations/view_models/loaded_operations.dart';
import 'package:econoris_app/ui/operations/view_models/operation_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../category_test_catalog.dart';
import '../analysis_test_operations.dart';
import '../wealth_test_catalog.dart';

/// Gives the categories of the patrimony without calling the API.
class _TestCategoryViewModel extends CategoryViewModel {
  @override
  Future<CategoryCatalog> build() async => buildWealthTestCategoryCatalog();
}

/// Gives the loaded operations of the test, without calling the API.
class _TestOperationViewModel extends OperationViewModel {
  _TestOperationViewModel(this._loadedOperations);

  final LoadedOperations _loadedOperations;

  @override
  Future<LoadedOperations> build() async => _loadedOperations;
}

void main() {
  /// Starts the analysis of the patrimony of [loadedOperations], once the operations and the categories are given.
  Future<ProviderContainer> startWealthAnalysis(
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

  /// Operations loaded from today only, while the user has older ones.
  LoadedOperations loadedFromTodayOnly(
    OlderOperationsLoading olderOperationsLoading,
  ) {
    return LoadedOperations(
      operations: [
        buildOperation(amount: -300, categoryId: savingsAccounts.id),
      ],
      loadedSince: DateTime.now(),
      oldestOperationDate: DateTime(2024, 3, 12),
      olderOperationsLoading: olderOperationsLoading,
    );
  }

  test('rebuilds the patrimony once the whole history is loaded', () async {
    final container = await startWealthAnalysis(
      LoadedOperations(
        operations: [
          buildOperation(amount: -300, categoryId: savingsAccounts.id),
          buildOperation(amount: -800, categoryId: rent.id),
        ],
        loadedSince: DateTime(2024, 3, 1),
        oldestOperationDate: DateTime(2024, 3, 12),
      ),
    );

    expect(container.read(wealthAnalysisProvider).value?.total, 300);
  });

  test('waits for the whole history', () async {
    final container = await startWealthAnalysis(
      loadedFromTodayOnly(OlderOperationsLoading.inProgress),
    );

    expect(container.read(wealthAnalysisProvider).isLoading, isTrue);
  });

  test('fails when the older operations could not be loaded', () async {
    final container = await startWealthAnalysis(
      loadedFromTodayOnly(OlderOperationsLoading.failed),
    );

    expect(container.read(wealthAnalysisProvider).hasError, isTrue);
  });
}
