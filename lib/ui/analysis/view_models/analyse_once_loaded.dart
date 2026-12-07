import 'package:econoris_app/domain/models/categories/category_catalog.dart';
import 'package:econoris_app/domain/models/operations/operation.dart';
import 'package:econoris_app/ui/operations/view_models/loaded_operations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Builds an analysis with [analyse], once the operations that it needs and the categories are loaded.
///
/// [areNeededOperationsLoaded] tells whether the loaded operations go back far enough for the analysis.
/// Without the categories, every operation would be shown under an unknown category: the analysis waits for them.
/// A failed loading, of the older operations too, is an error, so that the screen tells it and lets the user try again.
AsyncValue<AnalysisT> analyseOnceLoaded<AnalysisT>({
  required AsyncValue<LoadedOperations> asyncLoadedOperations,
  required AsyncValue<CategoryCatalog> asyncCategoryCatalog,
  required bool Function(LoadedOperations loadedOperations)
  areNeededOperationsLoaded,
  required AnalysisT Function(
    List<Operation> operations,
    CategoryCatalog categoryCatalog,
  )
  analyse,
}) {
  final asyncOperations = _neededOperationsOf(
    asyncLoadedOperations,
    areNeededOperationsLoaded,
  );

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
      AsyncData(analyse(operations, categoryCatalog)),
    _ => const AsyncLoading(),
  };
}

/// The loaded operations, once every operation that the analysis needs is loaded.
AsyncValue<List<Operation>> _neededOperationsOf(
  AsyncValue<LoadedOperations> asyncLoadedOperations,
  bool Function(LoadedOperations loadedOperations) areNeededOperationsLoaded,
) {
  return switch (asyncLoadedOperations) {
    AsyncData(value: final loadedOperations) => _operationsOnceLoaded(
      loadedOperations,
      areNeededOperationsLoaded(loadedOperations),
    ),
    AsyncError(:final error, :final stackTrace) => AsyncError(
      error,
      stackTrace,
    ),
    _ => const AsyncLoading(),
  };
}

/// The operations, once the needed ones are loaded: loading until then, unless the older operations
/// could not be loaded.
AsyncValue<List<Operation>> _operationsOnceLoaded(
  LoadedOperations loadedOperations,
  bool areNeededOperationsLoaded,
) {
  if (areNeededOperationsLoaded) {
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
