import 'package:econoris_app/domain/models/operations/operation.dart';
import 'package:econoris_app/ui/analysis/view_models/wealth_analysis.dart';
import 'package:econoris_app/ui/analysis/view_models/wealth_balances.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../category_test_catalog.dart';
import '../analysis_test_operations.dart';
import '../wealth_test_catalog.dart';

void main() {
  /* A fixed day, so that the months of the patrimony do not depend on the day the tests run */
  final DateTime today = DateTime(2026, 12, 7);

  /// Rebuilds the patrimony of [operations] as of [today].
  WealthAnalysis analyse(List<Operation> operations) {
    return WealthAnalysis.fromOperations(
      operations: operations,
      categoryCatalog: buildWealthTestCategoryCatalog(),
      today: today,
    );
  }

  group('balances', () {
    test('puts in the money that leaves the account, and takes out the money that comes back', () {
      final analysis = analyse([
        buildOperation(
          amount: -500,
          categoryId: savingsAccounts.id,
          levyDate: DateTime(2026, 10, 3),
        ),
        buildOperation(
          amount: -300,
          categoryId: savingsAccounts.id,
          levyDate: DateTime(2026, 11, 3),
        ),
        buildOperation(
          amount: 200,
          categoryId: savingsAccounts.id,
          levyDate: DateTime(2026, 12, 2),
        ),
      ]);

      final savingsAccountsBalance = analysis.findCategoryBalance(
        savingsAccounts.id,
      )!;
      expect(savingsAccountsBalance.depositedAmount, 800);
      expect(savingsAccountsBalance.withdrawnAmount, 200);
      expect(savingsAccountsBalance.balance, 600);
      expect(savingsAccountsBalance.firstOperationDate, DateTime(2026, 10, 3));
      expect(analysis.total, 600);
    });

    test('gathers the categories by group, the largest category first', () {
      final analysis = analyse([
        buildOperation(amount: -1000, categoryId: stocks.id),
        buildOperation(amount: -300, categoryId: crypto.id),
        buildOperation(amount: -200, categoryId: savingsAccounts.id),
        buildOperation(amount: -400, categoryId: housingSavings.id),
        buildOperation(amount: -150, categoryId: loansToRelatives.id),
      ]);

      expect(analysis.groupBalances.map((groupBalance) => groupBalance.group), [
        WealthGroup.savings,
        WealthGroup.investments,
        WealthGroup.loansToRelatives,
      ]);
      expect(
        analysis.groupBalances.map((groupBalance) => groupBalance.balance),
        [600, 1300, 150],
      );
      expect(
        analysis.groupBalances.first.categoryBalances.map(
          (categoryBalance) => categoryBalance.category,
        ),
        [housingSavings, savingsAccounts],
      );
      expect(analysis.total, 2050);
    });

    test('leaves out the expenses, the internal transfers and the upcoming operations', () {
      final analysis = analyse([
        buildOperation(amount: -800, categoryId: rent.id, levyDate: today),
        buildOperation(
          amount: -1000,
          categoryId: internalTransfers.id,
          levyDate: today,
        ),
        buildOperation(
          amount: -50,
          categoryId: savingsAccounts.id,
          levyDate: today,
        ),
        buildOperation(
          amount: -100,
          categoryId: savingsAccounts.id,
          levyDate: DateTime(2026, 12, 8),
        ),
      ]);

      expect(analysis.total, 50);
      expect(
        analysis.findCategoryBalance(savingsAccounts.id)!.operations,
        hasLength(1),
      );
    });

    test('counts a loan to a relative until it is paid back', () {
      final analysis = analyse([
        buildOperation(
          amount: -500,
          categoryId: loansToRelatives.id,
          levyDate: DateTime(2026, 9, 10),
        ),
        buildOperation(
          amount: 200,
          categoryId: loansToRelatives.id,
          levyDate: DateTime(2026, 11, 10),
        ),
      ]);

      final loanBalance = analysis.findCategoryBalance(loansToRelatives.id)!;
      expect(loanBalance.group, WealthGroup.loansToRelatives);
      expect(loanBalance.depositedAmount, 500);
      expect(loanBalance.withdrawnAmount, 200);
      expect(loanBalance.balance, 300);
    });

    test('takes the shares from the money held only', () {
      final analysis = analyse([
        buildOperation(amount: -1000, categoryId: savingsAccounts.id),
        buildOperation(amount: 1500, categoryId: savingsAccounts.id),
        buildOperation(amount: -3000, categoryId: stocks.id),
        buildOperation(amount: -1000, categoryId: crypto.id),
      ]);

      /* More money was taken out of the savings account than put in: it held money before the first operation */
      expect(analysis.findCategoryBalance(savingsAccounts.id)!.balance, -500);
      expect(analysis.shareOf(-500), 0);
      expect(analysis.shareOf(3000), 0.75);
      expect(analysis.total, 3500);
    });

    test('is empty without any operation of the patrimony', () {
      final analysis = analyse([
        buildOperation(amount: -800, categoryId: rent.id),
      ]);

      expect(analysis.isEmpty, isTrue);
      expect(analysis.months, isEmpty);
      expect(analysis.firstOperationDate, isNull);
      expect(analysis.investmentIncome, isNull);
    });
  });

  test(
    'rebuilds the patrimony at the end of each month, from an empty one',
    () {
      final analysis = analyse([
        buildOperation(
          amount: -200,
          categoryId: savingsAccounts.id,
          levyDate: DateTime(2026, 9, 15),
        ),
        buildOperation(
          amount: -500,
          categoryId: stocks.id,
          levyDate: DateTime(2026, 10, 2),
        ),
        buildOperation(
          amount: 100,
          categoryId: savingsAccounts.id,
          levyDate: DateTime(2026, 12, 1),
        ),
      ]);

      final months = analysis.months;
      expect(months.map((wealthMonth) => wealthMonth.month), [
        DateTime(2026, 8),
        DateTime(2026, 9),
        DateTime(2026, 10),
        DateTime(2026, 11),
        DateTime(2026, 12),
      ]);
      expect(months.map((wealthMonth) => wealthMonth.total), [
        0,
        200,
        700,
        700,
        600,
      ]);
      expect(months.map((wealthMonth) => wealthMonth.netDeposit), [
        0,
        200,
        500,
        0,
        -100,
      ]);
      expect(months[1].balanceOf(WealthGroup.investments), 0);
      expect(months.last.balanceOf(WealthGroup.savings), 100);
    },
  );

  test('sums the dividends and the interests apart from the patrimony', () {
    final analysis = analyse([
      buildOperation(
        amount: 30,
        categoryId: investmentIncome.id,
        levyDate: DateTime(2025, 6, 30),
      ),
      buildOperation(
        amount: 45,
        categoryId: investmentIncome.id,
        levyDate: DateTime(2026, 6, 30),
      ),
      buildOperation(
        amount: -100,
        categoryId: savingsAccounts.id,
        levyDate: DateTime(2026, 6, 1),
      ),
    ]);

    final income = analysis.investmentIncome!;
    expect(income.totalAmount, 75);
    expect(income.recentAmount, 45);
    expect(income.firstOperationDate, DateTime(2025, 6, 30));
    expect(analysis.total, 100);
  });
}
