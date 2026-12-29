import 'dart:async';

import 'package:econoris_app/data/repositories/operations/operation_repository.dart';
import 'package:econoris_app/data/services/auth/auth_manager.dart';
import 'package:econoris_app/domain/models/categories/category.dart';
import 'package:econoris_app/domain/models/categories/category_catalog.dart';
import 'package:econoris_app/domain/models/operations/create/operation_create.dart';
import 'package:econoris_app/domain/models/operations/operation.dart';
import 'package:econoris_app/ui/core/ui/categories/view_models/category_viewmodel.dart';
import 'package:econoris_app/ui/core/ui/operations/view_models/financial_month_search_window.dart';
import 'package:econoris_app/ui/core/ui/operations/view_models/operation_stats_viewmodel.dart';
import 'package:econoris_app/ui/operations/view_models/loaded_operations.dart';
import 'package:econoris_app/ui/operations/view_models/month_change_card_viewmodel.dart';
import 'package:econoris_app/ui/operations/view_models/operation_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

/// A period of levy days asked to the API.
typedef _RequestedPeriod = ({DateTime? startDate, DateTime? endDate});

const int _salaryCategoryId = 7;

/// Gives no operation without calling the API, except [savedOperations], and keeps every period asked.
class _FakeOperationRepository implements OperationRepository {
  _FakeOperationRepository({required this.oldestOperationDate});

  final DateTime? oldestOperationDate;
  final List<_RequestedPeriod> requestedPeriods = [];

  /// The operations of the most recent page.
  List<Operation> savedOperations = [];

  /// The operations of the subscriptions that the server creates with a salary.
  List<Operation> operationsCreatedWithSalary = [];

  /// Fails every loading.
  bool failsToLoad = false;

  /// Fails the loading of the older pages.
  bool failsToLoadOlderPages = false;

  /// Keeps the older pages loading until it is completed.
  Completer<List<Operation>>? pendingOlderPages;

  @override
  Future<List<Operation>> getOperations({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    requestedPeriods.add((startDate: startDate, endDate: endDate));
    if (failsToLoad) throw Exception('No network');

    /* Only the older pages have an end: the first page holds every upcoming operation */
    final isOlderPage = endDate != null;
    if (isOlderPage && failsToLoadOlderPages) throw Exception('No network');
    if (isOlderPage && pendingOlderPages != null) {
      return pendingOlderPages!.future;
    }

    return isOlderPage ? [] : [...savedOperations];
  }

  @override
  Future<DateTime?> getOldestOperationDate() async => oldestOperationDate;

  @override
  Future<Operation> addOperation(OperationCreate body) async {
    final createdOperation = _buildOperation(
      id: 1,
      amount: body.amount,
      categoryId: body.categoryId,
    );
    savedOperations = [createdOperation, ...operationsCreatedWithSalary];

    return createdOperation;
  }

  @override
  Future<Operation> updateOperation(int id, Operation body) =>
      throw UnimplementedError();

  @override
  Future<Operation> deleteOperation(int id) => throw UnimplementedError();
}

/// A user already logged in, without reading the stored token.
class _LoggedInAuthManager extends AuthManager {
  @override
  AuthStatus build() => AuthStatus.authenticated;
}

/// Only the category of the salaries, without calling the API.
class _TestCategoryViewModel extends CategoryViewModel {
  @override
  Future<CategoryCatalog> build() async => CategoryCatalog(const [
    Category(
      id: _salaryCategoryId,
      code: 'income_salary',
      label: 'Salaire',
      parentId: null,
    ),
  ]);
}

/// An operation of today.
Operation _buildOperation({
  required int id,
  required double amount,
  required int categoryId,
}) {
  final today = DateTime.now();

  return Operation(
    id: id,
    levyDate: today,
    label: 'Opération',
    amount: amount,
    categoryId: categoryId,
    source: null,
    destination: null,
    costs: 0,
    isValidate: true,
    userId: 42,
    subscriptionId: null,
    createdAt: today,
    updatedAt: today,
    isSelected: true,
  );
}

void main() {
  /// Starts the view model with the operations of [repository], watched like by the screens.
  ProviderContainer startViewModel(_FakeOperationRepository repository) {
    final container = ProviderContainer.test(
      overrides: [
        authNotifierProvider.overrideWith(_LoggedInAuthManager.new),
        categoryViewModelProvider.overrideWith(_TestCategoryViewModel.new),
        operationRepositoryProvider.overrideWithValue(repository),
      ],
    );
    container.listen(operationViewModelProvider, (_, _) {});

    return container;
  }

  /// Lets the loadings started when the month changes finish.
  Future<void> waitForTheLoadings() {
    return Future<void>.delayed(const Duration(milliseconds: 10));
  }

  /// Goes back [monthsCount] months on the month change card.
  void goBackMonths(ProviderContainer container, int monthsCount) {
    final monthChangeCard = container.read(
      monthChangeCardViewModelProvider.notifier,
    );
    for (var month = 0; month < monthsCount; month++) {
      monthChangeCard.previousMonth();
    }
  }

  test(
    'loads the most recent months and every upcoming operation at start',
    () async {
      final repository = _FakeOperationRepository(
        oldestOperationDate: DateTime(2024, 3, 12),
      );
      final container = startViewModel(repository);

      final loadedOperations = await container.read(
        operationViewModelProvider.future,
      );

      /* In the first days of a month, the month before the current one, which the analysis compares it with,
         starts before the first page: the first loading then goes one page further back */
      final firstLoadedPageStartDate = LoadedOperations.pageStartDateHolding(
        FinancialMonthSearchWindow(-1).start,
        latestPageStartDate: LoadedOperations.firstPageStartDate(
          DateTime.now(),
        ),
      );
      expect(repository.requestedPeriods, [
        (startDate: firstLoadedPageStartDate, endDate: null),
      ]);
      expect(loadedOperations.loadedSince, firstLoadedPageStartDate);
      expect(loadedOperations.hasOlderOperations, isTrue);
    },
  );

  test('loads the page before the loaded operations on demand', () async {
    final repository = _FakeOperationRepository(
      oldestOperationDate: DateTime(2024, 3, 12),
    );
    final container = startViewModel(repository);
    final firstOperations = await container.read(
      operationViewModelProvider.future,
    );

    await container
        .read(operationViewModelProvider.notifier)
        .loadOlderOperations();

    expect(repository.requestedPeriods.last, (
      startDate: firstOperations.previousPageStartDate,
      endDate: firstOperations.previousPageEndDate,
    ));
    expect(
      container.read(operationViewModelProvider).value!.loadedSince,
      firstOperations.previousPageStartDate,
    );
  });

  test('asks for nothing older than the oldest operation', () async {
    final repository = _FakeOperationRepository(
      oldestOperationDate: DateTime.now(),
    );
    final container = startViewModel(repository);
    await container.read(operationViewModelProvider.future);

    await container
        .read(operationViewModelProvider.notifier)
        .loadOlderOperations();
    goBackMonths(container, 6);
    await waitForTheLoadings();

    expect(repository.requestedPeriods, hasLength(1));
  });

  test('loads, without gap, the operations of an older month the user goes back to', () async {
    final repository = _FakeOperationRepository(
      oldestOperationDate: DateTime(2024, 3, 12),
    );
    final container = startViewModel(repository);
    await container.read(operationViewModelProvider.future);

    goBackMonths(container, 5);
    await waitForTheLoadings();

    final loadedOperations = container.read(operationViewModelProvider).value!;
    expect(
      loadedOperations.isLoadedSince(FinancialMonthSearchWindow(-5).start),
      isTrue,
    );

    /* Each older page ends the day before the page loaded just before it */
    final requestedPeriods = repository.requestedPeriods;
    for (var index = 1; index < requestedPeriods.length; index++) {
      final newerPageStartDate = requestedPeriods[index - 1].startDate!;
      expect(
        requestedPeriods[index].endDate,
        DateTime(
          newerPageStartDate.year,
          newerPageStartDate.month,
          newerPageStartDate.day - 1,
        ),
      );
    }
  });

  test('loads the month before the one the user goes back to, which the analysis compares it with', () async {
    final repository = _FakeOperationRepository(
      oldestOperationDate: DateTime(2024, 3, 12),
    );
    final container = startViewModel(repository);
    await container.read(operationViewModelProvider.future);

    goBackMonths(container, 4);
    await waitForTheLoadings();

    final loadedOperations = container.read(operationViewModelProvider).value!;
    expect(
      loadedOperations.isLoadedSince(FinancialMonthSearchWindow(-5).start),
      isTrue,
    );
  });

  test(
    'shows the statistics of an older month once its operations are loaded',
    () async {
      final repository = _FakeOperationRepository(
        oldestOperationDate: DateTime(2024, 3, 12),
      );
      final container = startViewModel(repository);
      await container.read(operationViewModelProvider.future);
      repository.pendingOlderPages = Completer<List<Operation>>();

      goBackMonths(container, 3);
      await waitForTheLoadings();
      expect(container.read(operationStatsProvider).isLoading, isTrue);

      repository.pendingOlderPages!.complete([]);
      await waitForTheLoadings();
      expect(container.read(operationStatsProvider).hasValue, isTrue);
    },
  );

  test(
    'keeps the loaded operations and tells the failure of an older page',
    () async {
      final repository = _FakeOperationRepository(
        oldestOperationDate: DateTime(2024, 3, 12),
      );
      final container = startViewModel(repository);
      final firstOperations = await container.read(
        operationViewModelProvider.future,
      );
      repository.failsToLoadOlderPages = true;

      await container
          .read(operationViewModelProvider.notifier)
          .loadOlderOperations();

      final loadedOperations = container
          .read(operationViewModelProvider)
          .value!;
      expect(
        loadedOperations.olderOperationsLoading,
        OlderOperationsLoading.failed,
      );
      expect(loadedOperations.loadedSince, firstOperations.loadedSince);
    },
  );

  test('loads the whole history at once for the patrimony', () async {
    final repository = _FakeOperationRepository(
      oldestOperationDate: DateTime(2024, 3, 12),
    );
    final container = startViewModel(repository);
    final firstOperations = await container.read(
      operationViewModelProvider.future,
    );

    await container
        .read(operationViewModelProvider.notifier)
        .loadWholeHistory();

    expect(repository.requestedPeriods, hasLength(2));
    expect(repository.requestedPeriods.last, (
      startDate: LoadedOperations.pageStartDateHolding(
        DateTime(2024, 3, 12),
        latestPageStartDate: firstOperations.loadedSince,
      ),
      endDate: firstOperations.previousPageEndDate,
    ));
    expect(
      container.read(operationViewModelProvider).value!.isWholeHistoryLoaded,
      isTrue,
    );
  });

  test(
    'waits for the first operations before loading the whole history',
    () async {
      final repository = _FakeOperationRepository(
        oldestOperationDate: DateTime(2024, 3, 12),
      );
      final container = startViewModel(repository);

      await container
          .read(operationViewModelProvider.notifier)
          .loadWholeHistory();

      expect(
        container.read(operationViewModelProvider).value!.isWholeHistoryLoaded,
        isTrue,
      );
    },
  );

  test(
    'loads the whole history once the loading in progress is over',
    () async {
      final repository = _FakeOperationRepository(
        oldestOperationDate: DateTime(2024, 3, 12),
      );
      final container = startViewModel(repository);
      await container.read(operationViewModelProvider.future);
      final operationViewModel = container.read(
        operationViewModelProvider.notifier,
      );

      repository.pendingOlderPages = Completer<List<Operation>>();
      final olderPageLoading = operationViewModel.loadOlderOperations();
      await operationViewModel.loadWholeHistory();
      repository.pendingOlderPages!.complete([]);
      await olderPageLoading;

      expect(
        container.read(operationViewModelProvider).value!.isWholeHistoryLoaded,
        isTrue,
      );
    },
  );

  test(
    'loads the whole history again after a refresh, once it is needed',
    () async {
      final repository = _FakeOperationRepository(
        oldestOperationDate: DateTime(2024, 3, 12),
      );
      final container = startViewModel(repository);
      await container.read(operationViewModelProvider.future);
      final operationViewModel = container.read(
        operationViewModelProvider.notifier,
      );

      await operationViewModel.loadWholeHistory();
      await operationViewModel.refresh();

      expect(
        container.read(operationViewModelProvider).value!.isWholeHistoryLoaded,
        isTrue,
      );
    },
  );

  group('adding an operation', () {
    final subscriptionOperation = _buildOperation(
      id: 2,
      amount: -13.49,
      categoryId: 49,
    );

    /// Adds an operation of [amount] in the category [categoryId], then gives the ids of the operations shown.
    Future<List<int>> addOperation(
      _FakeOperationRepository repository, {
      required double amount,
      required int categoryId,
      bool failsToReload = false,
    }) async {
      final container = startViewModel(repository);
      await container.read(categoryViewModelProvider.future);
      await container.read(operationViewModelProvider.future);
      repository.failsToLoad = failsToReload;

      await container
          .read(operationViewModelProvider.notifier)
          .addOperation(
            OperationCreate(
              levyDate: DateTime.now(),
              label: 'Opération',
              amount: amount,
              categoryId: categoryId,
            ),
          );

      return container
          .read(operationViewModelProvider)
          .value!
          .operations
          .map((operation) => operation.id)
          .toList();
    }

    test(
      'shows the operations of the subscriptions created with a salary',
      () async {
        final repository = _FakeOperationRepository(oldestOperationDate: null)
          ..operationsCreatedWithSalary = [subscriptionOperation];

        final shownIds = await addOperation(
          repository,
          amount: 2000,
          categoryId: _salaryCategoryId,
        );

        expect(shownIds, unorderedEquals([1, 2]));
      },
    );

    test('does not load the operations again for an expense', () async {
      final repository = _FakeOperationRepository(oldestOperationDate: null);

      final shownIds = await addOperation(
        repository,
        amount: -10,
        categoryId: 49,
      );

      expect(shownIds, [1]);
      expect(repository.requestedPeriods, hasLength(1));
    });

    test('keeps the salary on the screen when the loading fails', () async {
      final repository = _FakeOperationRepository(oldestOperationDate: null);

      final shownIds = await addOperation(
        repository,
        amount: 2000,
        categoryId: _salaryCategoryId,
        failsToReload: true,
      );

      expect(shownIds, [1]);
    });
  });
}
