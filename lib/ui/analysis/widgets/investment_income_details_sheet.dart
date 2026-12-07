import 'package:econoris_app/ui/analysis/view_models/investment_income.dart';
import 'package:econoris_app/ui/analysis/view_models/wealth_analysis_viewmodel.dart';
import 'package:econoris_app/ui/analysis/widgets/analysis_details_sheet.dart';
import 'package:econoris_app/ui/analysis/widgets/analysis_message.dart';
import 'package:econoris_app/ui/analysis/widgets/wealth_display.dart';
import 'package:econoris_app/ui/core/ui/utils/format_amount.dart';
import 'package:econoris_app/ui/core/ui/utils/format_date.dart';
import 'package:econoris_app/ui/operations/view_models/operation_action.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Sheet of the details of the dividends and of the interests paid to the account: their totals and their operations.
class InvestmentIncomeDetailsSheet extends ConsumerWidget {
  const InvestmentIncomeDetailsSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AnalysisDetailsSheet(
      asyncAnalysis: ref.watch(wealthAnalysisProvider),
      detailsBuilder: (analysis, operationAction) => _InvestmentIncomeDetails(
        investmentIncome: analysis.investmentIncome,
        operationAction: operationAction,
      ),
    );
  }
}

/// The details of the dividends and of the interests, once the patrimony is rebuilt.
class _InvestmentIncomeDetails extends StatelessWidget {
  const _InvestmentIncomeDetails({
    required this.investmentIncome,
    required this.operationAction,
  });

  /// The dividends and the interests, null when none is left.
  final InvestmentIncome? investmentIncome;

  final OperationAction operationAction;

  @override
  Widget build(BuildContext context) {
    final investmentIncome = this.investmentIncome;

    /* The last operations may have been deleted, or moved to another category */
    if (investmentIncome == null) {
      return const AnalysisMessage(
        icon: Icons.inbox_outlined,
        message: 'Aucun intérêt ni dividende reçu.',
      );
    }

    final firstDay = formatDate(
      investmentIncome.firstOperationDate,
      customFormat: 'dd MMMM yyyy',
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        AnalysisDetailsHeader(
          badge: const InvestmentIncomeBadge(),
          title: investmentIncomeLabel,
          details: [
            AnalysisDetailsLine(
              '${formatAmount(investmentIncome.totalAmount)} reçus depuis le $firstDay',
            ),
            AnalysisDetailsLine(
              '${formatAmount(investmentIncome.recentAmount)} sur les ${InvestmentIncome.recentMonthsCount} derniers mois',
            ),
            const AnalysisDetailsLine(
              'Versés sur le compte, ils ne sont pas comptés dans le patrimoine.',
            ),
          ],
        ),

        const SizedBox(height: 24),

        AnalysisDetailsOperations(
          title: 'Opérations',
          operations: investmentIncome.operations,
          operationAction: operationAction,
        ),
      ],
    );
  }
}
