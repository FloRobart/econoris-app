import 'package:econoris_app/ui/analysis/view_models/category_analysis.dart';
import 'package:econoris_app/ui/analysis/view_models/category_analysis_viewmodel.dart';
import 'package:econoris_app/ui/analysis/widgets/analysis_message.dart';
import 'package:econoris_app/ui/analysis/widgets/analysis_section_title.dart';
import 'package:econoris_app/ui/analysis/widgets/cash_flow_switch.dart';
import 'package:econoris_app/ui/analysis/widgets/category_breakdown_card.dart';
import 'package:econoris_app/ui/analysis/widgets/category_total_list.dart';
import 'package:econoris_app/ui/core/ui/widgets/loading_widget.dart';
import 'package:econoris_app/ui/operations/widgets/month_change_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Tab of the budget: the month and the flow analysed, then their analysis by category.
class BudgetTab extends ConsumerWidget {
  const BudgetTab({super.key, required this.onRetry});

  /// Loads the analysis again, after a failure.
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncAnalysis = ref.watch(categoryAnalysisProvider);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        /* The month is shared with the home screen: changing it here changes it there too */
        const MonthChangeCard(),

        const SizedBox(height: 12),

        const CashFlowSwitch(),

        const SizedBox(height: 12),

        asyncAnalysis.when(
          data: (analysis) => _BudgetContent(analysis: analysis),
          loading: () => const LoadingWidget(),
          error: (_, _) => AnalysisMessage(
            icon: Icons.cloud_off_outlined,
            message: 'L\'analyse n\'a pas pu être chargée.',
            onRetry: onRetry,
          ),
        ),
      ],
    );
  }
}

/// The analysis of the month: its chart, then the list of its categories.
class _BudgetContent extends StatelessWidget {
  const _BudgetContent({required this.analysis});

  final CategoryAnalysis analysis;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CategoryBreakdownCard(analysis: analysis),

        if (!analysis.isEmpty) ...[
          const SizedBox(height: 24),
          const AnalysisSectionTitle(
            title: 'Détail par catégorie',
            icon: Icons.format_list_bulleted,
          ),
          const SizedBox(height: 8),
          CategoryTotalList(analysis: analysis),
        ],
      ],
    );
  }
}
