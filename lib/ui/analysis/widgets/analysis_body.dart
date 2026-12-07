import 'package:econoris_app/ui/analysis/view_models/analysis_tab_viewmodel.dart';
import 'package:econoris_app/ui/analysis/widgets/analysis_tab_bar.dart';
import 'package:econoris_app/ui/analysis/widgets/budget_tab.dart';
import 'package:econoris_app/ui/analysis/widgets/wealth_tab.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Body of the analysis screen: the tabs, then the tab chosen, the budget or the patrimony.
class AnalysisBody extends ConsumerWidget {
  const AnalysisBody({super.key, required this.onRetry});

  /// Loads the analysis again, after a failure.
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedTab = ref.watch(analysisTabProvider);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const AnalysisTabBar(),

        const SizedBox(height: 12),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: switch (selectedTab) {
            AnalysisTab.budget => BudgetTab(onRetry: onRetry),
            AnalysisTab.wealth => WealthTab(onRetry: onRetry),
          },
        ),

        const SizedBox(height: 24),
      ],
    );
  }
}
