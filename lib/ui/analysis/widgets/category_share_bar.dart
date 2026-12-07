import 'package:econoris_app/ui/core/ui/utils/format_percent.dart';
import 'package:flutter/material.dart';

/// Thin bar of the share that an amount takes in a total, in the color of its category,
/// followed by the share written out.
class CategoryShareBar extends StatelessWidget {
  const CategoryShareBar({
    super.key,
    required this.share,
    required this.color,
  });

  static const double _barHeight = 6;

  /* Wide enough for "100 %", so that the bars of a list all end at the same place */
  static const double _shareTextWidth = 44;

  /// Share of the total, between 0 and 1.
  final double share;

  /// Color of the category in the chart.
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final barRadius = BorderRadius.circular(_barHeight / 2);

    return Row(
      children: [
        /* The bar only repeats the share written next to it: the screen readers skip it */
        Expanded(
          child: ExcludeSemantics(
            child: SizedBox(
              height: _barHeight,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest,
                  borderRadius: barRadius,
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: FractionallySizedBox(
                    widthFactor: share.clamp(0, 1).toDouble(),
                    heightFactor: 1,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: barRadius,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),

        const SizedBox(width: 8),

        SizedBox(
          width: _shareTextWidth,
          child: Text(
            formatShare(share),
            textAlign: TextAlign.right,
            style: theme.textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
