import 'package:econoris_app/ui/notifications/view_models/notification_availability_viewmodel.dart';
import 'package:econoris_app/ui/notifications/view_models/notification_settings_viewmodel.dart';
import 'package:econoris_app/ui/notifications/widgets/notification_availability_card.dart';
import 'package:econoris_app/ui/notifications/widgets/notification_settings_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Screen of the notifications: whether this device shows them, and their settings.
/// Opened from the profile screen.
class NotificationSettingsScreen extends ConsumerStatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  ConsumerState<NotificationSettingsScreen> createState() =>
      _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState
    extends ConsumerState<NotificationSettingsScreen> {
  late final AppLifecycleListener _appLifecycleListener;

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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final settingsAsync = ref.watch(notificationSettingsViewModelProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Econoris vous rappelle de noter vos dépenses, et vous indique l\'argent '
                    'disponible quelques jours avant la fin du mois.',
                    style: theme.textTheme.bodyMedium,
                  ),

                  const SizedBox(height: 16),

                  const NotificationAvailabilityCard(),

                  const SizedBox(height: 16),

                  settingsAsync.when(
                    data: (settings) {
                      if (settings == null) {
                        return const SizedBox.shrink();
                      }

                      /* A new form once saved: it starts from the settings as saved */
                      return NotificationSettingsForm(
                        key: ValueKey(settings),
                        savedSettings: settings,
                      );
                    },
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    error: (error, stackTrace) => _SettingsLoadingError(
                      onRetry: () => ref
                          .read(notificationSettingsViewModelProvider.notifier)
                          .refresh(),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Shown when the settings could not be loaded.
class _SettingsLoadingError extends StatelessWidget {
  const _SettingsLoadingError({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Impossible de charger vos réglages.',
          style: Theme.of(context).textTheme.bodyMedium,
          textAlign: TextAlign.center,
        ),
        TextButton(onPressed: onRetry, child: const Text('Réessayer')),
      ],
    );
  }
}
