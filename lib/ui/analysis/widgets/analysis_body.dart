import 'package:econoris_app/ui/analysis/view_models/category_analysis.dart';
import 'package:econoris_app/ui/analysis/view_models/category_analysis_viewmodel.dart';
import 'package:econoris_app/ui/analysis/widgets/analysis_message.dart';
import 'package:econoris_app/ui/analysis/widgets/cash_flow_switch.dart';
import 'package:econoris_app/ui/analysis/widgets/category_breakdown_card.dart';
import 'package:econoris_app/ui/analysis/widgets/category_total_list.dart';
import 'package:econoris_app/ui/core/ui/widgets/loading_widget.dart';
import 'package:econoris_app/ui/operations/widgets/month_change_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Body of the analysis screen: the month and the flow analysed, then their analysis by category.
class AnalysisBody extends ConsumerWidget {
  const AnalysisBody({super.key, required this.onRetry});

  /// Loads the analysis again, after a failure.
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncAnalysis = ref.watch(categoryAnalysisProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          /* The month is shared with the home screen: changing it here changes it there too */
          const MonthChangeCard(),

          const SizedBox(height: 12),

          const CashFlowSwitch(),

          const SizedBox(height: 12),

          asyncAnalysis.when(
            data: (analysis) => _AnalysisContent(analysis: analysis),
            loading: () => const LoadingWidget(),
            error: (_, _) => AnalysisMessage(
              icon: Icons.cloud_off_outlined,
              message: 'L\'analyse n\'a pas pu être chargée.',
              onRetry: onRetry,
            ),
          ),

          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

/// The analysis of the month: its chart, then the list of its categories.
class _AnalysisContent extends StatelessWidget {
  const _AnalysisContent({required this.analysis});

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
          const _SectionTitle(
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

/// Title of a section of the analysis, in the style of the sections of the other screens.
class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, required this.icon});

  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final titleColor = theme.colorScheme.primary;

    return Row(
      children: [
        Icon(
          icon,
          color: titleColor,
          size: (theme.textTheme.titleLarge?.fontSize ?? 22) + 2,
        ),

        const SizedBox(width: 8),

        Expanded(
          child: Text(
            title,
            style: theme.textTheme.titleLarge?.copyWith(
              color: titleColor,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ],
    );
  }
}
