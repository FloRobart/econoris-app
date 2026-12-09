import 'package:econoris_app/data/repositories/notifications/device_notification_repository.dart';
import 'package:econoris_app/data/repositories/notifications/notification_settings_repository.dart';
import 'package:econoris_app/data/repositories/notifications/web_push_repository.dart';
import 'package:econoris_app/domain/models/notifications/device_notification_planner.dart';
import 'package:econoris_app/domain/models/notifications/month_end_summary.dart';
import 'package:econoris_app/domain/models/notifications/notification_availability.dart';
import 'package:econoris_app/domain/models/notifications/notification_settings.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the [NotificationUseCase].
final notificationUseCaseProvider = Provider<NotificationUseCase>((ref) {
  return NotificationUseCase(
    notificationSettingsRepository: ref.read(
      notificationSettingsRepositoryProvider,
    ),
    deviceNotificationRepository: ref.read(
      deviceNotificationRepositoryProvider,
    ),
    webPushRepository: ref.read(webPushRepositoryProvider),
  );
});

/// Use case of the notifications: their settings, and how this device shows them.
///
/// Android shows the notifications by itself, at the planned dates. The browsers receive those
/// of the server. The other versions of the application show none, but their user can still
/// change the settings, which apply to every device.
class NotificationUseCase {
  NotificationUseCase({
    required this.notificationSettingsRepository,
    required this.deviceNotificationRepository,
    required this.webPushRepository,
  });

  final NotificationSettingsRepository notificationSettingsRepository;
  final DeviceNotificationRepository deviceNotificationRepository;
  final WebPushRepository webPushRepository;

  /* The notifications are planned one plan after the other: two plans at once would mix their notifications */
  Future<void> _lastPlanning = Future.value();

  /// Whether this device shows the notifications by itself, at the planned dates (Android).
  bool get isDevicePlanningNotifications =>
      deviceNotificationRepository.isSupported;

  /// Whether this device receives the notifications of the server (a browser).
  bool get isReceivingServerNotifications =>
      !isDevicePlanningNotifications && webPushRepository.isSupported;

  /*==========*/
  /* SETTINGS */
  /*==========*/
  Future<NotificationSettings> getNotificationSettings() {
    return notificationSettingsRepository.getNotificationSettings();
  }

  /// Saves the settings, with the time zone of this device: the server sends the notifications
  /// of the browsers at the times of this time zone.
  Future<NotificationSettings> updateNotificationSettings(
    NotificationSettings settings,
  ) async {
    final deviceTimeZone = await notificationSettingsRepository
        .getDeviceTimeZone();

    return notificationSettingsRepository.updateNotificationSettings(
      settings.copyWith(timeZone: deviceTimeZone ?? settings.timeZone),
    );
  }

  /*==============*/
  /* AVAILABILITY */
  /*==============*/
  /// Whether this device can show the notifications, and whether the user allowed them.
  Future<NotificationAvailability> getAvailability() async {
    if (isDevicePlanningNotifications) {
      return deviceNotificationRepository.getAvailability();
    }

    if (isReceivingServerNotifications) {
      return webPushRepository.getAvailability();
    }

    return NotificationAvailability.unsupported;
  }

  /// Asks the user to allow the notifications on this device.
  /// Browsers only ask right after a tap of the user: call it before anything else is awaited.
  Future<NotificationAvailability> enableNotifications() async {
    if (isDevicePlanningNotifications) {
      return deviceNotificationRepository.requestPermission();
    }

    if (isReceivingServerNotifications) {
      return _enableServerNotifications();
    }

    return NotificationAvailability.unsupported;
  }

  /// Stops the notifications of the server on this browser.
  Future<void> disableServerNotifications() {
    return webPushRepository.disable();
  }

  /// Shows a notification right away, to check that this device shows the notifications.
  Future<void> sendTestNotification() {
    if (isDevicePlanningNotifications) {
      return deviceNotificationRepository.show(
        DeviceNotificationPlanner.planTest(DateTime.now()),
      );
    }

    return webPushRepository.sendTestNotification();
  }

  /*=============*/
  /* THIS DEVICE */
  /*=============*/
  /// Plans the notifications of this device, from the settings and the current financial month.
  /// The background refresh only runs while a notification is enabled.
  Future<void> planDeviceNotifications(
    NotificationSettings settings,
    MonthEndSummary monthEndSummary,
  ) {
    final planning = _lastPlanning.then(
      (_) => _planDeviceNotifications(settings, monthEndSummary),
    );

    /* A failed plan must not stop the next ones */
    _lastPlanning = planning.catchError((Object _) {});

    return planning;
  }

  /// Sends the subscription of this browser to the server again: the browser may have changed it,
  /// or the server lost it.
  Future<void> refreshServerSubscription() {
    return webPushRepository.refreshSubscription();
  }

  /// Stops the notifications of the user on this device, after a logout: they must not reach
  /// the next user of this device.
  Future<void> stopNotificationsOfDevice() async {
    if (isDevicePlanningNotifications) {
      await deviceNotificationRepository.clear();
      return;
    }

    if (isReceivingServerNotifications) {
      await webPushRepository.unsubscribeWithoutServer();
    }
  }

  /*===========*/
  /* UTILITIES */
  /*===========*/
  Future<void> _planDeviceNotifications(
    NotificationSettings settings,
    MonthEndSummary monthEndSummary,
  ) async {
    final plan = DeviceNotificationPlanner.plan(
      settings: settings,
      monthEndSummary: monthEndSummary,
      now: DateTime.now(),
      lastPlannedMonthEnd: await deviceNotificationRepository
          .getPlannedMonthEnd(),
    );
    await deviceNotificationRepository.applyPlan(plan);

    if (settings.remindersEnabled || settings.monthEndEnabled) {
      await deviceNotificationRepository.startBackgroundRefresh();
      return;
    }

    await deviceNotificationRepository.stopBackgroundRefresh();
  }

  /// Subscribes this browser to the notifications of the server, then gives the server the time zone
  /// of this browser.
  Future<NotificationAvailability> _enableServerNotifications() async {
    /* First, before anything else is awaited: see enableNotifications */
    final availability = await webPushRepository.enable();

    if (availability == NotificationAvailability.enabled) {
      await _saveDeviceTimeZone();
    }

    return availability;
  }

  /// Saves the time zone of this device when the settings have another one.
  Future<void> _saveDeviceTimeZone() async {
    final settings = await getNotificationSettings();
    final deviceTimeZone = await notificationSettingsRepository
        .getDeviceTimeZone();

    if (deviceTimeZone == null || deviceTimeZone == settings.timeZone) {
      return;
    }

    await notificationSettingsRepository.updateNotificationSettings(
      settings.copyWith(timeZone: deviceTimeZone),
    );
  }
}
