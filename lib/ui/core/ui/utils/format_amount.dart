import 'package:econoris_app/config/app_config.dart';

/// Utilitaire pour formater les montants financiers de manière lisible, en ajoutant des suffixes pour les grandes valeurs (K, M, B) et en incluant la devise.
String formatAmount(double amount) {
  final sign = amount < 0 ? '-' : '+';
  return '$sign${_formatWithoutSign(amount.abs())}';
}

/// Formats an amount that is held rather than moved, such as the money left on a savings account:
/// without the plus sign of [formatAmount], with the minus sign of a negative balance.
String formatBalance(double balance) {
  /* A balance that rounds to zero cents is written without a sign, whatever the leftovers of the sums */
  final balanceInCents = (balance * 100).round();
  final sign = balanceInCents < 0 ? '-' : '';

  return '$sign${_formatWithoutSign(balanceInCents.abs() / 100)}';
}

/// Formats a positive amount, with the currency.
String _formatWithoutSign(double absAmount) {
  if (absAmount >= 1e9) {
    return '${(absAmount / 1e9).toStringAsFixed(2)} B${AppConfig.currency}';
  }

  if (absAmount >= 1e6) {
    return '${(absAmount / 1e6).toStringAsFixed(2)} M${AppConfig.currency}';
  }

  return '${absAmount.toStringAsFixed(2)} ${AppConfig.currency}';
}
