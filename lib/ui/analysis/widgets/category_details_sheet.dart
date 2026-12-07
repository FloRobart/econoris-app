import 'package:econoris_app/ui/analysis/view_models/category_analysis.dart';
import 'package:econoris_app/ui/analysis/view_models/category_analysis_viewmodel.dart';
import 'package:econoris_app/ui/analysis/widgets/analysis_message.dart';
import 'package:econoris_app/ui/analysis/widgets/category_amount_summary.dart';
import 'package:econoris_app/ui/analysis/widgets/category_chart_palette.dart';
import 'package:econoris_app/ui/analysis/widgets/category_icon_badge.dart';
import 'package:econoris_app/ui/analysis/widgets/month_comparison_text.dart';
import 'package:econoris_app/ui/core/ui/categories/category_display.dart';
import 'package:econoris_app/ui/core/ui/operations/widgets/operations_list.dart';
import 'package:econoris_app/ui/core/ui/utils/format_amount.dart';
import 'package:econoris_app/ui/core/ui/utils/format_percent.dart';
import 'package:econoris_app/ui/core/ui/widgets/loading_widget.dart';
import 'package:econoris_app/ui/operations/view_models/operation_action.dart';
import 'package:econoris_app/ui/operations/view_models/operation_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Label of the operations of a main category that have no sub-category.
const String _withoutSubCategoryLabel = 'Sans sous-catégorie';

/// Sheet of the details of a category of the analysis: its sub-categories and its operations of the month.
/// It follows the analysis, so that an operation edited or deleted from the sheet updates it at once.
class CategoryDetailsSheet extends ConsumerWidget {
  const CategoryDetailsSheet({super.key, required this.categoryId});

  /// Id of the category, null for the operations whose category is unknown.
  final int? categoryId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncAnalysis = ref.watch(categoryAnalysisProvider);
    final operationViewModel = ref.read(operationViewModelProvider.notifier);

    /* The sheet stays open under the operation shown, edited or deleted: it keeps the context of the actions */
    final operationAction = OperationAction(
      operationViewModel.deleteOperation,
      operationViewModel.editOperation,
      context,
    );

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.75,
      minChildSize: 0.4,
      maxChildSize: 1,
      builder: (context, scrollController) {
        return ListView(
          controller: scrollController,
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
          children: [
            asyncAnalysis.when(
              data: (analysis) => _CategoryDetails(
                analysis: analysis,
                categoryId: categoryId,
                operationAction: operationAction,
              ),
              loading: () => const LoadingWidget(),
              error: (_, _) => const AnalysisMessage(
                icon: Icons.cloud_off_outlined,
                message: 'L\'analyse n\'a pas pu être chargée.',
              ),
            ),
          ],
        );
      },
    );
  }
}

/// The details of the category, once the analysis is loaded.
class _CategoryDetails extends StatelessWidget {
  const _CategoryDetails({
    required this.analysis,
    required this.categoryId,
    required this.operationAction,
  });

  final CategoryAnalysis analysis;
  final int? categoryId;
  final OperationAction operationAction;

  @override
  Widget build(BuildContext context) {
    final foundCategoryTotal = analysis.findCategoryTotal(categoryId);

    /* The last operations of the category may have been deleted, or moved to another category */
    if (foundCategoryTotal == null) {
      return const AnalysisMessage(
        icon: Icons.inbox_outlined,
        message: 'Cette catégorie n\'a plus d\'opération ce mois-ci.',
      );
    }

    final (:categoryTotal, :rank) = foundCategoryTotal;
    final color = CategoryChartPalette.colorOfRank(
      rank,
      Theme.of(context).brightness,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        _CategoryHeader(
          analysis: analysis,
          categoryTotal: categoryTotal,
          color: color,
        ),

        if (categoryTotal.hasSubCategories) ...[
          const SizedBox(height: 24),
          const _SectionTitle(title: 'Sous-catégories'),
          for (final subCategoryAmount in categoryTotal.subCategoryAmounts)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: CategoryAmountSummary(
                label: _subCategoryLabelOf(subCategoryAmount, categoryTotal),
                amount: subCategoryAmount.amount,
                share: categoryTotal.shareOf(subCategoryAmount.amount),
                color: color,
                operationsCount: subCategoryAmount.operationsCount,
              ),
            ),
        ],

        const SizedBox(height: 24),

        const _SectionTitle(title: 'Opérations du mois'),

        const SizedBox(height: 8),

        OperationsList(
          operations: categoryTotal.operations,
          operationAction: operationAction,
        ),
      ],
    );
  }

  /// The label of a sub-category of [categoryTotal]: the operations of the main category itself have none.
  static String _subCategoryLabelOf(
    CategoryAmount subCategoryAmount,
    CategoryTotal categoryTotal,
  ) {
    final subCategory = subCategoryAmount.category;
    if (subCategory?.id == categoryTotal.category?.id) {
      return _withoutSubCategoryLabel;
    }

    return subCategory?.label ?? unknownCategoryLabel;
  }
}

/// Header of the sheet: the category, its amount and its share of the month, and its change since the previous month.
class _CategoryHeader extends StatelessWidget {
  const _CategoryHeader({
    required this.analysis,
    required this.categoryTotal,
    required this.color,
  });

  final CategoryAnalysis analysis;
  final CategoryTotal categoryTotal;

  /// Color of the category in the chart.
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final mutedTextStyle = theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    final share = formatShare(analysis.shareOf(categoryTotal.amount));

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CategoryIconBadge(category: categoryTotal.category, color: color),

        const SizedBox(width: 12),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                categoryTotal.category?.label ?? unknownCategoryLabel,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                '${formatAmount(categoryTotal.amount)} · $share ${_ofTheFlow(analysis.cashFlow)}',
                style: mutedTextStyle,
              ),

              if (categoryTotal.previousMonthAmount != 0) ...[
                const SizedBox(height: 2),
                Text(
                  'Mois précédent : ${formatAmount(categoryTotal.previousMonthAmount)}',
                  style: mutedTextStyle,
                ),
              ],

              if (analysis.canCompareWithPreviousMonth) ...[
                const SizedBox(height: 4),
                MonthComparisonText(
                  change: categoryTotal.changeFromPreviousMonth,
                  cashFlow: analysis.cashFlow,
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  /// What the share is a share of: "45 % des dépenses".
  static String _ofTheFlow(CashFlow cashFlow) {
    return switch (cashFlow) {
      CashFlow.expenses => 'des dépenses',
      CashFlow.incomes => 'des revenus',
    };
  }
}

/// Title of a section of the sheet.
class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Text(
      title,
      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
    );
  }
}
