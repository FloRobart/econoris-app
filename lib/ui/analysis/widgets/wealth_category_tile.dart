import 'package:econoris_app/ui/analysis/view_models/wealth_balances.dart';
import 'package:econoris_app/ui/analysis/widgets/analysis_tile.dart';
import 'package:econoris_app/ui/analysis/widgets/category_amount_summary.dart';
import 'package:econoris_app/ui/analysis/widgets/wealth_display.dart';
import 'package:econoris_app/ui/core/ui/utils/format_amount.dart';
import 'package:flutter/material.dart';

/// A category of the patrimony: its money and its share of the patrimony. Tapping it opens the details of the category.
class WealthCategoryTile extends StatelessWidget {
  const WealthCategoryTile({
    super.key,
    required this.categoryBalance,
    required this.share,
    required this.onTap,
  });

  final WealthCategoryBalance categoryBalance;

  /// Share of the patrimony, between 0 and 1.
  final double share;

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AnalysisTile(
      leading: WealthCategoryBadge(categoryBalance: categoryBalance),
      content: CategoryAmountSummary(
        label: wealthCategoryLabelOf(categoryBalance),
        amountText: formatBalance(categoryBalance.balance),
        share: share,
        color: categoryBalance.group.colorIn(Theme.of(context).brightness),
        operationsCount: categoryBalance.operations.length,
      ),
      onTap: onTap,
    );
  }
}
