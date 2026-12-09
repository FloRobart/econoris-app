import 'package:econoris_app/domain/models/notifications/device_notification.dart';
import 'package:econoris_app/domain/models/notifications/device_notification_plan.dart';
import 'package:econoris_app/domain/models/notifications/month_end_summary.dart';
import 'package:econoris_app/domain/models/notifications/notification_messages.dart';
import 'package:econoris_app/domain/models/notifications/notification_settings.dart';
import 'package:econoris_app/domain/models/notifications/planned_month_end_notification.dart';
import 'package:econoris_app/utils/calendar_days.dart';

/// Plans the notifications that this device shows by itself, from the settings of the user.
///
/// Every date is a day and a time of the device: the reminders keep their time when the clocks change.
class DeviceNotificationPlanner {
  DeviceNotificationPlanner._();

  /* Identifiers of the notifications. A reminder of every week has the one of its day of the week,
     from 1001 (Monday) to 1007 (Sunday) */
  static const int _firstReminderId = 1000;
  static const int _monthEndId = 2000;
  static const int _testId = 3000;

  /* The reminders that do not come every week are planned one by one, for this number of weeks:
     the background refresh of the notifications plans the next ones long before */
  static const int _plannedReminderWeeks = 12;

  /* A reminder planned one by one has the identifier of its day: a new plan gives the same identifier
     to the same reminder (see DeviceNotificationChanges). More identifiers than days in the planned weeks */
  static const int _firstDatedReminderId = 1100;
  static const int _datedReminderIdCount = 100;

  /// Every notification of the device after [now], and the notification of the end of the month to remember.
  /// [lastPlannedMonthEnd] is the notification of the end of the month planned before, if any.
  static DeviceNotificationPlan plan({
    required NotificationSettings settings,
    required MonthEndSummary monthEndSummary,
    required DateTime now,
    required PlannedMonthEndNotification? lastPlannedMonthEnd,
  }) {
    final monthEndNotification = planMonthEnd(
      settings,
      monthEndSummary,
      now,
      lastPlanned: lastPlannedMonthEnd,
    );

    return DeviceNotificationPlan(
      notifications: [...planReminders(settings, now), ?monthEndNotification],
      plannedMonthEnd: _plannedMonthEndToRemember(
        monthEndNotification,
        monthEndSummary,
        lastPlannedMonthEnd,
        now,
      ),
    );
  }

  /*===========*/
  /* REMINDERS */
  /*===========*/
  /// The reminders to note the expenses, after [now].
  static List<DeviceNotification> planReminders(
    NotificationSettings settings,
    DateTime now,
  ) {
    if (!settings.remindersEnabled) {
      return const [];
    }

    if (settings.reminderWeekInterval == 1) {
      return _planWeeklyReminders(settings, now);
    }

    return _planRemindersOfComingWeeks(settings, now);
  }

  /// One reminder for each day of the reminders, which comes back every week.
  static List<DeviceNotification> _planWeeklyReminders(
    NotificationSettings settings,
    DateTime now,
  ) {
    return [
      for (final weekday in settings.reminderDays)
        DeviceNotification(
          id: _firstReminderId + weekday,
          channel: DeviceNotificationChannel.reminders,
          date: _nextReminderDate(weekday, settings, now),
          repeatsWeekly: true,
          message: NotificationMessages.reminder(weekday),
        ),
    ];
  }

  /// The reminders of the coming weeks that have reminders, one by one.
  static List<DeviceNotification> _planRemindersOfComingWeeks(
    NotificationSettings settings,
    DateTime now,
  ) {
    final currentMonday = _mondayOf(now);

    final reminderDates = [
      for (var week = 0; week < _plannedReminderWeeks; week++)
        ..._reminderDatesOfWeek(
          addDays(currentMonday, week * DateTime.daysPerWeek),
          settings,
        ),
    ].where((date) => date.isAfter(now)).toList();

    return [
      for (final date in reminderDates)
        DeviceNotification(
          id: _datedReminderIdOf(date),
          channel: DeviceNotificationChannel.reminders,
          date: date,
          message: NotificationMessages.reminder(date.weekday),
        ),
    ];
  }

  /// The identifier of the reminder of the day of [date], the same in every plan.
  static int _datedReminderIdOf(DateTime date) {
    final dayNumber = daysBetween(DateTime(1970), date);

    return _firstDatedReminderId + dayNumber % _datedReminderIdCount;
  }

  /// The dates of the reminders of the week that starts on [monday]: none if the reminders skip this week.
  static List<DateTime> _reminderDatesOfWeek(
    DateTime monday,
    NotificationSettings settings,
  ) {
    final weeksFromAnchor =
        daysBetween(_mondayOf(settings.reminderWeekAnchor), monday) ~/
        DateTime.daysPerWeek;

    /* Also true before the anchor: the modulo of Dart is never negative */
    final isWeekWithReminders =
        weeksFromAnchor % settings.reminderWeekInterval == 0;
    if (!isWeekWithReminders) {
      return const [];
    }

    return [
      for (final weekday in settings.reminderDays)
        _atReminderTime(addDays(monday, weekday - DateTime.monday), settings),
    ];
  }

  /// The next date of the reminder of the day [weekday], after [now].
  static DateTime _nextReminderDate(
    int weekday,
    NotificationSettings settings,
    DateTime now,
  ) {
    final daysUntilWeekday = (weekday - now.weekday) % DateTime.daysPerWeek;

    final dateThisWeek = _atReminderTime(
      addDays(dayOf(now), daysUntilWeekday),
      settings,
    );
    if (dateThisWeek.isAfter(now)) {
      return dateThisWeek;
    }

    return _atReminderTime(
      addDays(dayOf(now), daysUntilWeekday + DateTime.daysPerWeek),
      settings,
    );
  }

  /*===========*/
  /* MONTH END */
  /*===========*/
  /// The notification of the end of the financial month [monthEndSummary], at the time of the reminders,
  /// on the first day after [now] among the [NotificationSettings.monthEndDaysBefore] last days of the month.
  ///
  /// Null when it is disabled, when it was already shown for this financial month ([lastPlanned]),
  /// or when the last day of the month is over.
  static DeviceNotification? planMonthEnd(
    NotificationSettings settings,
    MonthEndSummary monthEndSummary,
    DateTime now, {
    required PlannedMonthEndNotification? lastPlanned,
  }) {
    if (!settings.monthEndEnabled ||
        _isAlreadyShown(lastPlanned, monthEndSummary, now)) {
      return null;
    }

    final date = _firstMonthEndDate(settings, monthEndSummary, now);
    if (date == null) {
      return null;
    }

    return DeviceNotification(
      id: _monthEndId,
      channel: DeviceNotificationChannel.monthEnd,
      date: date,
      message: NotificationMessages.monthEnd(
        daysLeft: daysBetween(date, monthEndSummary.nextStartDate),
        monthEndSummary: monthEndSummary,
      ),
    );
  }

  /// Whether the notification of the end of this financial month was already shown.
  static bool _isAlreadyShown(
    PlannedMonthEndNotification? lastPlanned,
    MonthEndSummary monthEndSummary,
    DateTime now,
  ) {
    if (lastPlanned == null) {
      return false;
    }

    final isSameMonth =
        daysBetween(lastPlanned.monthStartDate, monthEndSummary.startDate) == 0;

    return isSameMonth && !lastPlanned.date.isAfter(now);
  }

  /// The first time of the reminders after [now], among the last days of the financial month.
  static DateTime? _firstMonthEndDate(
    NotificationSettings settings,
    MonthEndSummary monthEndSummary,
    DateTime now,
  ) {
    final nextStartDay = dayOf(monthEndSummary.nextStartDate);
    final firstDay = addDays(nextStartDay, -settings.monthEndDaysBefore);
    final today = dayOf(now);

    for (
      var day = firstDay.isAfter(today) ? firstDay : today;
      day.isBefore(nextStartDay);
      day = addDays(day, 1)
    ) {
      final date = _atReminderTime(day, settings);
      if (date.isAfter(now)) {
        return date;
      }
    }

    return null;
  }

  /// The notification of the end of the month to remember once the notifications are planned again.
  static PlannedMonthEndNotification? _plannedMonthEndToRemember(
    DeviceNotification? monthEndNotification,
    MonthEndSummary monthEndSummary,
    PlannedMonthEndNotification? lastPlanned,
    DateTime now,
  ) {
    if (monthEndNotification != null) {
      return PlannedMonthEndNotification(
        monthStartDate: monthEndSummary.startDate,
        date: monthEndNotification.date,
      );
    }

    /* Planned again without it: a notification still to come will not be shown, so it is forgotten */
    final isLastPlannedStillToCome =
        lastPlanned != null && lastPlanned.date.isAfter(now);
    if (isLastPlannedStillToCome) {
      return null;
    }

    return lastPlanned;
  }

  /*======*/
  /* TEST */
  /*======*/
  /// The notification that the user sends to check that this device shows the notifications.
  static DeviceNotification planTest(DateTime now) {
    return DeviceNotification(
      id: _testId,
      channel: DeviceNotificationChannel.reminders,
      date: now,
      message: NotificationMessages.test,
    );
  }

  /*===========*/
  /* UTILITIES */
  /*===========*/
  /// The Monday of the week of [date], at midnight.
  static DateTime _mondayOf(DateTime date) {
    return addDays(dayOf(date), DateTime.monday - date.weekday);
  }

  /// The time of the reminders on [day].
  static DateTime _atReminderTime(DateTime day, NotificationSettings settings) {
    return DateTime(
      day.year,
      day.month,
      day.day,
      settings.reminderHour,
      settings.reminderMinute,
    );
  }
}
