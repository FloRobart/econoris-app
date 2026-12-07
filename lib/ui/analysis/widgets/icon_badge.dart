import 'package:flutter/material.dart';

/// Icon on a disc of a color of the chart: it ties a row of the analysis to its part of the chart.
class IconBadge extends StatelessWidget {
  const IconBadge({super.key, required this.icon, required this.color});

  static const double _discSize = 40;
  static const double _iconSize = 22;

  final IconData icon;

  /// Color of the disc.
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: _discSize,
      height: _discSize,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      child: Icon(icon, size: _iconSize, color: _iconColorOn(color)),
    );
  }

  /// Black or white, whichever stands out the most on [discColor].
  static Color _iconColorOn(Color discColor) {
    /* Contrast ratios of the WCAG, from the relative luminance of the colors */
    final discLuminance = discColor.computeLuminance();
    final contrastWithWhite = 1.05 / (discLuminance + 0.05);
    final contrastWithBlack = (discLuminance + 0.05) / 0.05;

    if (contrastWithWhite >= contrastWithBlack) {
      return Colors.white;
    }

    return Colors.black;
  }
}
