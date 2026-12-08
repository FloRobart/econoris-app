import 'package:flutter/material.dart';

/// A level of the money management index: the label and the color shown to the user.
class MoneyManagementIndexLevel {
  const MoneyManagementIndexLevel({
    required this.label,
    required this.color,
    required this.minimumPercentage,
  });

  final String label;
  final Color color;

  /// The lowest displayed percentage (inclusive) that reaches this level.
  final double minimumPercentage;

  /// Level used when there is no income on the financial month (the index cannot be judged).
  static const MoneyManagementIndexLevel noIncome = MoneyManagementIndexLevel(
    label: 'Vous n\'avez aucun revenu',
    color: Colors.grey,
    minimumPercentage: double.negativeInfinity,
  );
}

/// Levels of the money management index, sorted from the best to the worst.
///
/// The percentage is the one displayed to the user: 0 means that every euro earned is spent,
/// so being close to 0 (or below) is already a very bad sign.
const List<MoneyManagementIndexLevel> _levelsFromBestToWorst = [
  MoneyManagementIndexLevel(
    label: 'Légendaire',
    color: Colors.purple,
    minimumPercentage: 300,
  ),
  MoneyManagementIndexLevel(
    label: 'Exceptionnel',
    color: Colors.blue,
    minimumPercentage: 200,
  ),
  MoneyManagementIndexLevel(
    label: 'Impressionnant',
    color: Colors.teal,
    minimumPercentage: 150,
  ),
  MoneyManagementIndexLevel(
    label: 'Excellent',
    color: Colors.green,
    minimumPercentage: 100,
  ),
  MoneyManagementIndexLevel(
    label: 'Très bon',
    color: Colors.lightGreen,
    minimumPercentage: 50,
  ),
  MoneyManagementIndexLevel(
    label: 'Bon',
    color: Colors.lime,
    minimumPercentage: 30,
  ),
  MoneyManagementIndexLevel(
    label: 'Correct',
    color: Colors.orange,
    minimumPercentage: 20,
  ),
  // The lowest levels describe the situation instead of judging the person:
  // someone with such an index is probably already under financial stress.
  MoneyManagementIndexLevel(
    label: 'Peu de marge',
    color: Colors.deepOrange,
    minimumPercentage: 10,
  ),
  MoneyManagementIndexLevel(
    label: 'Budget serré',
    color: Colors.red,
    minimumPercentage: 0,
  ),
  MoneyManagementIndexLevel(
    label: 'Dépenses au-dessus des revenus',
    // Same as Colors.red.shade900, written as a constant
    color: Color(0xFFB71C1C),
    minimumPercentage: double.negativeInfinity,
  ),
];

/// Returns the level matching the displayed percentage of the money management index.
MoneyManagementIndexLevel getMoneyManagementIndexLevel(
  double moneyManagementIndexPercentage,
) {
  return _levelsFromBestToWorst.firstWhere(
    (level) => moneyManagementIndexPercentage >= level.minimumPercentage,
  );
}
