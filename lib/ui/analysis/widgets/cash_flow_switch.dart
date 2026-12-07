import 'package:econoris_app/ui/analysis/view_models/category_analysis.dart';
import 'package:econoris_app/ui/analysis/view_models/category_analysis_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Switch between the analysis of the expenses and the analysis of the incomes.
class CashFlowSwitch extends ConsumerWidget {
  const CashFlowSwitch({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCashFlow = ref.watch(analysisCashFlowProvider);

    return SizedBox(
      width: double.infinity,
      child: SegmentedButton<CashFlow>(
        segments: const [
          ButtonSegment(
            value: CashFlow.expenses,
            icon: Icon(Icons.trending_down),
            label: Text('Dépenses'),
          ),
          ButtonSegment(
            value: CashFlow.incomes,
            icon: Icon(Icons.trending_up),
            label: Text('Revenus'),
          ),
        ],
        selected: {selectedCashFlow},

        /* The icon of each flow stays: a check mark would replace it */
        showSelectedIcon: false,
        onSelectionChanged: (selectedCashFlows) => ref
            .read(analysisCashFlowProvider.notifier)
            .select(selectedCashFlows.single),
      ),
    );
  }
}
