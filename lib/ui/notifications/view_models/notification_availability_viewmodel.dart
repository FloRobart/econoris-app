import 'package:econoris_app/domain/models/notifications/notification_availability.dart';
import 'package:econoris_app/domain/use_cases/notifications/notification_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides whether this device shows the notifications of the user.
final notificationAvailabilityViewModelProvider =
    AsyncNotifierProvider<
      NotificationAvailabilityViewModel,
      NotificationAvailability
    >(NotificationAvailabilityViewModel.new);

/// ViewModel of the notifications of this device: whether it shows them, and how to enable them.
class NotificationAvailabilityViewModel
    extends AsyncNotifier<NotificationAvailability> {
  @override
  Future<NotificationAvailability> build() {
    return ref.read(notificationUseCaseProvider).getAvailability();
  }

  /// Whether this device receives the notifications of the server: a browser.
  bool get isBrowser =>
      ref.read(notificationUseCaseProvider).isReceivingServerNotifications;

  /// Asks the user to allow the notifications on this device, and returns the result.
  /// Call it right in the tap of the user: browsers only ask then.
  Future<NotificationAvailability> enable() async {
    final availability = await ref
        .read(notificationUseCaseProvider)
        .enableNotifications();

    if (ref.mounted) {
      state = AsyncData(availability);
    }

    return availability;
  }

  /// Stops the notifications on this browser.
  Future<void> disable() async {
    await ref.read(notificationUseCaseProvider).disableServerNotifications();

    if (ref.mounted) {
      state = const AsyncData(NotificationAvailability.disabled);
    }
  }

  /// Shows a notification right away, to check that this device shows the notifications.
  Future<void> sendTestNotification() {
    return ref.read(notificationUseCaseProvider).sendTestNotification();
  }

  /// Reads the availability again: the user may have changed the settings of the phone or of the browser.
  Future<void> refresh() async {
    final availability = await AsyncValue.guard(
      () => ref.read(notificationUseCaseProvider).getAvailability(),
    );

    if (ref.mounted) {
      state = availability;
    }
  }
}
