import 'package:econoris_app/ui/analysis/view_models/category_analysis.dart';
import 'package:econoris_app/ui/analysis/widgets/category_chart_palette.dart';
import 'package:econoris_app/ui/core/ui/categories/category_display.dart';
import 'package:econoris_app/ui/core/ui/utils/format_amount.dart';
import 'package:econoris_app/ui/core/ui/utils/format_percent.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

/// Label of the slice that gathers the categories after the colored ones.
const String _otherCategoriesLabel = 'Autres catégories';

/// Donut of the totals by category of the month, the largest first, clockwise from the top.
/// Its center shows the total of the month, or the slice that the user taps.
class CategoryDonutChart extends StatefulWidget {
  const CategoryDonutChart({super.key, required this.analysis});

  /// The analysis of the month, with at least one category.
  final CategoryAnalysis analysis;

  @override
  State<CategoryDonutChart> createState() => _CategoryDonutChartState();
}

class _CategoryDonutChartState extends State<CategoryDonutChart> {
  static const double _holeRadius = 72;
  static const double _sliceThickness = 26;
  static const double _selectedSliceThickness = 34;

  /* The selected slice sticks out of the donut: the chart keeps room for it */
  static const double _chartHeight =
      2 * (_holeRadius + _selectedSliceThickness);

  /* Gap in the color of the card between the slices, so that two neighbouring colors never touch */
  static const double _gapBetweenSlices = 2;

  /* The largest slice starts at the top of the donut */
  static const double _topOfTheDonutDegrees = -90;

  /// Index of the slice that the user tapped, or null to show the total of the month.
  int? _selectedSliceIndex;

  @override
  void didUpdateWidget(CategoryDonutChart oldWidget) {
    super.didUpdateWidget(oldWidget);

    /* Another month, or another flow, has other slices: the selected one would not match anymore */
    if (oldWidget.analysis != widget.analysis) {
      _selectedSliceIndex = null;
    }
  }

  /// Tapping a slice shows it in the center. Tapping it again, or out of the slices, shows the total again.
  void _onChartTouched(FlTouchEvent event, PieTouchResponse? touchResponse) {
    if (event is! FlTapUpEvent) {
      return;
    }

    final tappedSliceIndex =
        touchResponse?.touchedSection?.touchedSectionIndex ?? -1;
    final isOtherSliceTapped =
        tappedSliceIndex >= 0 && tappedSliceIndex != _selectedSliceIndex;

    setState(() {
      _selectedSliceIndex = isOtherSliceTapped ? tappedSliceIndex : null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final slices = _DonutSlice.allOf(widget.analysis);

    return Semantics(
      label: _describe(slices),
      excludeSemantics: true,
      child: SizedBox(
        height: _chartHeight,
        child: Stack(
          alignment: Alignment.center,
          children: [
            PieChart(
              PieChartData(
                sections: [
                  for (final (index, slice) in slices.indexed)
                    PieChartSectionData(
                      value: slice.amount.abs(),
                      color: CategoryChartPalette.colorOfRank(
                        slice.rank,
                        brightness,
                      ),
                      radius: index == _selectedSliceIndex
                          ? _selectedSliceThickness
                          : _sliceThickness,
                      showTitle: false,
                    ),
                ],
                centerSpaceRadius: _holeRadius,
                sectionsSpace: _gapBetweenSlices,
                startDegreeOffset: _topOfTheDonutDegrees,
                pieTouchData: PieTouchData(touchCallback: _onChartTouched),
              ),
            ),

            /* The center lets the taps through to the chart: a tap in the hole shows the total again */
            IgnorePointer(child: _buildCenter(slices)),
          ],
        ),
      ),
    );
  }

  /// The center of the donut: the selected slice, or the total of the month.
  Widget _buildCenter(List<_DonutSlice> slices) {
    final analysis = widget.analysis;
    final selectedSliceIndex = _selectedSliceIndex;

    if (selectedSliceIndex == null || selectedSliceIndex >= slices.length) {
      return _DonutCenter(
        title: _totalTitleOf(analysis.cashFlow),
        amount: analysis.total,
      );
    }

    final selectedSlice = slices[selectedSliceIndex];

    return _DonutCenter(
      title: selectedSlice.label,
      amount: selectedSlice.amount,
      caption: formatShare(analysis.shareOf(selectedSlice.amount)),
    );
  }

  /// The chart for the screen readers: the total of the month, then each slice with its share.
  String _describe(List<_DonutSlice> slices) {
    final analysis = widget.analysis;
    final sliceDescriptions = slices.map(
      (slice) =>
          '${slice.label} ${formatShare(analysis.shareOf(slice.amount))}',
    );

    return '${_totalTitleOf(analysis.cashFlow)} : ${formatAmount(analysis.total)}. '
        'Répartition par catégorie : ${sliceDescriptions.join(', ')}';
  }

  static String _totalTitleOf(CashFlow cashFlow) {
    return switch (cashFlow) {
      CashFlow.expenses => 'Total des dépenses',
      CashFlow.incomes => 'Total des revenus',
    };
  }
}

/// A slice of the donut: one of the largest categories, or every other category gathered.
class _DonutSlice {
  const _DonutSlice({
    required this.label,
    required this.amount,
    required this.rank,
  });

  /// The slices of the analysis: one per colored category, the largest first,
  /// then a last one for every other category, in their shared grey.
  static List<_DonutSlice> allOf(CategoryAnalysis analysis) {
    const coloredCategoriesCount = CategoryChartPalette.coloredCategoriesCount;
    final otherCategoryTotals = analysis.categoryTotals
        .skip(coloredCategoriesCount)
        .toList();

    final coloredSlices = [
      for (final (rank, categoryTotal)
          in analysis.categoryTotals.take(coloredCategoriesCount).indexed)
        _DonutSlice(
          label: _labelOf(categoryTotal),
          amount: categoryTotal.amount,
          rank: rank,
        ),
    ];

    if (otherCategoryTotals.isEmpty) {
      return coloredSlices;
    }

    return [
      ...coloredSlices,
      _DonutSlice(
        label: _otherCategoriesLabelOf(otherCategoryTotals),
        amount: otherCategoryTotals.fold<double>(
          0,
          (total, categoryTotal) => total + categoryTotal.amount,
        ),
        rank: coloredCategoriesCount,
      ),
    ];
  }

  final String label;
  final double amount;

  /// Rank of the slice, which gives its color.
  final int rank;

  static String _labelOf(CategoryTotal categoryTotal) {
    return categoryTotal.category?.label ?? unknownCategoryLabel;
  }

  /// The label of the gathered categories. A single category keeps its own label, more telling than a group.
  static String _otherCategoriesLabelOf(
    List<CategoryTotal> otherCategoryTotals,
  ) {
    if (otherCategoryTotals.length == 1) {
      return _labelOf(otherCategoryTotals.single);
    }

    return _otherCategoriesLabel;
  }
}

/// Center of the donut: a title, an amount, and a caption under it.
class _DonutCenter extends StatelessWidget {
  const _DonutCenter({required this.title, required this.amount, this.caption});

  /* Narrower than the hole of the donut, so that the text never touches the slices */
  static const double _width = 116;

  final String title;
  final double amount;

  /// Line under the amount, such as the share of the selected slice.
  final String? caption;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final mutedTextStyle = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return SizedBox(
      width: _width,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: mutedTextStyle,
          ),

          const SizedBox(height: 2),

          /* A large amount shrinks to stay in the hole */
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              formatAmount(amount),
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
          ),

          if (caption != null) ...[
            const SizedBox(height: 2),
            Text(
              caption!,
              style: mutedTextStyle?.copyWith(fontWeight: FontWeight.w600),
            ),
          ],
        ],
      ),
    );
  }
}
