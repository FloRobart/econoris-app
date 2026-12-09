import 'package:econoris_app/ui/core/themes/theme.dart';
import 'package:econoris_app/ui/core/ui/operations/widgets/collapsible_operations_section.dart';
import 'package:econoris_app/ui/core/ui/operations/widgets/load_older_operations_button.dart';
import 'package:econoris_app/ui/core/ui/operations/widgets/operation_management_index.dart';
import 'package:econoris_app/ui/core/ui/operations/widgets/operation_monthly_stats.dart';
import 'package:econoris_app/ui/core/ui/operations/widgets/operations_list.dart';
import 'package:econoris_app/ui/home/view_models/home_body_viewmodel.dart';
import 'package:econoris_app/ui/notifications/widgets/notification_invitation_card.dart';
import 'package:econoris_app/ui/operations/view_models/loaded_operations.dart';
import 'package:econoris_app/ui/operations/view_models/operation_action.dart';
import 'package:econoris_app/ui/operations/view_models/operation_viewmodel.dart';
import 'package:econoris_app/ui/operations/widgets/month_change_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Corp de l'écran d'accueil de l'application.
class HomeBody extends ConsumerWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<LoadedOperations> asyncOperations = ref.watch(
      operationViewModelProvider,
    );

    OperationAction operationAction = OperationAction(
      ref.read(operationViewModelProvider.notifier).deleteOperation,
      ref.read(operationViewModelProvider.notifier).editOperation,
      context,
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        /* Until the user enables the notifications, or puts it off */
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: NotificationInvitationCard(),
        ),

        /* The month of the statistics, shared with the analysis screen */
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: const MonthChangeCard(),
        ),

        const SizedBox(height: 12),

        /// Affiche l'index de gestion d'argent
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: const OperationManagementIndex(),
        ),

        const SizedBox(height: 12),

        /// Affiche des statistiques mensuelles sur les opérations
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: const OperationMonthlyStats(),
        ),

        const SizedBox(height: 32),

        /// Opérations à venir, repliées par défaut
        CollapsibleOperationsSection(
          title: 'Opérations à venir',
          icon: Icons.hourglass_empty_outlined,
          iconColor: AppTheme.infoColor,
          initiallyExpanded: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: asyncOperations.when(
                  data: (loadedOperations) {
                    HomeBodyViewmodel homeViewmodel = HomeBodyViewmodel(
                      loadedOperations.operations,
                    );
                    return OperationsList(
                      operations: homeViewmodel.upComingOperations,
                      operationAction: operationAction,
                    );
                  },
                  error: (error, stackTrace) => const Center(
                    child: Text(
                      'Error de chargement des opérations, Rechargez la page',
                    ),
                  ),
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        /// Opérations récentes, dépliées par défaut
        CollapsibleOperationsSection(
          title: 'Opérations récentes',
          icon: Icons.history_rounded,
          iconColor: AppTheme.successColor,
          initiallyExpanded: true,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: asyncOperations.when(
                  data: (loadedOperations) {
                    HomeBodyViewmodel homeViewmodel = HomeBodyViewmodel(
                      loadedOperations.operations,
                    );
                    return OperationsList(
                      operations: homeViewmodel.pastOperations,
                      operationAction: operationAction,
                    );
                  },
                  error: (error, stackTrace) => const Center(
                    child: Text(
                      'Error de chargement des opérations, Rechargez la page',
                    ),
                  ),
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                ),
              ),

              /* Only the most recent months are loaded at start: the older ones on demand */
              const LoadOlderOperationsButton(),
            ],
          ),
        ),

        const SizedBox(height: 96),
      ],
    );
  }
}
