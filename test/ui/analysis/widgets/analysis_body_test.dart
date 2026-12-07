import 'package:econoris_app/config/app_config.dart';
import 'package:econoris_app/domain/models/categories/category_catalog.dart';
import 'package:econoris_app/domain/models/operations/operation.dart';
import 'package:econoris_app/ui/analysis/widgets/analysis_body.dart';
import 'package:econoris_app/ui/core/ui/categories/view_models/category_viewmodel.dart';
import 'package:econoris_app/ui/operations/view_models/loaded_operations.dart';
import 'package:econoris_app/ui/operations/view_models/operation_viewmodel.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../category_test_catalog.dart';
import '../analysis_test_operations.dart';

/// Gives the test categories without calling the API.
class _TestCategoryViewModel extends CategoryViewModel {
  @override
  Future<CategoryCatalog> build() async => buildTestCategoryCatalog();
}

/// Gives every operation of the test, without calling the API.
class _TestOperationViewModel extends OperationViewModel {
  _TestOperationViewModel(this._operations);

  final List<Operation> _operations;

  @override
  Future<LoadedOperations> build() async {
    return LoadedOperations(
      operations: _operations,
      loadedSince: DateTime(2024, 3, 1),
      oldestOperationDate: DateTime(2024, 3, 12),
    );
  }
}

void main() {
  setUpAll(() {
    /* Written after every amount: the application reads it from its configuration at start */
    AppConfig.currency = '€';
  });

  final List<Operation> monthOperations = [
    buildOperation(amount: -500, categoryId: rent.id, label: 'Loyer du mois'),
    buildOperation(amount: -50, categoryId: water.id, label: 'Facture d\'eau'),
    buildOperation(amount: -60, categoryId: fuel.id, label: 'Plein d\'essence'),
    buildOperation(
      amount: -300,
      categoryId: savingsAccounts.id,
      label: 'Virement sur le livret',
    ),
    buildOperation(amount: 2000, categoryId: salary.id, label: 'Paie'),
    buildOperation(
      amount: -400,
      categoryId: rent.id,
      levyDate: dayOfMonth(-1, 1),
      label: 'Loyer du mois précédent',
    ),
  ];

  /// Shows the analysis of [operations] on a screen a little wider than a phone:
  /// the font of the tests draws every letter as a square, much wider than the letters of the application,
  /// and the month of the month card or the days of the operations would not fit on a phone width.
  Future<void> pumpAnalysisBody(
    WidgetTester tester,
    List<Operation> operations,
  ) async {
    tester.view.physicalSize = const Size(520, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          categoryViewModelProvider.overrideWith(_TestCategoryViewModel.new),
          operationViewModelProvider.overrideWith(
            () => _TestOperationViewModel(operations),
          ),
        ],
        child: MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(child: AnalysisBody(onRetry: () {})),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets(
    'lists the expenses of the month by category, the largest first',
    (tester) async {
      await pumpAnalysisBody(tester, monthOperations);

      expect(find.text('Dépenses par catégorie'), findsOneWidget);
      expect(find.text('-610.00 €'), findsOneWidget);
      expect(find.text('-550.00 €'), findsOneWidget);
      expect(
        tester.getTopLeft(find.text('Logement')).dy,
        lessThan(tester.getTopLeft(find.text('Transports')).dy),
      );

      /* The savings are left out, and the card says how much */
      expect(find.text('Épargne'), findsNothing);
      expect(find.textContaining('Hors épargne'), findsOneWidget);
      expect(find.textContaining('-300.00 €'), findsOneWidget);
    },
  );

  testWidgets('compares each category with the previous month', (tester) async {
    await pumpAnalysisBody(tester, monthOperations);

    expect(find.text('Mois précédent : -400.00 €'), findsOneWidget);
    expect(find.text('+38 % vs mois précédent'), findsOneWidget);
    expect(find.text('Nouveau ce mois-ci'), findsOneWidget);
  });

  testWidgets('shows a tapped slice in the center of the donut', (
    tester,
  ) async {
    await pumpAnalysisBody(tester, monthOperations);

    /* Housing takes 90 % of the donut, which starts at the top: the left of the ring is housing */
    final donutCenter = tester.getCenter(find.byType(PieChart));
    await tester.tapAt(donutCenter + const Offset(-85, 0));
    await tester.pumpAndSettle();

    expect(find.text('Total des dépenses'), findsNothing);
    expect(find.text('Logement'), findsNWidgets(2));
  });

  testWidgets('shows the incomes once the user switches to them', (
    tester,
  ) async {
    await pumpAnalysisBody(tester, monthOperations);

    await tester.tap(find.text('Revenus'));
    await tester.pumpAndSettle();

    expect(find.text('Revenus par catégorie'), findsOneWidget);
    expect(find.text('Salaire'), findsOneWidget);
    expect(find.text('Logement'), findsNothing);
  });

  testWidgets('opens the sub-categories and the operations of a category', (
    tester,
  ) async {
    await pumpAnalysisBody(tester, monthOperations);

    await tester.ensureVisible(find.text('Logement'));
    await tester.tap(find.text('Logement'));
    await tester.pumpAndSettle();

    expect(find.text('Sous-catégories'), findsOneWidget);
    expect(find.text('Loyer'), findsOneWidget);
    expect(find.text('Eau'), findsOneWidget);
    expect(find.text('Loyer du mois'), findsOneWidget);
    expect(find.text('Facture d\'eau'), findsOneWidget);
    expect(find.text('Plein d\'essence'), findsNothing);
  });

  testWidgets('tells when the month has no expense', (tester) async {
    await pumpAnalysisBody(tester, [
      buildOperation(amount: 2000, categoryId: salary.id),
    ]);

    expect(find.text('Aucune dépense ce mois-ci'), findsOneWidget);
    expect(find.text('Détail par catégorie'), findsNothing);
  });
}
