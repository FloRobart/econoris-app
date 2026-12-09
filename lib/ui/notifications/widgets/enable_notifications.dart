import 'package:econoris_app/domain/models/notifications/notification_availability.dart';
import 'package:econoris_app/ui/notifications/view_models/notification_availability_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Asks the user to allow the notifications on this device, then tells them the result.
/// Call it right in the tap of the user: browsers only ask then.
Future<void> enableNotifications(
  WidgetRef ref,
  ScaffoldMessengerState scaffoldMessenger,
) async {
  final viewModel = ref.read(
    notificationAvailabilityViewModelProvider.notifier,
  );
  final isBrowser = viewModel.isBrowser;

  try {
    final availability = await viewModel.enable();
    scaffoldMessenger.showSnackBar(
      SnackBar(content: Text(_describeResult(availability, isBrowser))),
    );
  } catch (error) {
    debugPrint('Enabling the notifications failed: $error');
    scaffoldMessenger.showSnackBar(
      const SnackBar(
        content: Text('Impossible d\'activer les notifications. Réessayez.'),
      ),
    );
  }
}

String _describeResult(NotificationAvailability availability, bool isBrowser) {
  return switch (availability) {
    NotificationAvailability.enabled => 'Notifications activées',
    NotificationAvailability.blocked => 'Notifications bloquées par le navigateur : autorisez-les dans les réglages du site.',
    NotificationAvailability.disabled when isBrowser =>
      'Notifications non activées',
    NotificationAvailability.disabled =>
      'Notifications refusées : autorisez-les dans les paramètres du téléphone, '
          'Applications > Econoris > Notifications.',
    NotificationAvailability.unsupported =>
      'Les notifications ne sont pas disponibles ici.',
  };
}
