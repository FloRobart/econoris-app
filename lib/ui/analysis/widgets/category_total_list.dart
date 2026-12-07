import 'package:econoris_app/ui/analysis/view_models/category_analysis.dart';
import 'package:econoris_app/ui/analysis/widgets/category_chart_palette.dart';
import 'package:econoris_app/ui/analysis/widgets/category_details_sheet.dart';
import 'package:econoris_app/ui/analysis/widgets/category_total_tile.dart';
import 'package:flutter/material.dart';

/// The categories of the month, the largest first. It is the legend of the chart, which names every
/// category with its amount and its share, and the way to the details of a category.
class CategoryTotalList extends StatelessWidget {
  const CategoryTotalList({super.key, required this.analysis});

  /// The analysis of the month, with at least one category.
  final CategoryAnalysis analysis;

  /// Opens the details of a category: its sub-categories and its operations of the month.
  Future<void> _openCategoryDetails(
    BuildContext context,
    CategoryTotal categoryTotal,
  ) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) =>
          CategoryDetailsSheet(categoryId: categoryTotal.category?.id),
    );
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final (rank, categoryTotal) in analysis.categoryTotals.indexed)
          CategoryTotalTile(
            categoryTotal: categoryTotal,
            share: analysis.shareOf(categoryTotal.amount),
            color: CategoryChartPalette.colorOfRank(rank, brightness),
            cashFlow: analysis.cashFlow,
            comparesWithPreviousMonth: analysis.canCompareWithPreviousMonth,
            onTap: () => _openCategoryDetails(context, categoryTotal),
          ),
      ],
    );
  }
}
