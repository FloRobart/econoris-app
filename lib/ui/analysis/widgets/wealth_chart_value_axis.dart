import 'dart:math';

import 'package:econoris_app/config/app_config.dart';

/// The vertical axis of the chart of the patrimony: its bounds and the gap between its lines,
/// round amounts around every value of the chart, and the short names of these amounts.
class WealthChartValueAxis {
  const WealthChartValueAxis({
    required this.minimum,
    required this.maximum,
    required this.interval,
  });

  /// The axis around [values], from zero at least. It goes one line above the highest value,
  /// so that the curve and the dot of the month never touch the top of the chart.
  factory WealthChartValueAxis.around(List<double> values) {
    final valuesFromZero = [0.0, ...values];
    final lowestValue = valuesFromZero.reduce(min);
    final highestValue = valuesFromZero.reduce(max);

    /* A patrimony that never moved still needs an axis */
    final valuesRange = max(highestValue - lowestValue, _minimumRange);
    final interval = _roundStepAbove(valuesRange / _linesCount);

    return WealthChartValueAxis(
      minimum: (lowestValue / interval).floor() * interval,
      maximum: ((highestValue / interval).floor() + 1) * interval,
      interval: interval,
    );
  }

  static const double _minimumRange = 100;
  static const int _linesCount = 4;

  final double minimum;
  final double maximum;
  final double interval;

  /// The round amount just above [roughStep]: 1, 2 or 5 times a power of ten.
  static double _roundStepAbove(double roughStep) {
    final powerOfTen = pow(10, (log(roughStep) / ln10).floor()).toDouble();
    final stepInPowerOfTen = roughStep / powerOfTen;
    final roundStepInPowerOfTen = [
      1,
      2,
      5,
      10,
    ].firstWhere((roundStep) => stepInPowerOfTen <= roundStep);

    return roundStepInPowerOfTen * powerOfTen;
  }

  /// A round amount of the axis, written short: "500 €", "2.5 k€", "1.2 M€".
  static String labelOf(double amount) {
    if (amount.abs() >= 1e6) {
      return '${_withoutTrailingZero(amount / 1e6)} M${AppConfig.currency}';
    }

    if (amount.abs() >= 1e3) {
      return '${_withoutTrailingZero(amount / 1e3)} k${AppConfig.currency}';
    }

    return '${amount.round()} ${AppConfig.currency}';
  }

  /// A number with one decimal at most, without a useless one: "2.5", "10".
  static String _withoutTrailingZero(double number) {
    final roundedNumber = number.toStringAsFixed(1);
    if (roundedNumber.endsWith('.0')) {
      return roundedNumber.substring(0, roundedNumber.length - 2);
    }

    return roundedNumber;
  }
}
