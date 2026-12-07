import 'package:econoris_app/ui/analysis/widgets/analysis_body.dart';
import 'package:econoris_app/ui/core/ui/categories/view_models/category_viewmodel.dart';
import 'package:econoris_app/ui/core/ui/widgets/base_app.dart';
import 'package:econoris_app/ui/operations/view_models/operation_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Screen of the analysis by category of the expenses, or of the incomes, of a month.
class AnalysisScreen extends ConsumerWidget {
  const AnalysisScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    /// Loads the operations again, and the categories too when they could not be loaded.
    Future<void> reloadAnalysis() async {
      final haveCategoriesFailed = ref.read(categoryViewModelProvider).hasError;

      await Future.wait([
        ref.read(operationViewModelProvider.notifier).refresh(),
        if (haveCategoriesFailed)
          ref.read(categoryViewModelProvider.notifier).refresh(),
      ]);
    }

    return BaseApp(
      onRefresh: reloadAnalysis,
      body: AnalysisBody(onRetry: reloadAnalysis),
    );
  }
}
