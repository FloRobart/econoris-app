import 'package:econoris_app/ui/core/ui/widgets/card_container.dart';
import 'package:econoris_app/ui/notifications/view_models/notification_availability_viewmodel.dart';
import 'package:econoris_app/ui/notifications/view_models/notification_invitation_viewmodel.dart';
import 'package:econoris_app/ui/notifications/widgets/enable_notifications.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Invitation of the home screen to enable the notifications, until the user enables them or puts it off.
class NotificationInvitationCard extends ConsumerStatefulWidget {
  const NotificationInvitationCard({super.key});

  @override
  ConsumerState<NotificationInvitationCard> createState() =>
      _NotificationInvitationCardState();
}

class _NotificationInvitationCardState
    extends ConsumerState<NotificationInvitationCard> {
  late final AppLifecycleListener _appLifecycleListener;
  bool _isEnabling = false;

  @override
  void initState() {
    super.initState();

    /* Back from the settings of the phone or of the browser, where the user may have allowed the notifications */
    _appLifecycleListener = AppLifecycleListener(
      onResume: () => ref
          .read(notificationAvailabilityViewModelProvider.notifier)
          .refresh(),
    );
  }

  @override
  void dispose() {
    _appLifecycleListener.dispose();
    super.dispose();
  }

  /// Asks the user to allow the notifications. First, before anything else: browsers only ask right after a tap.
  Future<void> _enable() async {
    final enabling = enableNotifications(ref, ScaffoldMessenger.of(context));

    setState(() {
      _isEnabling = true;
    });

    await enabling;

    if (mounted) {
      setState(() {
        _isEnabling = false;
      });
    }
  }

  void _putOff() {
    ref.read(notificationInvitationViewModelProvider.notifier).putOff();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isInvited =
        ref.watch(notificationInvitationViewModelProvider).value ?? false;

    if (!isInvited) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: CardContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.notifications_active_outlined,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Activez les rappels',
                    style: theme.textTheme.titleMedium,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            Text(
              'Econoris vous rappellera de noter vos dépenses, et vous indiquera '
              'l\'argent disponible avant la fin du mois.',
              style: theme.textTheme.bodyMedium,
            ),

            const SizedBox(height: 8),

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: _isEnabling ? null : _putOff,
                  child: const Text('Plus tard'),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: _isEnabling ? null : _enable,
                  child: const Text('Activer'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
