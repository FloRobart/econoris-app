import 'package:econoris_app/ui/analysis/widgets/category_share_bar.dart';
import 'package:econoris_app/ui/core/ui/utils/format_amount.dart';
import 'package:econoris_app/ui/core/ui/utils/format_operations_count.dart';
import 'package:flutter/material.dart';

/// The amount of a category: its label and its amount, the bar of its share, then its number of operations
/// and, when given, its change since the previous month.
class CategoryAmountSummary extends StatelessWidget {
  const CategoryAmountSummary({
    super.key,
    required this.label,
    required this.amount,
    required this.share,
    required this.color,
    required this.operationsCount,
    this.monthComparison,
  });

  final String label;
  final double amount;

  /// Share of the total that the amount takes, between 0 and 1.
  final double share;

  /// Color of the category in the chart.
  final Color color;

  final int operationsCount;

  /// The change since the previous month, shown after the number of operations.
  final Widget? monthComparison;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            const SizedBox(width: 8),

            /* The amount keeps the color of the text: the color of the category is carried by the bar */
            Text(
              formatAmount(amount),
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),

        const SizedBox(height: 6),

        CategoryShareBar(share: share, color: color),

        const SizedBox(height: 6),

        /* On a narrow screen, the change goes under the number of operations */
        Wrap(
          spacing: 12,
          runSpacing: 2,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              formatOperationsCount(operationsCount),
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            /* Left out of the list when there is no change to show */
            ?monthComparison,
          ],
        ),
      ],
    );
  }
}
