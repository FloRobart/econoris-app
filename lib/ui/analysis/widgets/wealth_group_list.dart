import 'package:econoris_app/ui/analysis/view_models/wealth_analysis.dart';
import 'package:econoris_app/ui/analysis/view_models/wealth_balances.dart';
import 'package:econoris_app/ui/analysis/widgets/analysis_details_sheet.dart';
import 'package:econoris_app/ui/analysis/widgets/wealth_category_details_sheet.dart';
import 'package:econoris_app/ui/analysis/widgets/wealth_category_tile.dart';
import 'package:econoris_app/ui/analysis/widgets/wealth_display.dart';
import 'package:econoris_app/ui/core/ui/utils/format_amount.dart';
import 'package:econoris_app/ui/core/ui/utils/format_percent.dart';
import 'package:flutter/material.dart';

/// The patrimony split by group, then by category, the largest first. It names every category with its money
/// and its share, and leads to the details of a category.
class WealthGroupList extends StatelessWidget {
  const WealthGroupList({super.key, required this.analysis});

  /// The patrimony, with at least one operation.
  final WealthAnalysis analysis;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (groupIndex, groupBalance)
            in analysis.groupBalances.indexed) ...[
          if (groupIndex > 0) const SizedBox(height: 16),
          _GroupSection(analysis: analysis, groupBalance: groupBalance),
        ],
      ],
    );
  }
}

/// A group of the patrimony: its title, then its categories.
class _GroupSection extends StatelessWidget {
  const _GroupSection({required this.analysis, required this.groupBalance});

  final WealthAnalysis analysis;
  final WealthGroupBalance groupBalance;

  /// Opens the details of a category: the money put in and taken back out, and its operations.
  Future<void> _openCategoryDetails(
    BuildContext context,
    WealthCategoryBalance categoryBalance,
  ) {
    return showAnalysisDetailsSheet(
      context,
      WealthCategoryDetailsSheet(categoryId: categoryBalance.category.id),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _GroupTitle(analysis: analysis, groupBalance: groupBalance),

        const SizedBox(height: 4),

        for (final categoryBalance in groupBalance.categoryBalances)
          WealthCategoryTile(
            categoryBalance: categoryBalance,
            share: analysis.shareOf(categoryBalance.balance),
            onTap: () => _openCategoryDetails(context, categoryBalance),
          ),
      ],
    );
  }
}

/// Title of a group: its dot in the color of its area of the chart, its name, its money and its share.
class _GroupTitle extends StatelessWidget {
  const _GroupTitle({required this.analysis, required this.groupBalance});

  final WealthAnalysis analysis;
  final WealthGroupBalance groupBalance;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final balance = groupBalance.balance;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        children: [
          WealthGroupDot(group: groupBalance.group),

          const SizedBox(width: 8),

          Expanded(
            child: Text(
              groupBalance.group.label,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),

          const SizedBox(width: 8),

          Text(
            '${formatBalance(balance)} · ${formatShare(analysis.shareOf(balance))}',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
