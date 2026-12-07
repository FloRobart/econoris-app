import 'package:econoris_app/ui/analysis/view_models/wealth_analysis.dart';
import 'package:econoris_app/ui/analysis/widgets/analysis_card_title.dart';
import 'package:econoris_app/ui/analysis/widgets/analysis_notice.dart';
import 'package:econoris_app/ui/analysis/widgets/wealth_evolution_chart.dart';
import 'package:econoris_app/ui/analysis/widgets/wealth_group_legend.dart';
import 'package:econoris_app/ui/analysis/widgets/wealth_net_deposit_text.dart';
import 'package:econoris_app/ui/core/ui/utils/format_amount.dart';
import 'package:econoris_app/ui/core/ui/utils/format_date.dart';
import 'package:flutter/material.dart';

/// Card of the patrimony: its total today, its change month by month, and how it was rebuilt.
/// Tapping a month of the chart, or sliding the finger over the chart, shows the patrimony at the end of that month.
class WealthOverviewCard extends StatefulWidget {
  const WealthOverviewCard({super.key, required this.analysis});

  /// The patrimony, with at least one operation.
  final WealthAnalysis analysis;

  @override
  State<WealthOverviewCard> createState() => _WealthOverviewCardState();
}

class _WealthOverviewCardState extends State<WealthOverviewCard> {
  /// Index of the month chosen by the user, or null to show today.
  int? _chosenMonthIndex;

  @override
  void didUpdateWidget(WealthOverviewCard oldWidget) {
    super.didUpdateWidget(oldWidget);

    /* An operation added, edited or deleted rebuilds the months: the chosen one may not match anymore */
    if (oldWidget.analysis != widget.analysis) {
      _chosenMonthIndex = null;
    }
  }

  /// Index of the current month, the last one of the chart.
  int get _currentMonthIndex => widget.analysis.months.length - 1;

  /// Tapping a month shows it. Tapping it again, or tapping the current month, shows today again.
  void _onMonthTapped(int monthIndex) {
    final isChosenMonthTapped = monthIndex == _chosenMonthIndex;

    setState(() {
      _chosenMonthIndex = isChosenMonthTapped
          ? null
          : _chosenIndexOf(monthIndex);
    });
  }

  /// Sliding the finger over the chart shows the month under the finger.
  void _onMonthSlid(int monthIndex) {
    setState(() => _chosenMonthIndex = _chosenIndexOf(monthIndex));
  }

  void _showToday() {
    setState(() => _chosenMonthIndex = null);
  }

  /// [monthIndex], or null for the current month, which the card shows as today.
  int? _chosenIndexOf(int monthIndex) {
    if (monthIndex == _currentMonthIndex) {
      return null;
    }

    return monthIndex;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final analysis = widget.analysis;
    final shownMonthIndex = _chosenMonthIndex ?? _currentMonthIndex;
    final shownMonth = analysis.months[shownMonthIndex];
    final groups = [
      for (final groupBalance in analysis.groupBalances) groupBalance.group,
    ];

    return SizedBox(
      width: double.infinity,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AnalysisCardTitle(
                title: 'Patrimoine reconstitué',
                icon: Icons.account_balance_outlined,
              ),

              const SizedBox(height: 4),

              _ShownMonthLine(
                chosenMonth: _chosenMonthIndex == null
                    ? null
                    : shownMonth.month,
                onShowToday: _showToday,
              ),

              Text(
                formatBalance(shownMonth.total),
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),

              const SizedBox(height: 2),

              WealthNetDepositText(
                month: shownMonth,
                isCurrentMonth: shownMonthIndex == _currentMonthIndex,
              ),

              const SizedBox(height: 16),

              WealthGroupLegend(groups: groups, month: shownMonth),

              const SizedBox(height: 16),

              WealthEvolutionChart(
                months: analysis.months,
                groups: groups,
                shownMonthIndex: shownMonthIndex,
                onMonthTapped: _onMonthTapped,
                onMonthSlid: _onMonthSlid,
              ),

              const SizedBox(height: 16),

              AnalysisNotice(_reconstructionNoticeOf(analysis)),
            ],
          ),
        ),
      ),
    );
  }

  /// How the patrimony was rebuilt, and what it leaves out.
  static String _reconstructionNoticeOf(WealthAnalysis analysis) {
    final firstDay = formatDate(
      analysis.firstOperationDate,
      customFormat: 'dd MMMM yyyy',
    );

    return 'Sommes versées moins sommes retirées depuis le $firstDay. '
        'Les intérêts et les plus-values restés sur les comptes n\'y sont pas.';
  }
}

/// When the total is taken: today, or at the end of the month chosen in the chart, with a button back to today.
/// The line keeps the same height in both cases, so that the card does not jump.
class _ShownMonthLine extends StatelessWidget {
  const _ShownMonthLine({required this.chosenMonth, required this.onShowToday});

  static const double _lineHeight = 32;

  /// First day of the month chosen in the chart, or null for today.
  final DateTime? chosenMonth;

  final VoidCallback onShowToday;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final chosenMonth = this.chosenMonth;

    return SizedBox(
      height: _lineHeight,
      child: Row(
        children: [
          Expanded(
            child: Text(
              chosenMonth == null
                  ? 'Aujourd\'hui'
                  : 'Fin ${formatDate(chosenMonth, customFormat: 'MMMM yyyy')}',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),

          if (chosenMonth != null)
            TextButton.icon(
              onPressed: onShowToday,
              icon: const Icon(Icons.undo, size: 18),
              label: const Text('Aujourd\'hui'),
              style: TextButton.styleFrom(
                visualDensity: VisualDensity.compact,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
            ),
        ],
      ),
    );
  }
}
