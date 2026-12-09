import 'dart:convert';
import 'dart:ui' show Color;

import 'package:econoris_app/data/services/time_zone/device_time_zone_service.dart';
import 'package:econoris_app/domain/models/notifications/device_notification.dart';
import 'package:econoris_app/domain/models/notifications/device_notification_changes.dart';
import 'package:econoris_app/domain/models/notifications/notification_message.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:timezone/data/latest_all.dart' as time_zone_database;
import 'package:timezone/timezone.dart' as tz;

/// Provides the [DeviceNotificationService].
final deviceNotificationServiceProvider = Provider<DeviceNotificationService>((
  ref,
) {
  return DeviceNotificationService(
    deviceTimeZoneService: const DeviceTimeZoneService(),
  );
});

/// What the application planned, kept in each planned notification (its payload), to compare it
/// with the next plans.
typedef _PlannedDetails = ({
  DateTime date,
  bool repeatsWeekly,
  DeviceNotificationChannel channel,
});

/// The notifications that this device shows by itself at the planned dates, even when the
/// application is closed. Android only: the browsers receive the notifications of the server.
class DeviceNotificationService {
  DeviceNotificationService({required this.deviceTimeZoneService});

  final DeviceTimeZoneService deviceTimeZoneService;

  /// Whether this device shows the notifications by itself.
  static bool get isSupported =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  /* Status bar icon: the logo in white (android/app/src/main/res/drawable-xxx/ic_stat_econoris.png),
     made by scripts/generate_notification_icon.py.
     android/app/src/main/res/raw/keep.xml keeps it in the release builds, which remove unused resources */
  static const String _statusBarIcon = 'ic_stat_econoris';

  /* Color of the logo, given to the icon in the notifications */
  static const Color _logoColor = Color(0xFFFCB82A);

  /* The user can mute each channel in the settings of the phone */
  static const AndroidNotificationChannel _remindersChannel =
      AndroidNotificationChannel(
        'reminders',
        'Rappels',
        description: 'Rappels pour noter vos dépenses',
        importance: Importance.high,
      );

  static const AndroidNotificationChannel _monthEndChannel =
      AndroidNotificationChannel(
        'month_end',
        'Fin du mois',
        description: 'L\'argent disponible jusqu\'à votre prochaine paie',
        importance: Importance.high,
      );

  /* A notification planned without its details is never kept by a new plan: it gets a date long past */
  static final DateTime _unknownDate = DateTime(1970);

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  Future<void>? _initialization;

  /// Whether the user allows this application to show notifications.
  Future<bool> areNotificationsAllowed() async {
    await _ensureInitialized();
    return await _androidPlugin.areNotificationsEnabled() ?? false;
  }

  /// Asks the user to allow the notifications. Android asks twice at most:
  /// after that, only the settings of the phone can allow them.
  Future<bool> requestPermission() async {
    await _ensureInitialized();
    return await _androidPlugin.requestNotificationsPermission() ?? false;
  }

  /// Plans [notifications] in place of the notifications planned before.
  ///
  /// A planned notification whose time came less than an hour ago stays: Android may not have shown it
  /// yet (see [DeviceNotificationChanges]). Cancelling a notification also removes it from the
  /// notifications shown, where a reminder of every week may still be.
  Future<void> replacePlannedNotifications(
    List<DeviceNotification> notifications,
  ) async {
    await _ensureInitialized();

    final changes = DeviceNotificationChanges.between(
      plannedNotifications: await _readPlannedNotifications(),
      wantedNotifications: notifications,
      now: DateTime.now(),
    );

    for (final id in changes.idsToCancel) {
      await _plugin.cancel(id: id);
    }

    for (final notification in changes.notificationsToPlan) {
      await _plan(notification);
    }
  }

  /// Cancels every planned notification. The notifications already shown stay.
  Future<void> cancelPlannedNotifications() async {
    await _ensureInitialized();
    await _plugin.cancelAllPendingNotifications();
  }

  /// Shows [notification] right away.
  Future<void> show(DeviceNotification notification) async {
    await _ensureInitialized();
    await _plugin.show(
      id: notification.id,
      title: notification.message.title,
      body: notification.message.body,
      notificationDetails: _detailsOf(notification),
    );
  }

  /*================*/
  /* INITIALIZATION */
  /*================*/
  Future<void> _ensureInitialized() async {
    _initialization ??= _initialize();

    try {
      await _initialization;
    } catch (_) {
      /* Tried again at the next call */
      _initialization = null;
      rethrow;
    }
  }

  Future<void> _initialize() async {
    time_zone_database.initializeTimeZones();
    tz.setLocalLocation(await _readDeviceLocation());

    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings(_statusBarIcon),
      ),
    );
    await _androidPlugin.createNotificationChannel(_remindersChannel);
    await _androidPlugin.createNotificationChannel(_monthEndChannel);
  }

  /// The time zone of the device: a reminder of every week keeps its time when the clocks change.
  Future<tz.Location> _readDeviceLocation() async {
    final timeZone = await deviceTimeZoneService.readTimeZone();
    if (timeZone == null) {
      return tz.UTC;
    }

    try {
      return tz.getLocation(timeZone);
    } on tz.LocationNotFoundException {
      /* Still shown at the right moment, but an hour off after a change of the clocks */
      debugPrint('DeviceNotificationService: unknown time zone $timeZone');
      return tz.UTC;
    }
  }

  AndroidFlutterLocalNotificationsPlugin get _androidPlugin {
    return _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()!;
  }

  /*==========*/
  /* PLANNING */
  /*==========*/
  Future<void> _plan(DeviceNotification notification) {
    return _plugin.zonedSchedule(
      id: notification.id,
      title: notification.message.title,
      body: notification.message.body,
      payload: _payloadOf(notification),
      scheduledDate: tz.TZDateTime.from(notification.date, tz.local),
      notificationDetails: _detailsOf(notification),

      /* Android may show it a few minutes late, but the application needs no permission to plan
         exact alarms, which Google Play keeps for the alarm clocks and the calendars */
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: notification.repeatsWeekly
          ? DateTimeComponents.dayOfWeekAndTime
          : null,
    );
  }

  NotificationDetails _detailsOf(DeviceNotification notification) {
    final channel = _channelOf(notification.channel);

    return NotificationDetails(
      android: AndroidNotificationDetails(
        channel.id,
        channel.name,
        channelDescription: channel.description,
        importance: channel.importance,
        priority: Priority.high,
        category: AndroidNotificationCategory.reminder,
        color: _logoColor,

        /* The whole text once the notification is expanded */
        styleInformation: BigTextStyleInformation(notification.message.body),
      ),
    );
  }

  /*=====================*/
  /* PLANNED BEFORE THIS */
  /*=====================*/
  /// The notifications planned on this device and not shown yet, as the application planned them.
  /// A reminder of every week stays planned, with the date of its first time.
  Future<List<DeviceNotification>> _readPlannedNotifications() async {
    final pendingRequests = await _plugin.pendingNotificationRequests();

    return [
      for (final request in pendingRequests) _toPlannedNotification(request),
    ];
  }

  DeviceNotification _toPlannedNotification(
    PendingNotificationRequest request,
  ) {
    final plannedDetails = _readPayload(request.payload);

    return DeviceNotification(
      id: request.id,
      channel: plannedDetails?.channel ?? DeviceNotificationChannel.reminders,
      date: plannedDetails?.date ?? _unknownDate,
      repeatsWeekly: plannedDetails?.repeatsWeekly ?? false,
      message: NotificationMessage(
        title: request.title ?? '',
        body: request.body ?? '',
      ),
    );
  }

  String _payloadOf(DeviceNotification notification) {
    return jsonEncode({
      'date': notification.date.toIso8601String(),
      'repeats_weekly': notification.repeatsWeekly,
      'channel': notification.channel.name,
    });
  }

  /// The details written by [_payloadOf], or null when they cannot be read.
  _PlannedDetails? _readPayload(String? payload) {
    if (payload == null) {
      return null;
    }

    try {
      final details = jsonDecode(payload) as Map<String, dynamic>;

      return (
        date: DateTime.parse(details['date'] as String),
        repeatsWeekly: details['repeats_weekly'] as bool,
        channel: DeviceNotificationChannel.values.byName(
          details['channel'] as String,
        ),
      );
    } catch (error) {
      debugPrint('DeviceNotificationService: unreadable payload: $error');
      return null;
    }
  }

  AndroidNotificationChannel _channelOf(DeviceNotificationChannel channel) {
    return switch (channel) {
      DeviceNotificationChannel.reminders => _remindersChannel,
      DeviceNotificationChannel.monthEnd => _monthEndChannel,
    };
  }
}
