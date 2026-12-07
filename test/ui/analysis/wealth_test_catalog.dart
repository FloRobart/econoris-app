import 'package:econoris_app/domain/models/categories/category.dart';
import 'package:econoris_app/domain/models/categories/category_catalog.dart';

import '../../category_test_catalog.dart';

/* The categories of the patrimony, shaped like the ones of the API, next to the test categories */
const Category housingSavings = Category(
  id: 145,
  code: 'savings_housing',
  label: 'Épargne logement',
  parentId: 17,
);
const Category savingsWithAllAccounts = Category(
  id: 17,
  code: 'savings',
  label: 'Épargne',
  parentId: null,
  children: [savingsAccounts, housingSavings],
);

const Category stocks = Category(
  id: 149,
  code: 'investment_stocks',
  label: 'Bourse et actions',
  parentId: 18,
);
const Category crypto = Category(
  id: 150,
  code: 'investment_crypto',
  label: 'Cryptomonnaies',
  parentId: 18,
);
const Category investment = Category(
  id: 18,
  code: 'investment',
  label: 'Investissement',
  parentId: null,
  children: [stocks, crypto],
);

const Category internalTransfers = Category(
  id: 158,
  code: 'transfers_internal',
  label: 'Virements internes',
  parentId: 20,
);
const Category loansToRelatives = Category(
  id: 161,
  code: 'transfers_loans_to_relatives',
  label: 'Prêts à des proches',
  parentId: 20,
);
const Category transfers = Category(
  id: 20,
  code: 'transfers',
  label: 'Virements et retraits',
  parentId: null,
  children: [internalTransfers, loansToRelatives],
);

const Category investmentIncome = Category(
  id: 30,
  code: 'income_investment',
  label: 'Dividendes et intérêts',
  parentId: 1,
);
const Category incomeWithInvestmentIncome = Category(
  id: 1,
  code: 'income',
  label: 'Revenus',
  parentId: null,
  children: [salary, investmentIncome],
);

/// Builds a catalog of the test categories with every category of the patrimony.
CategoryCatalog buildWealthTestCategoryCatalog() {
  return CategoryCatalog([
    other,
    savingsWithAllAccounts,
    housing,
    incomeWithInvestmentIncome,
    investment,
    transport,
    transfers,
  ]);
}
