import 'package:econoris_app/ui/analysis/view_models/investment_income.dart';
import 'package:econoris_app/ui/analysis/widgets/analysis_details_sheet.dart';
import 'package:econoris_app/ui/analysis/widgets/analysis_tile.dart';
import 'package:econoris_app/ui/analysis/widgets/investment_income_details_sheet.dart';
import 'package:econoris_app/ui/analysis/widgets/wealth_display.dart';
import 'package:econoris_app/ui/core/ui/utils/format_amount.dart';
import 'package:econoris_app/ui/core/ui/utils/format_operations_count.dart';
import 'package:flutter/material.dart';

/// The dividends and the interests paid to the account: their total and their total of the last months,
/// out of the patrimony. Tapping it opens their operations.
class InvestmentIncomeTile extends StatelessWidget {
  const InvestmentIncomeTile({super.key, required this.investmentIncome});

  final InvestmentIncome investmentIncome;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final mutedTextStyle = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );

    return AnalysisTile(
      leading: const InvestmentIncomeBadge(),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Total reçu',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(width: 8),

              Text(
                formatAmount(investmentIncome.totalAmount),
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),

          const SizedBox(height: 4),

          Text(
            '${formatAmount(investmentIncome.recentAmount)} sur les ${InvestmentIncome.recentMonthsCount} derniers mois',
            style: mutedTextStyle,
          ),

          const SizedBox(height: 2),

          Text(
            '${formatOperationsCount(investmentIncome.operations.length)} · hors patrimoine',
            style: mutedTextStyle,
          ),
        ],
      ),
      onTap: () => showAnalysisDetailsSheet(
        context,
        const InvestmentIncomeDetailsSheet(),
      ),
    );
  }
}
