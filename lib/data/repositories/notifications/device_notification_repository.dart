import 'package:econoris_app/data/repositories/notifications/device_notification_repository_impl.dart';
import 'package:econoris_app/data/repositories/notifications/device_notification_repository_local.dart';
import 'package:econoris_app/data/services/notifications/background_refresh_service.dart';
import 'package:econoris_app/data/services/notifications/device_notification_service.dart';
import 'package:econoris_app/domain/models/notifications/device_notification.dart';
import 'package:econoris_app/domain/models/notifications/device_notification_plan.dart';
import 'package:econoris_app/domain/models/notifications/notification_availability.dart';
import 'package:econoris_app/domain/models/notifications/planned_month_end_notification.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the [DeviceNotificationRepository].
final deviceNotificationRepositoryProvider =
    Provider<DeviceNotificationRepository>((ref) {
      return DeviceNotificationRepositoryImpl(
        deviceNotificationService: ref.read(deviceNotificationServiceProvider),
        backgroundRefreshService: const BackgroundRefreshService(),
        local: const DeviceNotificationRepositoryLocal(),
      );
    });

/// Repository interface for the notifications that this device shows by itself (Android).
abstract class DeviceNotificationRepository {
  /// Whether this device shows the notifications by itself.
  bool get isSupported;

  /// Whether the user allows this device to show the notifications.
  Future<NotificationAvailability> getAvailability();

  /// Asks the user to allow the notifications.
  Future<NotificationAvailability> requestPermission();

  /// The notification of the end of the month planned last, null if there is none.
  Future<PlannedMonthEndNotification?> getPlannedMonthEnd();

  /// Replaces the planned notifications by those of [plan], and remembers its notification of the end of the month.
  Future<void> applyPlan(DeviceNotificationPlan plan);

  /// Shows [notification] right away.
  Future<void> show(DeviceNotification notification);

  /// Refreshes the notifications in the background, while the application stays closed.
  Future<void> startBackgroundRefresh();

  Future<void> stopBackgroundRefresh();

  /// Cancels the planned notifications, stops their refresh and forgets them.
  Future<void> clear();
}
