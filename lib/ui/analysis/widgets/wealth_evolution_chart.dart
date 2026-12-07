import 'dart:math';

import 'package:econoris_app/ui/analysis/view_models/wealth_balances.dart';
import 'package:econoris_app/ui/analysis/widgets/wealth_chart_value_axis.dart';
import 'package:econoris_app/ui/analysis/widgets/wealth_display.dart';
import 'package:econoris_app/ui/core/ui/utils/format_amount.dart';
import 'package:econoris_app/ui/core/ui/utils/format_date.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

/// Chart of the patrimony at the end of each month: one area per group, stacked from the bottom up
/// in the order of the groups. Tapping a month, or sliding the finger over the chart, shows that month.
class WealthEvolutionChart extends StatelessWidget {
  const WealthEvolutionChart({
    super.key,
    required this.months,
    required this.groups,
    required this.shownMonthIndex,
    required this.onMonthTapped,
    required this.onMonthSlid,
  });

  static const double _chartHeight = 200;
  static const double _leftAxisWidth = 52;
  static const double _bottomAxisHeight = 28;

  /* Gap in the color of the card between two areas, so that two neighbouring colors never touch */
  static const double _gapBetweenAreas = 2;

  static const double _shownMonthDotRadius = 4;

  /// The patrimony at the end of each month, at least two months.
  final List<WealthMonth> months;

  /// The groups that have operations, stacked from the bottom up.
  final List<WealthGroup> groups;

  /// Index of the month shown by the card: the current month, unless the user chose an older one.
  final int shownMonthIndex;

  final ValueChanged<int> onMonthTapped;
  final ValueChanged<int> onMonthSlid;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cardColor =
        theme.cardTheme.color ?? theme.colorScheme.surfaceContainerLow;
    final areaTops = _areaTopsOf(months, groups);
    final valueAxis = WealthChartValueAxis.around([
      for (final groupAreaTops in areaTops) ...groupAreaTops,
    ]);

    return Semantics(
      label: _describe(),
      excludeSemantics: true,
      child: SizedBox(
        height: _chartHeight,
        child: LineChart(
          LineChartData(
            minX: 0,
            maxX: (months.length - 1).toDouble(),
            minY: valueAxis.minimum,
            maxY: valueAxis.maximum,
            lineBarsData: [
              /* The bottom of the first area */
              _buildLine(List.filled(months.length, 0), Colors.transparent),

              for (final (groupIndex, groupAreaTops) in areaTops.indexed)
                _buildLine(
                  groupAreaTops,
                  cardColor,
                  dotData: groupIndex == areaTops.length - 1
                      ? _buildShownMonthDot(theme, cardColor)
                      : const FlDotData(show: false),
                ),
            ],
            betweenBarsData: [
              for (final (groupIndex, group) in groups.indexed)
                BetweenBarsData(
                  fromIndex: groupIndex,
                  toIndex: groupIndex + 1,
                  color: group.colorIn(theme.brightness),
                ),
            ],
            gridData: FlGridData(
              drawVerticalLine: false,
              horizontalInterval: valueAxis.interval,
              getDrawingHorizontalLine: (_) => FlLine(
                color: theme.colorScheme.outlineVariant,
                strokeWidth: 1,
              ),
            ),
            extraLinesData: _buildChosenMonthLine(theme),
            borderData: FlBorderData(show: false),
            titlesData: _buildAxes(theme, valueAxis),
            lineTouchData: LineTouchData(
              handleBuiltInTouches: false,

              /* A touch anywhere on the chart shows the closest month */
              touchSpotThreshold: double.infinity,
              touchCallback: _onChartTouched,
            ),
          ),
        ),
      ),
    );
  }

  /// A tap shows the month tapped, a finger sliding over the chart shows the month under it.
  void _onChartTouched(FlTouchEvent event, LineTouchResponse? touchResponse) {
    final touchedSpot = touchResponse?.lineBarSpots?.firstOrNull;
    if (touchedSpot == null) {
      return;
    }

    if (event is FlTapUpEvent) {
      onMonthTapped(touchedSpot.spotIndex);
      return;
    }

    if (event is FlPanUpdateEvent || event is FlLongPressMoveUpdate) {
      onMonthSlid(touchedSpot.spotIndex);
    }
  }

  /*=======*/
  /* AREAS */
  /*=======*/
  /// The top of each area, month by month: the balance of its group, added to the balances of the groups under it.
  static List<List<double>> _areaTopsOf(
    List<WealthMonth> months,
    List<WealthGroup> groups,
  ) {
    final areaTops = <List<double>>[];
    var lowerAreaTops = List<double>.filled(months.length, 0);

    for (final group in groups) {
      final groupAreaTops = [
        for (final (monthIndex, month) in months.indexed)
          lowerAreaTops[monthIndex] + month.balanceOf(group),
      ];
      areaTops.add(groupAreaTops);
      lowerAreaTops = groupAreaTops;
    }

    return areaTops;
  }

  /// The line between two areas, drawn in [color], with the dots of [dotData].
  LineChartBarData _buildLine(
    List<double> values,
    Color color, {
    FlDotData dotData = const FlDotData(show: false),
  }) {
    return LineChartBarData(
      spots: [
        for (final (monthIndex, value) in values.indexed)
          FlSpot(monthIndex.toDouble(), value),
      ],
      color: color,
      barWidth: _gapBetweenAreas,
      dotData: dotData,
    );
  }

  /// A dot on the total of the month shown, at the top of the top area.
  FlDotData _buildShownMonthDot(ThemeData theme, Color cardColor) {
    final shownMonthDot = FlDotCirclePainter(
      radius: _shownMonthDotRadius,
      color: theme.colorScheme.onSurface,
      strokeWidth: _gapBetweenAreas,
      strokeColor: cardColor,
    );

    return FlDotData(
      checkToShowDot: (spot, _) => spot.x == shownMonthIndex,
      getDotPainter: (_, _, _, _) => shownMonthDot,
    );
  }

  /// A dashed line across the chart on the month chosen by the user, none while the card shows today.
  ExtraLinesData _buildChosenMonthLine(ThemeData theme) {
    final isOlderMonthChosen = shownMonthIndex != months.length - 1;

    return ExtraLinesData(
      /* Over the areas, but under the gaps between them and under the dot of the month */
      extraLinesOnTop: false,
      verticalLines: [
        if (isOlderMonthChosen)
          VerticalLine(
            x: shownMonthIndex.toDouble(),
            color: theme.colorScheme.onSurfaceVariant,
            strokeWidth: 1,
            dashArray: const [4, 4],
          ),
      ],
    );
  }

  /*======*/
  /* AXES */
  /*======*/
  /// Round amounts on the left, a few months at the bottom.
  FlTitlesData _buildAxes(ThemeData theme, WealthChartValueAxis valueAxis) {
    final axisTextStyle = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final labelledMonthIndexes = _labelledMonthIndexesOf(months.length);

    return FlTitlesData(
      topTitles: const AxisTitles(),
      rightTitles: const AxisTitles(),
      leftTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          reservedSize: _leftAxisWidth,
          interval: valueAxis.interval,

          /* The top of the chart has no line: its amount would float alone */
          maxIncluded: false,

          /* Each amount stays centered on its line, the lowest one included */
          getTitlesWidget: (value, meta) => SideTitleWidget(
            meta: meta,
            child: Text(
              WealthChartValueAxis.labelOf(value),
              style: axisTextStyle,
            ),
          ),
        ),
      ),
      bottomTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          reservedSize: _bottomAxisHeight,
          interval: 1,
          getTitlesWidget: (value, meta) {
            final monthIndex = value.round();
            if (!labelledMonthIndexes.contains(monthIndex)) {
              return const SizedBox.shrink();
            }

            return SideTitleWidget(
              meta: meta,
              fitInside: SideTitleFitInsideData.fromTitleMeta(meta),
              child: Text(
                formatDate(months[monthIndex].month, customFormat: 'MMM yy') ??
                    '',
                style: axisTextStyle,
              ),
            );
          },
        ),
      ),
    );
  }

  /// Indexes of the months named under the chart: the first and the last, and evenly spaced ones between them.
  static Set<int> _labelledMonthIndexesOf(int monthsCount) {
    const maximumLabelsCount = 4;
    final labelsCount = min(monthsCount, maximumLabelsCount);
    final lastMonthIndex = monthsCount - 1;

    return {
      for (var labelIndex = 0; labelIndex < labelsCount; labelIndex++)
        (lastMonthIndex * labelIndex / (labelsCount - 1)).round(),
    };
  }

  /// What the chart shows, for the screen readers.
  String _describe() {
    final firstMonth = formatDate(
      months.first.month,
      customFormat: 'MMMM yyyy',
    );

    return 'Évolution du patrimoine depuis $firstMonth : '
        'de ${formatBalance(months.first.total)} '
        'à ${formatBalance(months.last.total)} aujourd\'hui';
  }
}
