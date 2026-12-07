import 'package:econoris_app/domain/models/operations/operation.dart';
import 'package:econoris_app/ui/analysis/widgets/analysis_message.dart';
import 'package:econoris_app/ui/core/ui/operations/widgets/operations_list.dart';
import 'package:econoris_app/ui/core/ui/widgets/loading_widget.dart';
import 'package:econoris_app/ui/operations/view_models/operation_action.dart';
import 'package:econoris_app/ui/operations/view_models/operation_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Opens a sheet of details of the analysis, such as [AnalysisDetailsSheet], over the screen.
Future<void> showAnalysisDetailsSheet(BuildContext context, Widget sheet) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (_) => sheet,
  );
}

/// Frame of a sheet of details of the analysis: it can be dragged up to the whole screen,
/// and shows its details once the analysis is loaded.
///
/// The sheet follows the analysis, so that an operation edited or deleted from the sheet updates it at once.
class AnalysisDetailsSheet<AnalysisT> extends ConsumerWidget {
  const AnalysisDetailsSheet({
    super.key,
    required this.asyncAnalysis,
    required this.detailsBuilder,
  });

  final AsyncValue<AnalysisT> asyncAnalysis;

  /// Builds the details from the loaded analysis, with the actions on the operations that they list.
  final Widget Function(AnalysisT analysis, OperationAction operationAction)
  detailsBuilder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
              data: (analysis) => detailsBuilder(analysis, operationAction),
              loading: () => const LoadingWidget(),
              error: (_, _) => const AnalysisMessage(
                icon: Icons.cloud_off_outlined,
                message: 'Les détails n\'ont pas pu être chargés.',
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Header of a sheet of details: the badge of what the sheet details, its name, then its details.
class AnalysisDetailsHeader extends StatelessWidget {
  const AnalysisDetailsHeader({
    super.key,
    required this.badge,
    required this.title,
    required this.details,
  });

  final Widget badge;
  final String title;

  /// The lines under the title.
  final List<Widget> details;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        badge,

        const SizedBox(width: 12),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),

              const SizedBox(height: 4),

              ...details,
            ],
          ),
        ),
      ],
    );
  }
}

/// A line of details under the title of a sheet, written in a muted color.
class AnalysisDetailsLine extends StatelessWidget {
  const AnalysisDetailsLine(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 2),
      child: Text(
        text,
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
  }
}

/// Title of a section of a sheet of details.
class AnalysisDetailsSectionTitle extends StatelessWidget {
  const AnalysisDetailsSectionTitle(this.title, {super.key});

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

/// The operations of a sheet of details, the most recent first, after the title of their section.
class AnalysisDetailsOperations extends StatelessWidget {
  const AnalysisDetailsOperations({
    super.key,
    required this.title,
    required this.operations,
    required this.operationAction,
  });

  final String title;
  final List<Operation> operations;
  final OperationAction operationAction;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        AnalysisDetailsSectionTitle(title),

        const SizedBox(height: 8),

        OperationsList(
          operations: operations,
          operationAction: operationAction,
        ),
      ],
    );
  }
}
