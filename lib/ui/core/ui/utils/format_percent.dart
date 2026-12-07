/// Space between a number and its percent sign: it keeps them on the same line, as French typography wants.
const String _spaceBeforePercentSign = ' ';

/// A ratio as a rounded percentage: 0.124 gives 12.
int percentOf(double ratio) {
  return (ratio * 100).round();
}

/// Formats a share, between 0 and 1, as a rounded percentage: "45 %".
/// A share too small to reach 1 % once rounded reads "< 1 %", so that it does not look like nothing.
String formatShare(double share) {
  final percent = percentOf(share);
  if (percent == 0 && share > 0) {
    return '< 1$_spaceBeforePercentSign%';
  }

  return '$percent$_spaceBeforePercentSign%';
}

/// Formats a change, given as a ratio, as a signed rounded percentage: "+12 %", "-8 %".
String formatChange(double change) {
  final percent = percentOf(change);
  if (percent > 0) {
    return '+$percent$_spaceBeforePercentSign%';
  }

  return '$percent$_spaceBeforePercentSign%';
}
