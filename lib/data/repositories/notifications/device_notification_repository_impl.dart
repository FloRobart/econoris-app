import 'package:econoris_app/data/repositories/notifications/device_notification_repository.dart';
import 'package:econoris_app/data/repositories/notifications/device_notification_repository_local.dart';
import 'package:econoris_app/data/services/notifications/background_refresh_service.dart';
import 'package:econoris_app/data/services/notifications/device_notification_service.dart';
import 'package:econoris_app/domain/models/notifications/device_notification.dart';
import 'package:econoris_app/domain/models/notifications/device_notification_plan.dart';
import 'package:econoris_app/domain/models/notifications/notification_availability.dart';
import 'package:econoris_app/domain/models/notifications/planned_month_end_notification.dart';

/// Repository of the notifications that this device shows by itself, and of their background refresh.
class DeviceNotificationRepositoryImpl implements DeviceNotificationRepository {
  const DeviceNotificationRepositoryImpl({
    required this.deviceNotificationService,
    required this.backgroundRefreshService,
    required this.local,
  });

  final DeviceNotificationService deviceNotificationService;
  final BackgroundRefreshService backgroundRefreshService;
  final DeviceNotificationRepositoryLocal local;

  @override
  bool get isSupported => DeviceNotificationService.isSupported;

  @override
  Future<NotificationAvailability> getAvailability() async {
    if (!isSupported) {
      return NotificationAvailability.unsupported;
    }

    final areAllowed = await deviceNotificationService
        .areNotificationsAllowed();

    return _toAvailability(areAllowed);
  }

  @override
  Future<NotificationAvailability> requestPermission() async {
    final isAllowed = await deviceNotificationService.requestPermission();
    return _toAvailability(isAllowed);
  }

  @override
  Future<PlannedMonthEndNotification?> getPlannedMonthEnd() {
    return local.getPlannedMonthEnd();
  }

  @override
  Future<void> applyPlan(DeviceNotificationPlan plan) async {
    await deviceNotificationService.replacePlannedNotifications(
      plan.notifications,
    );
    await local.savePlannedMonthEnd(plan.plannedMonthEnd);
  }

  @override
  Future<void> show(DeviceNotification notification) {
    return deviceNotificationService.show(notification);
  }

  @override
  Future<void> startBackgroundRefresh() {
    return backgroundRefreshService.start();
  }

  @override
  Future<void> stopBackgroundRefresh() {
    return backgroundRefreshService.stop();
  }

  @override
  Future<void> clear() async {
    await deviceNotificationService.cancelPlannedNotifications();
    await backgroundRefreshService.stop();
    await local.deletePlannedMonthEnd();
  }

  /* Android has no state between "allowed" and "refused": while refused, the application can ask again */
  NotificationAvailability _toAvailability(bool areNotificationsAllowed) {
    if (areNotificationsAllowed) {
      return NotificationAvailability.enabled;
    }

    return NotificationAvailability.disabled;
  }
}
