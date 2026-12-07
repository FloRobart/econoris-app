import 'package:econoris_app/domain/models/operations/operation.dart';

/// The dividends and the interests that the patrimony paid to the account.
class InvestmentIncome {
  const InvestmentIncome({
    required this.operations,
    required this.totalAmount,
    required this.recentAmount,
  });

  /// Number of months, up to today, of the recent income: the income of the last year.
  static const int recentMonthsCount = 12;

  /// The operations up to today, the most recent first.
  final List<Operation> operations;

  /// Income since the first operation.
  final double totalAmount;

  /// Income of the last [recentMonthsCount] months.
  final double recentAmount;

  /// Day of the first operation.
  DateTime get firstOperationDate => operations.last.levyDate;
}
