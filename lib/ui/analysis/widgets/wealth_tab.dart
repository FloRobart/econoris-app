import 'dart:async';

import 'package:econoris_app/ui/analysis/view_models/wealth_analysis.dart';
import 'package:econoris_app/ui/analysis/view_models/wealth_analysis_viewmodel.dart';
import 'package:econoris_app/ui/analysis/widgets/analysis_message.dart';
import 'package:econoris_app/ui/analysis/widgets/analysis_section_title.dart';
import 'package:econoris_app/ui/analysis/widgets/investment_income_tile.dart';
import 'package:econoris_app/ui/analysis/widgets/wealth_display.dart';
import 'package:econoris_app/ui/analysis/widgets/wealth_group_list.dart';
import 'package:econoris_app/ui/analysis/widgets/wealth_overview_card.dart';
import 'package:econoris_app/ui/operations/view_models/operation_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Tab of the patrimony: the money put in savings, in investments and in loans to relatives,
/// rebuilt from the whole history of the operations, then the income that the patrimony paid.
class WealthTab extends ConsumerStatefulWidget {
  const WealthTab({super.key, required this.onRetry});

  /// Loads the analysis again, after a failure.
  final VoidCallback onRetry;

  @override
  ConsumerState<WealthTab> createState() => _WealthTabState();
}

class _WealthTabState extends ConsumerState<WealthTab> {
  @override
  void initState() {
    super.initState();

    /* The patrimony is rebuilt from every operation: the rest of the history is loaded once the tab opens */
    unawaited(ref.read(operationViewModelProvider.notifier).loadWholeHistory());
  }

  @override
  Widget build(BuildContext context) {
    final asyncAnalysis = ref.watch(wealthAnalysisProvider);

    return asyncAnalysis.when(
      data: (analysis) => _WealthContent(analysis: analysis),
      loading: () => const _WholeHistoryLoadingIndicator(),
      error: (_, _) => AnalysisMessage(
        icon: Icons.cloud_off_outlined,
        message: 'Le patrimoine n\'a pas pu être chargé.',
        onRetry: widget.onRetry,
      ),
    );
  }
}

/// Shown while the whole history loads, which takes longer than the operations of a month.
class _WholeHistoryLoadingIndicator extends StatelessWidget {
  const _WholeHistoryLoadingIndicator();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(),

          const SizedBox(height: 16),

          Text(
            'Chargement de tout l\'historique des opérations…',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

/// The patrimony once rebuilt: its card, its split by category, then the dividends and the interests.
class _WealthContent extends StatelessWidget {
  const _WealthContent({required this.analysis});

  final WealthAnalysis analysis;

  @override
  Widget build(BuildContext context) {
    final investmentIncome = analysis.investmentIncome;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (analysis.isEmpty)
          const AnalysisMessage(
            icon: Icons.savings_outlined,
            message: 'Aucune opération d\'épargne, d\'investissement ou de prêt à un proche pour l\'instant.',
          ),

        if (!analysis.isEmpty) ...[
          WealthOverviewCard(analysis: analysis),
          const SizedBox(height: 24),
          const AnalysisSectionTitle(
            title: 'Répartition du patrimoine',
            icon: Icons.format_list_bulleted,
          ),
          const SizedBox(height: 8),
          WealthGroupList(analysis: analysis),
        ],

        /* The income is out of the patrimony: it comes after it, even without any patrimony */
        if (investmentIncome != null) ...[
          const SizedBox(height: 24),
          const AnalysisSectionTitle(
            title: investmentIncomeLabel,
            icon: Icons.payments_outlined,
          ),
          const SizedBox(height: 8),
          InvestmentIncomeTile(investmentIncome: investmentIncome),
        ],
      ],
    );
  }
}
