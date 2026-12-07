import 'package:econoris_app/ui/analysis/view_models/category_analysis.dart';
import 'package:econoris_app/ui/analysis/widgets/analysis_tile.dart';
import 'package:econoris_app/ui/analysis/widgets/category_amount_summary.dart';
import 'package:econoris_app/ui/analysis/widgets/category_icon_badge.dart';
import 'package:econoris_app/ui/analysis/widgets/month_comparison_text.dart';
import 'package:econoris_app/ui/core/ui/categories/category_display.dart';
import 'package:econoris_app/ui/core/ui/utils/format_amount.dart';
import 'package:flutter/material.dart';

/// A category of the analysis: its amount, its share of the month and its change since the previous month.
/// Tapping it opens the details of the category.
class CategoryTotalTile extends StatelessWidget {
  const CategoryTotalTile({
    super.key,
    required this.categoryTotal,
    required this.share,
    required this.color,
    required this.cashFlow,
    required this.comparesWithPreviousMonth,
    required this.onTap,
  });

  final CategoryTotal categoryTotal;

  /// Share of the total of the month, between 0 and 1.
  final double share;

  /// Color of the category in the chart.
  final Color color;

  final CashFlow cashFlow;

  /// Whether the previous month has operations to compare with: without any, every category would be new.
  final bool comparesWithPreviousMonth;

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AnalysisTile(
      leading: CategoryIconBadge(
        category: categoryTotal.category,
        color: color,
      ),
      content: CategoryAmountSummary(
        label: categoryTotal.category?.label ?? unknownCategoryLabel,
        amountText: formatAmount(categoryTotal.amount),
        share: share,
        color: color,
        operationsCount: categoryTotal.operations.length,
        monthComparison: _buildMonthComparison(),
      ),
      onTap: onTap,
    );
  }

  /// The change of the category since the previous month, when there is a previous month to compare with.
  Widget? _buildMonthComparison() {
    if (!comparesWithPreviousMonth) {
      return null;
    }

    return MonthComparisonText(
      change: categoryTotal.changeFromPreviousMonth,
      cashFlow: cashFlow,
    );
  }
}
