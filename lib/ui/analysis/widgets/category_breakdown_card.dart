import 'package:econoris_app/ui/analysis/view_models/category_analysis.dart';
import 'package:econoris_app/ui/analysis/widgets/analysis_message.dart';
import 'package:econoris_app/ui/analysis/widgets/category_donut_chart.dart';
import 'package:econoris_app/ui/analysis/widgets/month_comparison_text.dart';
import 'package:econoris_app/ui/core/ui/utils/format_amount.dart';
import 'package:econoris_app/ui/core/ui/utils/format_date.dart';
import 'package:flutter/material.dart';

/// Card of the analysis of the month: the donut of the totals by category, the comparison
/// with the previous month, and the money that the analysis leaves out.
class CategoryBreakdownCard extends StatelessWidget {
  const CategoryBreakdownCard({super.key, required this.analysis});

  final CategoryAnalysis analysis;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _CardTitle(cashFlow: analysis.cashFlow),

              const SizedBox(height: 4),

              _PeriodText(
                startDate: analysis.startDate,
                endDate: analysis.endDate,
              ),

              const SizedBox(height: 16),

              if (analysis.isEmpty)
                AnalysisMessage(
                  icon: Icons.pie_chart_outline,
                  message: _emptyMonthMessageOf(analysis.cashFlow),
                ),

              if (!analysis.isEmpty) CategoryDonutChart(analysis: analysis),

              if (analysis.canCompareWithPreviousMonth) ...[
                const SizedBox(height: 16),
                _PreviousMonthComparison(analysis: analysis),
              ],

              /* The total can be lower than the money that left the account: the card tells why */
              if (analysis.leftOutAmount != 0) ...[
                const SizedBox(height: 16),
                _LeftOutNotice(analysis: analysis),
              ],
            ],
          ),
        ),
      ),
    );
  }

  static String _emptyMonthMessageOf(CashFlow cashFlow) {
    return switch (cashFlow) {
      CashFlow.expenses => 'Aucune dépense ce mois-ci',
      CashFlow.incomes => 'Aucun revenu ce mois-ci',
    };
  }
}

/// Title of the card, which names the flow analysed.
class _CardTitle extends StatelessWidget {
  const _CardTitle({required this.cashFlow});

  final CashFlow cashFlow;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Icon(
          Icons.pie_chart_outline,
          size: 20,
          color: theme.colorScheme.primary,
        ),

        const SizedBox(width: 8),

        Expanded(
          child: Text(
            _titleOf(cashFlow),
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }

  static String _titleOf(CashFlow cashFlow) {
    return switch (cashFlow) {
      CashFlow.expenses => 'Dépenses par catégorie',
      CashFlow.incomes => 'Revenus par catégorie',
    };
  }
}

/// First and last days of the financial month analysed: "Du 01 décembre 2026 au 31 décembre 2026".
class _PeriodText extends StatelessWidget {
  const _PeriodText({required this.startDate, required this.endDate});

  final DateTime startDate;
  final DateTime endDate;

  @override
  Widget build(BuildContext context) {
    final boldTextStyle = Theme.of(
      context,
    ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold);

    return Text.rich(
      TextSpan(
        children: [
          const TextSpan(text: 'Du '),
          TextSpan(text: _formatDay(startDate), style: boldTextStyle),
          const TextSpan(text: ' au '),
          TextSpan(text: _formatDay(endDate), style: boldTextStyle),
        ],
      ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }

  static String _formatDay(DateTime day) {
    return formatDate(day, customFormat: 'dd MMMM yyyy') ?? '';
  }
}

/// Total of the previous month, and the change of the month since then.
class _PreviousMonthComparison extends StatelessWidget {
  const _PreviousMonthComparison({required this.analysis});

  final CategoryAnalysis analysis;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: double.infinity,
      child: Wrap(
        alignment: WrapAlignment.center,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 12,
        runSpacing: 4,
        children: [
          Text.rich(
            TextSpan(
              children: [
                const TextSpan(text: 'Mois précédent : '),
                TextSpan(
                  text: formatAmount(analysis.previousMonthTotal),
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            style: theme.textTheme.bodyMedium,
          ),
          MonthComparisonText(
            change: analysis.changeFromPreviousMonth,
            cashFlow: analysis.cashFlow,
            namesPreviousMonth: false,
          ),
        ],
      ),
    );
  }
}

/// What the analysis leaves out of the flow, and how much: the money moved between accounts,
/// which is neither spent nor earned.
class _LeftOutNotice extends StatelessWidget {
  const _LeftOutNotice({required this.analysis});

  final CategoryAnalysis analysis;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final mutedColor = theme.colorScheme.onSurfaceVariant;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.info_outline, size: 18, color: mutedColor),

        const SizedBox(width: 8),

        Expanded(
          child: Text(
            '${_leftOutCategoriesOf(analysis.cashFlow)} : ${formatAmount(analysis.leftOutAmount)}',
            style: theme.textTheme.bodySmall?.copyWith(color: mutedColor),
          ),
        ),
      ],
    );
  }

  /// The categories left out, as the money management index leaves them out of the expenses.
  static String _leftOutCategoriesOf(CashFlow cashFlow) {
    return switch (cashFlow) {
      CashFlow.expenses =>
        'Hors épargne, investissements, virements internes, prêts à des proches et corrections de revenus',
      CashFlow.incomes =>
        'Hors épargne, investissements, virements internes et prêts à des proches',
    };
  }
}
