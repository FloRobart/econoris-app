import 'package:econoris_app/ui/core/ui/operations/view_models/operation_management_index_viewmodel.dart';
import 'package:econoris_app/ui/core/ui/utils/money_management_index_level.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('getMoneyManagementIndexLevel', () {
    test('says the expenses are above the income below 0', () {
      expect(
        getMoneyManagementIndexLevel(-0.5).label,
        'Dépenses au-dessus des revenus',
      );
      expect(
        getMoneyManagementIndexLevel(-99).label,
        'Dépenses au-dessus des revenus',
      );
    });

    test('is a tight budget from 0, when everything earned is spent', () {
      expect(getMoneyManagementIndexLevel(0).label, 'Budget serré');
      expect(getMoneyManagementIndexLevel(9).label, 'Budget serré');
    });

    test('goes from little margin to correct to good as more is put aside', () {
      expect(getMoneyManagementIndexLevel(10).label, 'Peu de marge');
      expect(getMoneyManagementIndexLevel(19).label, 'Peu de marge');
      expect(getMoneyManagementIndexLevel(20).label, 'Correct');
      expect(getMoneyManagementIndexLevel(29).label, 'Correct');
      expect(getMoneyManagementIndexLevel(30).label, 'Bon');
    });

    test('reaches the fun labels on the highest percentages', () {
      expect(getMoneyManagementIndexLevel(150).label, 'Impressionnant');
      expect(getMoneyManagementIndexLevel(200).label, 'Exceptionnel');
      expect(getMoneyManagementIndexLevel(1000).label, 'Légendaire');
    });
  });

  group('OperationManagementIndexViewmodel level', () {
    test('is the no income level when there is no income', () {
      final viewModel = OperationManagementIndexViewmodel(
        moneyManagementIndex: 0,
      );

      expect(viewModel.level, MoneyManagementIndexLevel.noIncome);
    });

    test('is a tight budget when spending exactly what is earned', () {
      final viewModel = OperationManagementIndexViewmodel(
        moneyManagementIndex: 1,
      );

      expect(viewModel.level.label, 'Budget serré');
    });
  });
}
