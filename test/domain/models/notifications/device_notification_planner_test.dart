import 'package:econoris_app/domain/models/notifications/device_notification.dart';
import 'package:econoris_app/domain/models/notifications/device_notification_planner.dart';
import 'package:econoris_app/domain/models/notifications/month_end_summary.dart';
import 'package:econoris_app/domain/models/notifications/notification_messages.dart';
import 'package:econoris_app/domain/models/notifications/notification_settings.dart';
import 'package:econoris_app/domain/models/notifications/planned_month_end_notification.dart';
import 'package:flutter_test/flutter_test.dart';

/* The default settings: Monday and Friday at 13:00, every week, and the end of the month 7 days before */
final NotificationSettings defaultSettings = NotificationSettings(
  remindersEnabled: true,
  reminderDays: const [DateTime.monday, DateTime.friday],
  reminderHour: 13,
  reminderMinute: 0,
  reminderWeekInterval: 1,
  reminderWeekAnchor: DateTime(2026, 12, 7),
  monthEndEnabled: true,
  monthEndDaysBefore: 7,
  timeZone: 'Europe/Paris',
);

/* A financial month from the salary of November 28th to the one of December 28th */
final MonthEndSummary monthEndSummary = MonthEndSummary(
  startDate: DateTime(2026, 11, 28),
  nextStartDate: DateTime(2026, 12, 28),
  possibleExpenses: 234.5,
  hasIncome: true,
);

/* Wednesday, December 9th 2026, 10:00 */
final DateTime wednesdayMorning = DateTime(2026, 12, 9, 10);

List<DateTime> datesOf(List<DeviceNotification> notifications) {
  return notifications.map((notification) => notification.date).toList();
}

void main() {
  group('DeviceNotificationPlanner.planReminders', () {
    test('plans the reminders of Monday and Friday at 13:00, every week', () {
      final reminders = DeviceNotificationPlanner.planReminders(
        defaultSettings,
        wednesdayMorning,
      );

      expect(datesOf(reminders), [
        DateTime(2026, 12, 14, 13),
        DateTime(2026, 12, 11, 13),
      ]);
      expect(reminders.map((reminder) => reminder.id), [1001, 1005]);
      expect(reminders.every((reminder) => reminder.repeatsWeekly), isTrue);
      expect(
        reminders.every(
          (reminder) => reminder.channel == DeviceNotificationChannel.reminders,
        ),
        isTrue,
      );
      expect(reminders.first.message.title, 'Notez vos dépenses du week-end');
      expect(reminders.last.message.title, 'Notez vos dépenses de la semaine');
    });

    test('plans the reminder of today while its time is still to come', () {
      final reminders = DeviceNotificationPlanner.planReminders(
        defaultSettings,
        DateTime(2026, 12, 7, 12, 59),
      );

      expect(reminders.first.date, DateTime(2026, 12, 7, 13));
    });

    test('plans the reminder of today next week once its time is over', () {
      final reminders = DeviceNotificationPlanner.planReminders(
        defaultSettings,
        DateTime(2026, 12, 7, 13),
      );

      expect(reminders.first.date, DateTime(2026, 12, 14, 13));
    });

    test('plans nothing when the reminders are disabled', () {
      final reminders = DeviceNotificationPlanner.planReminders(
        defaultSettings.copyWith(remindersEnabled: false),
        wednesdayMorning,
      );

      expect(reminders, isEmpty);
    });

    test('plans the reminders of every other week one by one', () {
      final reminders = DeviceNotificationPlanner.planReminders(
        defaultSettings.copyWith(reminderWeekInterval: 2),
        wednesdayMorning,
      );

      /* The week of reference has reminders: its Monday is over, its Friday is still to come */
      expect(datesOf(reminders).take(4), [
        DateTime(2026, 12, 11, 13),
        DateTime(2026, 12, 21, 13),
        DateTime(2026, 12, 25, 13),
        DateTime(2027, 1, 4, 13),
      ]);

      /* 6 weeks with reminders among the 12 planned weeks, without the Monday that is over */
      expect(reminders, hasLength(11));
      expect(reminders.any((reminder) => reminder.repeatsWeekly), isFalse);
      expect(reminders[1].message.title, 'Notez vos dépenses du week-end');
    });

    test('gives each reminder planned one by one an identifier of its own', () {
      final reminders = DeviceNotificationPlanner.planReminders(
        defaultSettings.copyWith(
          reminderWeekInterval: 2,
          reminderDays: const [1, 2, 3, 4, 5, 6, 7],
        ),
        wednesdayMorning,
      );
      final ids = reminders.map((reminder) => reminder.id);

      expect(ids.toSet(), hasLength(reminders.length));
      expect(ids.every((id) => id >= 1100 && id < 1200), isTrue);
    });

    test('keeps the identifier of a reminder from one plan to the next', () {
      final settings = defaultSettings.copyWith(reminderWeekInterval: 2);

      final reminderPlannedOnWednesday =
          DeviceNotificationPlanner.planReminders(
            settings,
            wednesdayMorning,
          ).first;
      final reminderPlannedOnThursday = DeviceNotificationPlanner.planReminders(
        settings,
        DateTime(2026, 12, 10, 10),
      ).first;

      expect(reminderPlannedOnThursday.date, reminderPlannedOnWednesday.date);
      expect(reminderPlannedOnThursday.id, reminderPlannedOnWednesday.id);
    });

    test('plans nothing in the weeks without reminders', () {
      final reminders = DeviceNotificationPlanner.planReminders(
        defaultSettings.copyWith(
          reminderWeekInterval: 2,
          reminderWeekAnchor: DateTime(2026, 11, 30),
        ),
        wednesdayMorning,
      );

      expect(datesOf(reminders).take(3), [
        DateTime(2026, 12, 14, 13),
        DateTime(2026, 12, 18, 13),
        DateTime(2026, 12, 28, 13),
      ]);
    });

    test('counts the weeks before the week of reference too', () {
      final reminders = DeviceNotificationPlanner.planReminders(
        defaultSettings.copyWith(
          reminderWeekInterval: 3,
          reminderWeekAnchor: DateTime(2026, 12, 21),
        ),
        wednesdayMorning,
      );

      expect(datesOf(reminders).take(3), [
        DateTime(2026, 12, 21, 13),
        DateTime(2026, 12, 25, 13),
        DateTime(2027, 1, 11, 13),
      ]);
    });

    test('keeps the time of the reminders when the clocks change', () {
      final reminders = DeviceNotificationPlanner.planReminders(
        defaultSettings.copyWith(
          reminderWeekInterval: 2,
          reminderWeekAnchor: DateTime(2026, 10, 12),
          reminderMinute: 30,
        ),
        DateTime(2026, 10, 13, 10),
      );

      expect(
        reminders.every(
          (reminder) => reminder.date.hour == 13 && reminder.date.minute == 30,
        ),
        isTrue,
      );
    });
  });

  group('DeviceNotificationPlanner.planMonthEnd', () {
    test(
      'plans it 7 days before the next salary, at the time of the reminders',
      () {
        final notification = DeviceNotificationPlanner.planMonthEnd(
          defaultSettings,
          monthEndSummary,
          wednesdayMorning,
          lastPlanned: null,
        );

        expect(notification, isNotNull);
        expect(notification!.date, DateTime(2026, 12, 21, 13));
        expect(notification.id, 2000);
        expect(notification.channel, DeviceNotificationChannel.monthEnd);
        expect(notification.repeatsWeekly, isFalse);
        expect(notification.message.title, 'Fin du mois dans 7 jours');
        expect(
          notification.message.body,
          startsWith('Argent disponible : 234,50'),
        );
      },
    );

    test(
      'plans it on the next day once the last days of the month started',
      () {
        final notification = DeviceNotificationPlanner.planMonthEnd(
          defaultSettings,
          monthEndSummary,
          DateTime(2026, 12, 24, 14),
          lastPlanned: null,
        );

        expect(notification!.date, DateTime(2026, 12, 25, 13));
        expect(notification.message.title, 'Fin du mois dans 3 jours');
      },
    );

    test('says "demain" on the last day of the month', () {
      final notification = DeviceNotificationPlanner.planMonthEnd(
        defaultSettings,
        monthEndSummary,
        DateTime(2026, 12, 27, 10),
        lastPlanned: null,
      );

      expect(notification!.date, DateTime(2026, 12, 27, 13));
      expect(notification.message.title, 'Fin du mois demain');
    });

    test('plans nothing once the last time of the month is over', () {
      final notification = DeviceNotificationPlanner.planMonthEnd(
        defaultSettings,
        monthEndSummary,
        DateTime(2026, 12, 27, 13),
        lastPlanned: null,
      );

      expect(notification, isNull);
    });

    test('plans nothing when it is disabled', () {
      final notification = DeviceNotificationPlanner.planMonthEnd(
        defaultSettings.copyWith(monthEndEnabled: false),
        monthEndSummary,
        wednesdayMorning,
        lastPlanned: null,
      );

      expect(notification, isNull);
    });

    test('plans nothing when it was already shown in this financial month', () {
      final notification = DeviceNotificationPlanner.planMonthEnd(
        defaultSettings.copyWith(monthEndDaysBefore: 5),
        monthEndSummary,
        DateTime(2026, 12, 22, 10),
        lastPlanned: PlannedMonthEndNotification(
          monthStartDate: DateTime(2026, 11, 28),
          date: DateTime(2026, 12, 21, 13),
        ),
      );

      expect(notification, isNull);
    });

    test('plans it again when the one planned before is still to come', () {
      final notification = DeviceNotificationPlanner.planMonthEnd(
        defaultSettings.copyWith(monthEndDaysBefore: 5),
        monthEndSummary,
        wednesdayMorning,
        lastPlanned: PlannedMonthEndNotification(
          monthStartDate: DateTime(2026, 11, 28),
          date: DateTime(2026, 12, 21, 13),
        ),
      );

      expect(notification!.date, DateTime(2026, 12, 23, 13));
      expect(notification.message.title, 'Fin du mois dans 5 jours');
    });

    test('plans the one of a new financial month', () {
      final notification = DeviceNotificationPlanner.planMonthEnd(
        defaultSettings,
        monthEndSummary,
        wednesdayMorning,
        lastPlanned: PlannedMonthEndNotification(
          monthStartDate: DateTime(2026, 10, 28),
          date: DateTime(2026, 11, 21, 13),
        ),
      );

      expect(notification!.date, DateTime(2026, 12, 21, 13));
    });
  });

  group('DeviceNotificationPlanner.plan', () {
    test(
      'plans every notification and remembers the one of the end of the month',
      () {
        final plan = DeviceNotificationPlanner.plan(
          settings: defaultSettings,
          monthEndSummary: monthEndSummary,
          now: wednesdayMorning,
          lastPlannedMonthEnd: null,
        );

        expect(plan.notifications.map((notification) => notification.id), [
          1001,
          1005,
          2000,
        ]);
        expect(
          plan.plannedMonthEnd,
          PlannedMonthEndNotification(
            monthStartDate: DateTime(2026, 11, 28),
            date: DateTime(2026, 12, 21, 13),
          ),
        );
      },
    );

    test(
      'forgets the notification of the end of the month that will not be shown',
      () {
        final plan = DeviceNotificationPlanner.plan(
          settings: defaultSettings.copyWith(monthEndEnabled: false),
          monthEndSummary: monthEndSummary,
          now: wednesdayMorning,
          lastPlannedMonthEnd: PlannedMonthEndNotification(
            monthStartDate: DateTime(2026, 11, 28),
            date: DateTime(2026, 12, 21, 13),
          ),
        );

        expect(plan.notifications.map((notification) => notification.id), [
          1001,
          1005,
        ]);
        expect(plan.plannedMonthEnd, isNull);
      },
    );

    test(
      'remembers the notification of the end of the month already shown',
      () {
        final shownMonthEnd = PlannedMonthEndNotification(
          monthStartDate: DateTime(2026, 11, 28),
          date: DateTime(2026, 12, 21, 13),
        );

        final plan = DeviceNotificationPlanner.plan(
          settings: defaultSettings,
          monthEndSummary: monthEndSummary,
          now: DateTime(2026, 12, 22, 10),
          lastPlannedMonthEnd: shownMonthEnd,
        );

        expect(
          plan.notifications.any(
            (notification) =>
                notification.channel == DeviceNotificationChannel.monthEnd,
          ),
          isFalse,
        );
        expect(plan.plannedMonthEnd, shownMonthEnd);
      },
    );
  });

  group('DeviceNotificationPlanner.planTest', () {
    test('shows the notification of test right away', () {
      final notification = DeviceNotificationPlanner.planTest(wednesdayMorning);

      expect(notification.id, 3000);
      expect(notification.date, wednesdayMorning);
      expect(notification.message, NotificationMessages.test);
    });
  });
}
