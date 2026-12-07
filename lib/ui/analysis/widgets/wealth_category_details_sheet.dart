import 'package:econoris_app/ui/analysis/view_models/wealth_analysis.dart';
import 'package:econoris_app/ui/analysis/view_models/wealth_analysis_viewmodel.dart';
import 'package:econoris_app/ui/analysis/view_models/wealth_balances.dart';
import 'package:econoris_app/ui/analysis/widgets/analysis_details_sheet.dart';
import 'package:econoris_app/ui/analysis/widgets/analysis_message.dart';
import 'package:econoris_app/ui/analysis/widgets/wealth_display.dart';
import 'package:econoris_app/ui/core/ui/utils/format_amount.dart';
import 'package:econoris_app/ui/core/ui/utils/format_date.dart';
import 'package:econoris_app/ui/core/ui/utils/format_percent.dart';
import 'package:econoris_app/ui/operations/view_models/operation_action.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Sheet of the details of a category of the patrimony: the money put in and taken back out, and every operation.
class WealthCategoryDetailsSheet extends ConsumerWidget {
  const WealthCategoryDetailsSheet({super.key, required this.categoryId});

  final int categoryId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AnalysisDetailsSheet(
      asyncAnalysis: ref.watch(wealthAnalysisProvider),
      detailsBuilder: (analysis, operationAction) => _WealthCategoryDetails(
        analysis: analysis,
        categoryId: categoryId,
        operationAction: operationAction,
      ),
    );
  }
}

/// The details of the category, once the patrimony is rebuilt.
class _WealthCategoryDetails extends StatelessWidget {
  const _WealthCategoryDetails({
    required this.analysis,
    required this.categoryId,
    required this.operationAction,
  });

  final WealthAnalysis analysis;
  final int categoryId;
  final OperationAction operationAction;

  @override
  Widget build(BuildContext context) {
    final categoryBalance = analysis.findCategoryBalance(categoryId);

    /* The last operations of the category may have been deleted, or moved to another category */
    if (categoryBalance == null) {
      return const AnalysisMessage(
        icon: Icons.inbox_outlined,
        message: 'Cette catégorie n\'a plus d\'opération.',
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        _WealthCategoryHeader(
          analysis: analysis,
          categoryBalance: categoryBalance,
        ),

        const SizedBox(height: 24),

        AnalysisDetailsOperations(
          title: 'Opérations',
          operations: categoryBalance.operations,
          operationAction: operationAction,
        ),
      ],
    );
  }
}

/// Header of the sheet: the category, its money and its share of the patrimony,
/// the money put in and taken back out, and the day of its first operation.
class _WealthCategoryHeader extends StatelessWidget {
  const _WealthCategoryHeader({
    required this.analysis,
    required this.categoryBalance,
  });

  final WealthAnalysis analysis;
  final WealthCategoryBalance categoryBalance;

  @override
  Widget build(BuildContext context) {
    final group = categoryBalance.group;
    final balance = categoryBalance.balance;
    final firstDay = formatDate(
      categoryBalance.firstOperationDate,
      customFormat: 'dd MMMM yyyy',
    );

    return AnalysisDetailsHeader(
      badge: WealthCategoryBadge(categoryBalance: categoryBalance),
      title: wealthCategoryLabelOf(categoryBalance),
      details: [
        AnalysisDetailsLine(
          '${formatBalance(balance)} · ${formatShare(analysis.shareOf(balance))} du patrimoine',
        ),
        AnalysisDetailsLine(
          '${group.depositLabel} : ${formatBalance(categoryBalance.depositedAmount)} · '
          '${group.withdrawalLabel} : ${formatBalance(categoryBalance.withdrawnAmount)}',
        ),
        AnalysisDetailsLine('Depuis le $firstDay'),
      ],
    );
  }
}
