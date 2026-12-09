import 'package:econoris_app/domain/models/notifications/device_notification.dart';
import 'package:econoris_app/utils/calendar_days.dart';

/// What changes among the notifications planned on this device, to apply a new plan.
///
/// Android shows a planned notification up to an hour after its time (inexact alarms), and the
/// notification stays planned until then: a new plan keeps it, or it would never be shown. Every
/// other notification is planned again, which also plans again those that Android forgot, after the
/// user force stopped the application for instance.
///
/// A reminder of every week that is no longer wanted is always cancelled: once shown, Android plans it
/// again for the next week.
class DeviceNotificationChanges {
  const DeviceNotificationChanges({
    required this.notificationsToPlan,
    required this.idsToCancel,
  });

  /// The changes that turn the [plannedNotifications] of this device into the [wantedNotifications].
  factory DeviceNotificationChanges.between({
    required List<DeviceNotification> plannedNotifications,
    required List<DeviceNotification> wantedNotifications,
    required DateTime now,
  }) {
    final plannedNotificationsById = {
      for (final planned in plannedNotifications) planned.id: planned,
    };
    final wantedIds = {for (final wanted in wantedNotifications) wanted.id};

    return DeviceNotificationChanges(
      notificationsToPlan: [
        for (final wanted in wantedNotifications)
          if (!_isWaitingAsWanted(
            plannedNotificationsById[wanted.id],
            wanted,
            now,
          ))
            wanted,
      ],
      idsToCancel: [
        for (final planned in plannedNotifications)
          if (!wantedIds.contains(planned.id) &&
              !_staysUntilShown(planned, now))
            planned.id,
      ],
    );
  }

  /// The notifications to plan, in place of the planned ones with the same identifiers.
  final List<DeviceNotification> notificationsToPlan;

  /// The identifiers of the planned notifications to cancel.
  final List<int> idsToCancel;

  /* Android shows an inexact alarm at most an hour after its time */
  static const Duration showingDelay = Duration(hours: 1);

  /// Whether the time of [planned] came less than an hour before [now]: Android may not have shown it yet.
  static bool isWaitingToBeShown(DeviceNotification planned, DateTime now) {
    final lastTime = _lastTimeUntil(planned, now);
    if (lastTime == null) {
      return false;
    }

    return lastTime.isAfter(now.subtract(showingDelay));
  }

  /// Whether [planned], no longer wanted, stays planned until Android shows it: a notification shown
  /// only once, whose time came less than an hour before [now].
  ///
  /// A reminder of every week is cancelled even then, or it would come back the next weeks. Its last
  /// time is only lost when the user just changed the reminders, in the application.
  static bool _staysUntilShown(DeviceNotification planned, DateTime now) {
    return !planned.repeatsWeekly && isWaitingToBeShown(planned, now);
  }

  /// Whether [planned] waits to be shown, just as [wanted] would be: planning [wanted] would replace it,
  /// and it would never be shown. A reminder of every week then keeps coming back by itself.
  static bool _isWaitingAsWanted(
    DeviceNotification? planned,
    DeviceNotification wanted,
    DateTime now,
  ) {
    if (planned == null || !isWaitingToBeShown(planned, now)) {
      return false;
    }

    return _isSameNotification(planned, wanted);
  }

  /// The same message, at the same moment: the same day and time, or the same day of the week and
  /// time for the reminders of every week.
  static bool _isSameNotification(
    DeviceNotification planned,
    DeviceNotification wanted,
  ) {
    final isSameContent =
        planned.channel == wanted.channel &&
        planned.message == wanted.message &&
        planned.repeatsWeekly == wanted.repeatsWeekly;
    if (!isSameContent) {
      return false;
    }

    if (!planned.repeatsWeekly) {
      return planned.date == wanted.date;
    }

    return planned.date.weekday == wanted.date.weekday &&
        planned.date.hour == wanted.date.hour &&
        planned.date.minute == wanted.date.minute;
  }

  /// The last time of [planned] until [now]: its date, or its last week for the reminders of every week.
  /// Null when its first time is still to come.
  static DateTime? _lastTimeUntil(DeviceNotification planned, DateTime now) {
    if (planned.date.isAfter(now)) {
      return null;
    }

    if (!planned.repeatsWeekly) {
      return planned.date;
    }

    final weeksSinceFirstTime =
        daysBetween(planned.date, now) ~/ DateTime.daysPerWeek;
    final timeOfThisWeek = addDays(
      planned.date,
      weeksSinceFirstTime * DateTime.daysPerWeek,
    );

    /* Later today than now: its last time was a week before */
    if (timeOfThisWeek.isAfter(now)) {
      return addDays(timeOfThisWeek, -DateTime.daysPerWeek);
    }

    return timeOfThisWeek;
  }
}
