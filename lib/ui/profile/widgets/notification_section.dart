import 'package:econoris_app/routing/routes.dart';
import 'package:econoris_app/ui/core/ui/widgets/card_container.dart';
import 'package:econoris_app/ui/notifications/view_models/notification_settings_description.dart';
import 'package:econoris_app/ui/notifications/view_models/notification_settings_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Section of the profile that sums up the reminders and opens the screen of the notifications.
class NotificationSection extends ConsumerWidget {
  const NotificationSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final settings = ref.watch(notificationSettingsViewModelProvider).value;
    final remindersDescription = settings == null
        ? 'Rappels pour noter vos dépenses'
        : describeReminders(settings);

    return CardContainer(
      child: Row(
        children: [
          Icon(Icons.notifications_outlined, color: theme.colorScheme.primary),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Notifications', style: theme.textTheme.titleMedium),
                Text(remindersDescription, style: theme.textTheme.bodySmall),
              ],
            ),
          ),
          TextButton(
            onPressed: () => context.push(AppRoutes.notifications),
            child: const Text('Modifier'),
          ),
        ],
      ),
    );
  }
}
