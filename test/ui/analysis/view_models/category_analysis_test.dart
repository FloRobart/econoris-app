import 'package:econoris_app/domain/models/categories/category.dart';
import 'package:econoris_app/domain/models/operations/operation.dart';
import 'package:econoris_app/ui/analysis/view_models/category_analysis.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../category_test_catalog.dart';
import '../analysis_test_operations.dart';

void main() {
  CategoryAnalysis analyse(
    List<Operation> operations, {
    CashFlow cashFlow = CashFlow.expenses,
    int monthOffset = 0,
  }) {
    return CategoryAnalysis.fromOperations(
      operations: operations,
      monthOffset: monthOffset,
      cashFlow: cashFlow,
      categoryCatalog: buildTestCategoryCatalog(),
    );
  }

  List<String?> labelsOf(CategoryAnalysis analysis) {
    return analysis.categoryTotals
        .map((categoryTotal) => categoryTotal.category?.label)
        .toList();
  }

  List<double> amountsOf(CategoryAnalysis analysis) {
    return analysis.categoryTotals
        .map((categoryTotal) => categoryTotal.amount)
        .toList();
  }

  group('CategoryAnalysis of the expenses', () {
    test('gathers the expenses by main category, the largest first', () {
      final analysis = analyse([
        buildOperation(amount: -60, categoryId: fuel.id),
        buildOperation(amount: -500, categoryId: rent.id),
        buildOperation(amount: -40, categoryId: vehicleInsurance.id),
        buildOperation(amount: -80, categoryId: electricity.id),
        buildOperation(amount: 2000, categoryId: salary.id),
      ]);

      expect(labelsOf(analysis), ['Logement', 'Transports']);
      expect(amountsOf(analysis), [-580, -100]);
      expect(analysis.total, -680);
      expect(analysis.shareOf(-580), closeTo(580 / 680, 1e-9));
    });

    test(
      'details the sub-categories of a main category, the largest first',
      () {
        final analysis = analyse([
          buildOperation(amount: -20, categoryId: water.id),
          buildOperation(amount: -500, categoryId: rent.id),
          buildOperation(amount: -10, categoryId: housing.id),
          buildOperation(amount: -30, categoryId: water.id),
        ]);

        final housingTotal = analysis.categoryTotals.single;
        final subCategoryAmounts = housingTotal.subCategoryAmounts;
        expect(subCategoryAmounts.map((subCategory) => subCategory.category), [
          rent,
          water,
          housing,
        ]);
        expect(subCategoryAmounts.map((subCategory) => subCategory.amount), [
          -500,
          -50,
          -10,
        ]);
        expect(subCategoryAmounts[1].operationsCount, 2);
        expect(housingTotal.hasSubCategories, isTrue);
        expect(housingTotal.shareOf(-500), closeTo(500 / 560, 1e-9));
      },
    );

    test('keeps the operations of a category, the most recent first', () {
      final olderRent = buildOperation(
        amount: -500,
        categoryId: rent.id,
        levyDate: dayOfMonth(0, 1),
      );
      final newerWater = buildOperation(
        amount: -20,
        categoryId: water.id,
        levyDate: dayOfMonth(0, 2),
      );

      final analysis = analyse([olderRent, newerWater]);

      expect(analysis.categoryTotals.single.operations, [
        newerWater,
        olderRent,
      ]);
    });

    test('leaves out the money moved and the corrections of incomes, and tells how much', () {
      final analysis = analyse([
        buildOperation(amount: -500, categoryId: rent.id),
        buildOperation(amount: -300, categoryId: savingsAccounts.id),
        buildOperation(amount: -100, categoryId: savings.id),
        buildOperation(amount: -50, categoryId: salary.id),
      ]);

      expect(labelsOf(analysis), ['Logement']);
      expect(analysis.total, -500);
      expect(analysis.leftOutAmount, -450);
    });

    test('gathers the operations whose category is unknown', () {
      final analysis = analyse([
        buildOperation(amount: -15, categoryId: 999),
        buildOperation(amount: -5, categoryId: 998),
      ]);

      final unknownCategoryTotal = analysis.findCategoryTotal(null);
      expect(unknownCategoryTotal?.categoryTotal.amount, -20);
      expect(unknownCategoryTotal?.rank, 0);
      expect(unknownCategoryTotal?.categoryTotal.hasSubCategories, isFalse);
    });

    test('counts the operations of the financial month shown only', () {
      final analysis = analyse([
        buildOperation(
          amount: -400,
          categoryId: rent.id,
          levyDate: dayOfMonth(-1, 15),
        ),
        buildOperation(
          amount: -500,
          categoryId: rent.id,
          levyDate: dayOfMonth(0, 1),
        ),
        buildOperation(
          amount: -300,
          categoryId: rent.id,
          levyDate: dayOfMonth(1, 1),
        ),
      ]);

      expect(analysis.total, -500);
      expect(analysis.startDate, dayOfMonth(0, 1));
    });

    test('is empty without any expense', () {
      final analysis = analyse([
        buildOperation(amount: 2000, categoryId: salary.id),
      ]);

      expect(analysis.isEmpty, isTrue);
      expect(analysis.total, 0);
      expect(analysis.findCategoryTotal(housing.id), isNull);
    });
  });

  group('CategoryAnalysis of the incomes', () {
    test('tells the incomes apart by their own category, and leaves out the money moved', () {
      final analysis = analyse(cashFlow: CashFlow.incomes, [
        buildOperation(amount: 2000, categoryId: salary.id),
        buildOperation(amount: 100, categoryId: income.id),
        buildOperation(amount: 30, categoryId: fuel.id),
        buildOperation(amount: 200, categoryId: savingsAccounts.id),
        buildOperation(amount: -500, categoryId: rent.id),
      ]);

      expect(labelsOf(analysis), [
        'Salaire',
        'Revenus',
        'Carburant et recharge',
      ]);
      expect(analysis.total, 2130);
      expect(analysis.leftOutAmount, 200);
      expect(analysis.categoryTotals.first.hasSubCategories, isFalse);
    });
  });

  group('CategoryAnalysis compared with the previous month', () {
    final List<Operation> operations = [
      buildOperation(
        amount: -400,
        categoryId: rent.id,
        levyDate: dayOfMonth(-1, 1),
      ),
      buildOperation(amount: -500, categoryId: rent.id),
      buildOperation(amount: -60, categoryId: fuel.id),
    ];

    CategoryTotal totalOf(CategoryAnalysis analysis, Category category) {
      return analysis.findCategoryTotal(category.id)!.categoryTotal;
    }

    test('compares each category with the same one the month before', () {
      final analysis = analyse(operations);

      expect(totalOf(analysis, housing).previousMonthAmount, -400);
      expect(totalOf(analysis, housing).changeFromPreviousMonth, 0.25);
      expect(totalOf(analysis, transport).changeFromPreviousMonth, isNull);
    });

    test('compares the total with the one of the month before', () {
      final analysis = analyse(operations);

      expect(analysis.previousMonthTotal, -400);
      expect(analysis.canCompareWithPreviousMonth, isTrue);
      expect(analysis.changeFromPreviousMonth, closeTo(0.4, 1e-9));
    });

    test(
      'has nothing to compare with when the month before has no expense',
      () {
        final analysis = analyse([
          buildOperation(amount: -500, categoryId: rent.id),
        ]);

        expect(analysis.canCompareWithPreviousMonth, isFalse);
        expect(analysis.changeFromPreviousMonth, isNull);
      },
    );
  });
}
