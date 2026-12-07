import 'package:econoris_app/ui/analysis/view_models/wealth_balances.dart';
import 'package:econoris_app/ui/analysis/widgets/wealth_display.dart';
import 'package:econoris_app/ui/core/ui/utils/format_amount.dart';
import 'package:flutter/material.dart';

/// The legend of the chart: each group with its color and its money at the end of the month shown.
class WealthGroupLegend extends StatelessWidget {
  const WealthGroupLegend({
    super.key,
    required this.groups,
    required this.month,
  });

  final List<WealthGroup> groups;
  final WealthMonth month;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Wrap(
      spacing: 16,
      runSpacing: 8,
      children: [
        for (final group in groups)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              WealthGroupDot(group: group),

              const SizedBox(width: 6),

              Text(
                group.label,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),

              const SizedBox(width: 6),

              Text(
                formatBalance(month.balanceOf(group)),
                style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
      ],
    );
  }
}
