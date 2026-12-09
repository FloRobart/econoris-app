import 'package:econoris_app/domain/models/notifications/notification_availability.dart';
import 'package:econoris_app/ui/core/themes/theme.dart';
import 'package:econoris_app/ui/core/ui/widgets/card_container.dart';
import 'package:econoris_app/ui/notifications/view_models/notification_availability_viewmodel.dart';
import 'package:econoris_app/ui/notifications/widgets/enable_notifications.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// What the card tells about the notifications of this device.
typedef _AvailabilityDescription = ({
  IconData icon,
  Color? iconColor,
  String title,
  String description,
});

/// Whether this device shows the notifications, with the buttons to enable them or to test them.
class NotificationAvailabilityCard extends ConsumerStatefulWidget {
  const NotificationAvailabilityCard({super.key});

  @override
  ConsumerState<NotificationAvailabilityCard> createState() =>
      _NotificationAvailabilityCardState();
}

class _NotificationAvailabilityCardState
    extends ConsumerState<NotificationAvailabilityCard> {
  bool _isBusy = false;

  NotificationAvailabilityViewModel get _viewModel =>
      ref.read(notificationAvailabilityViewModelProvider.notifier);

  /// Asks the user to allow the notifications. First, before anything else: browsers only ask right after a tap.
  Future<void> _enable() {
    return _runAction(enableNotifications(ref, ScaffoldMessenger.of(context)));
  }

  Future<void> _sendTestNotification() {
    return _runAction(
      _withFeedback(
        _viewModel.sendTestNotification(),
        successMessage: 'Notification de test envoyée',
        failureMessage:
            'Impossible d\'envoyer la notification de test. Réessayez.',
      ),
    );
  }

  Future<void> _disable() {
    return _runAction(
      _withFeedback(
        _viewModel.disable(),
        successMessage: 'Notifications désactivées sur ce navigateur',
        failureMessage:
            'Impossible de désactiver les notifications. Réessayez.',
      ),
    );
  }

  /// Disables the buttons while [action] runs.
  Future<void> _runAction(Future<void> action) async {
    setState(() {
      _isBusy = true;
    });

    await action;

    if (mounted) {
      setState(() {
        _isBusy = false;
      });
    }
  }

  /// Tells the user whether [action] succeeded.
  Future<void> _withFeedback(
    Future<void> action, {
    required String successMessage,
    required String failureMessage,
  }) async {
    final scaffoldMessenger = ScaffoldMessenger.of(context);

    try {
      await action;
      scaffoldMessenger.showSnackBar(SnackBar(content: Text(successMessage)));
    } catch (error) {
      debugPrint('NotificationAvailabilityCard: action failed: $error');
      scaffoldMessenger.showSnackBar(SnackBar(content: Text(failureMessage)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final availabilityAsync = ref.watch(
      notificationAvailabilityViewModelProvider,
    );

    return CardContainer(
      child: availabilityAsync.when(
        data: _buildAvailability,
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => const Text(
          'Impossible de savoir si cet appareil affiche les notifications.',
        ),
      ),
    );
  }

  Widget _buildAvailability(NotificationAvailability availability) {
    final theme = Theme.of(context);
    final availabilityDescription = _describe(availability);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              availabilityDescription.icon,
              color:
                  availabilityDescription.iconColor ??
                  theme.colorScheme.primary,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    availabilityDescription.title,
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    availabilityDescription.description,
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),

        ..._buildButtons(availability),
      ],
    );
  }

  List<Widget> _buildButtons(NotificationAvailability availability) {
    if (availability == NotificationAvailability.disabled) {
      return [
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: _isBusy ? null : _enable,
          icon: const Icon(Icons.notifications_active_outlined),
          label: const Text('Activer les notifications'),
        ),
      ];
    }

    if (availability != NotificationAvailability.enabled) {
      return const [];
    }

    return [
      const SizedBox(height: 16),
      OutlinedButton.icon(
        onPressed: _isBusy ? null : _sendTestNotification,
        icon: const Icon(Icons.send_outlined),
        label: const Text('Envoyer une notification de test'),
      ),

      /* On a phone, the notifications are stopped in the settings of the phone, or with the switches below */
      if (_viewModel.isBrowser) ...[
        const SizedBox(height: 8),
        TextButton(
          onPressed: _isBusy ? null : _disable,
          child: const Text('Désactiver sur ce navigateur'),
        ),
      ],
    ];
  }

  _AvailabilityDescription _describe(NotificationAvailability availability) {
    final isBrowser = _viewModel.isBrowser;

    return switch (availability) {
      NotificationAvailability.enabled => (
        icon: Icons.notifications_active_outlined,
        iconColor: AppTheme.successColor,
        title: 'Notifications activées',
        description: isBrowser
            ? 'Ce navigateur reçoit vos notifications, même quand Econoris est fermé.'
            : 'Cet appareil affiche vos notifications, même quand Econoris est fermé.',
      ),
      NotificationAvailability.disabled => (
        icon: Icons.notifications_off_outlined,
        iconColor: null,
        title: 'Notifications désactivées',
        description: isBrowser
            ? 'Activez les notifications pour recevoir vos rappels dans ce navigateur.'
            : 'Autorisez les notifications pour recevoir vos rappels sur cet appareil.',
      ),
      NotificationAvailability.blocked => (
        icon: Icons.block_outlined,
        iconColor: AppTheme.warningColor,
        title: 'Notifications bloquées',
        description:
            'Votre navigateur bloque les notifications d\'Econoris : autorisez-les '
            'dans les réglages du site, puis revenez ici.',
      ),
      NotificationAvailability.unsupported => (
        icon: Icons.info_outline,
        iconColor: AppTheme.infoColor,
        title: 'Notifications indisponibles ici',
        description: kIsWeb
            ? 'Ce navigateur ne peut pas afficher de notifications. Sur iPhone, '
                  'ajoutez d\'abord Econoris à l\'écran d\'accueil.'
            : 'Cette version d\'Econoris n\'affiche pas de notifications : vous les '
                  'recevez sur l\'application Android et dans les navigateurs. '
                  'Vos réglages s\'appliquent à tous vos appareils.',
      ),
    };
  }
}
