import 'package:econoris_app/config/app_config.dart';
import 'package:econoris_app/domain/models/categories/category_catalog.dart';
import 'package:econoris_app/domain/models/operations/operation.dart';
import 'package:econoris_app/ui/analysis/widgets/analysis_body.dart';
import 'package:econoris_app/ui/analysis/widgets/wealth_evolution_chart.dart';
import 'package:econoris_app/ui/analysis/widgets/wealth_tab.dart';
import 'package:econoris_app/ui/core/ui/categories/view_models/category_viewmodel.dart';
import 'package:econoris_app/ui/operations/view_models/loaded_operations.dart';
import 'package:econoris_app/ui/operations/view_models/operation_viewmodel.dart';
import 'package:flutter/material.dart';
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

/// Gives the loaded operations of the test without calling the API, and counts the loadings of the whole history.
class _TestOperationViewModel extends OperationViewModel {
  _TestOperationViewModel(this._loadedOperations);

  final LoadedOperations _loadedOperations;

  int wholeHistoryLoadingsCount = 0;

  @override
  Future<LoadedOperations> build() async => _loadedOperations;

  @override
  Future<void> loadWholeHistory() async {
    wholeHistoryLoadingsCount++;
  }
}

void main() {
  setUpAll(() {
    /* Written after every amount: the application reads it from its configuration at start */
    AppConfig.currency = '€';
  });

  /* Four months of savings, of investments and of a loan, from three months ago to this month */
  final List<Operation> historyOperations = [
    buildOperation(
      amount: -1000,
      categoryId: savingsAccounts.id,
      levyDate: dayOfMonth(-3, 5),
    ),
    buildOperation(
      amount: -2000,
      categoryId: housingSavings.id,
      levyDate: dayOfMonth(-2, 10),
      label: 'Versement sur le PEL',
    ),
    buildOperation(
      amount: -1500,
      categoryId: stocks.id,
      levyDate: dayOfMonth(-2, 3),
    ),
    buildOperation(
      amount: -500,
      categoryId: savingsAccounts.id,
      levyDate: dayOfMonth(-1, 5),
    ),
    buildOperation(
      amount: -400,
      categoryId: loansToRelatives.id,
      levyDate: dayOfMonth(-1, 15),
    ),
    buildOperation(
      amount: 25,
      categoryId: investmentIncome.id,
      levyDate: dayOfMonth(-1, 20),
      label: 'Intérêts du livret',
    ),
    buildOperation(amount: 200, categoryId: savingsAccounts.id),
    buildOperation(amount: 100, categoryId: loansToRelatives.id),
    buildOperation(
      amount: 30,
      categoryId: investmentIncome.id,
      label: 'Dividendes',
    ),
    buildOperation(amount: -800, categoryId: rent.id, label: 'Loyer du mois'),
  ];

  /// The whole history of [operations], loaded since the oldest one.
  LoadedOperations wholeHistoryOf(List<Operation> operations) {
    return LoadedOperations(
      operations: operations,
      loadedSince: DateTime(2024, 3, 1),
      oldestOperationDate: DateTime(2024, 3, 12),
    );
  }

  /// Shows [screen] with the operations of [operationViewModel], on a screen a little wider than a phone:
  /// the font of the tests draws every letter as a square, much wider than the letters of the application.
  Future<void> pumpScreen(
    WidgetTester tester,
    _TestOperationViewModel operationViewModel,
    Widget screen,
  ) async {
    tester.view.physicalSize = const Size(520, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          categoryViewModelProvider.overrideWith(_TestCategoryViewModel.new),
          operationViewModelProvider.overrideWith(() => operationViewModel),
        ],
        child: MaterialApp(
          home: Scaffold(body: SingleChildScrollView(child: screen)),
        ),
      ),
    );
  }

  /// Shows the tab of the patrimony of [operations], once rebuilt.
  Future<_TestOperationViewModel> pumpWealthTab(
    WidgetTester tester,
    List<Operation> operations,
  ) async {
    final operationViewModel = _TestOperationViewModel(
      wholeHistoryOf(operations),
    );
    await pumpScreen(tester, operationViewModel, WealthTab(onRetry: () {}));
    await tester.pumpAndSettle();

    return operationViewModel;
  }

  testWidgets('opens the patrimony from the tabs of the analysis', (
    tester,
  ) async {
    final operationViewModel = _TestOperationViewModel(
      wholeHistoryOf(historyOperations),
    );
    await pumpScreen(tester, operationViewModel, AnalysisBody(onRetry: () {}));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Patrimoine'));
    await tester.pumpAndSettle();

    expect(find.text('Patrimoine reconstitué'), findsOneWidget);
    expect(operationViewModel.wholeHistoryLoadingsCount, 1);
  });

  testWidgets('rebuilds the patrimony from the whole history', (tester) async {
    await pumpWealthTab(tester, historyOperations);

    /* 1300 € on the savings accounts, 2000 € of housing savings, 1500 € of shares, 300 € still lent */
    expect(find.text('5100.00 €'), findsOneWidget);
    expect(find.text('3300.00 € · 65\u00A0%'), findsOneWidget);
    expect(find.text('1500.00 € · 29\u00A0%'), findsOneWidget);
    expect(find.text('300.00 € · 6\u00A0%'), findsOneWidget);
    expect(find.text('Épargne logement'), findsOneWidget);
    expect(find.text('Livrets d\'épargne'), findsOneWidget);
    expect(find.text('Bourse et actions'), findsOneWidget);

    /* The money given back this month comes out of the patrimony */
    expect(find.text('-300.00 € ce mois-ci'), findsOneWidget);

    /* The expenses build no patrimony */
    expect(find.text('Loyer'), findsNothing);
  });

  testWidgets('shows the dividends and the interests out of the patrimony', (
    tester,
  ) async {
    await pumpWealthTab(tester, historyOperations);

    expect(find.text('Intérêts et dividendes'), findsOneWidget);
    expect(find.text('+55.00 €'), findsOneWidget);
    expect(find.text('2 opérations · hors patrimoine'), findsOneWidget);

    await tester.ensureVisible(find.text('Total reçu'));
    await tester.tap(find.text('Total reçu'));
    await tester.pumpAndSettle();

    expect(find.text('Dividendes'), findsOneWidget);
    expect(find.text('Intérêts du livret'), findsOneWidget);
  });

  testWidgets('shows the patrimony at the end of a month tapped in the chart', (
    tester,
  ) async {
    await pumpWealthTab(tester, historyOperations);

    /* The chart goes from four months ago, still empty, to this month: its middle is two months ago */
    final chart = find.byType(WealthEvolutionChart);
    final chartCenter = tester.getCenter(chart);
    final plotLeft = tester.getTopLeft(chart).dx + 52;
    final plotRight = tester.getTopRight(chart).dx;
    await tester.tapAt(Offset((plotLeft + plotRight) / 2, chartCenter.dy));
    await tester.pumpAndSettle();

    /* 1000 € on the savings accounts, 2000 € of housing savings and 1500 € of shares, put in during the month */
    expect(find.text('4500.00 €'), findsOneWidget);
    expect(find.textContaining('+3500.00 € en '), findsOneWidget);

    await tester.tap(find.text('Aujourd\'hui'));
    await tester.pumpAndSettle();

    expect(find.text('5100.00 €'), findsOneWidget);
    expect(find.text('-300.00 € ce mois-ci'), findsOneWidget);
  });

  testWidgets('opens the money and the operations of a category', (
    tester,
  ) async {
    await pumpWealthTab(tester, historyOperations);

    await tester.ensureVisible(find.text('Épargne logement'));
    await tester.tap(find.text('Épargne logement'));
    await tester.pumpAndSettle();

    expect(find.text('2000.00 € · 39\u00A0% du patrimoine'), findsOneWidget);
    expect(find.text('Versé : 2000.00 € · Retiré : 0.00 €'), findsOneWidget);
    expect(find.text('Versement sur le PEL'), findsOneWidget);
  });

  testWidgets('tells when no operation builds a patrimony', (tester) async {
    await pumpWealthTab(tester, [
      buildOperation(amount: -800, categoryId: rent.id),
      buildOperation(amount: 2000, categoryId: salary.id),
    ]);

    expect(
      find.text(
        'Aucune opération d\'épargne, d\'investissement ou de prêt à un proche pour l\'instant.',
      ),
      findsOneWidget,
    );
    expect(find.text('Patrimoine reconstitué'), findsNothing);
    expect(find.text('Intérêts et dividendes'), findsNothing);
  });

  testWidgets('waits for the whole history', (tester) async {
    final operationViewModel = _TestOperationViewModel(
      LoadedOperations(
        operations: historyOperations,
        loadedSince: dayOfMonth(0, 1),
        oldestOperationDate: DateTime(2024, 3, 12),
        olderOperationsLoading: OlderOperationsLoading.inProgress,
      ),
    );
    await pumpScreen(tester, operationViewModel, WealthTab(onRetry: () {}));

    /* The loading turns forever: the test lets the first operations come, without waiting for the end */
    await tester.pump();
    await tester.pump();

    expect(operationViewModel.wholeHistoryLoadingsCount, 1);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Patrimoine reconstitué'), findsNothing);
  });
}
