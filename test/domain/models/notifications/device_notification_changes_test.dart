import 'package:econoris_app/domain/models/notifications/device_notification.dart';
import 'package:econoris_app/domain/models/notifications/device_notification_changes.dart';
import 'package:econoris_app/domain/models/notifications/notification_message.dart';
import 'package:econoris_app/domain/models/notifications/notification_messages.dart';
import 'package:flutter_test/flutter_test.dart';

/* The reminder of every Monday at 13:00, planned first for Monday, December 7th 2026 */
final DeviceNotification plannedMondayReminder = DeviceNotification(
  id: 1001,
  channel: DeviceNotificationChannel.reminders,
  date: DateTime(2026, 12, 7, 13),
  repeatsWeekly: true,
  message: NotificationMessages.reminder(DateTime.monday),
);

/* The notification of the end of the month, on Monday, December 14th 2026 at 13:00 */
final DeviceNotification plannedMonthEnd = DeviceNotification(
  id: 2000,
  channel: DeviceNotificationChannel.monthEnd,
  date: DateTime(2026, 12, 14, 13),
  message: const NotificationMessage(
    title: 'Fin du mois dans 7 jours',
    body: 'Argent disponible : 320,76 €.',
  ),
);

/// The reminder of Monday, as a new plan wants it: from the day of [nextTime], at [hour].
DeviceNotification wantedMondayReminder({
  required DateTime nextTime,
  int hour = 13,
}) {
  return plannedMondayReminder.copyWith(
    date: DateTime(nextTime.year, nextTime.month, nextTime.day, hour),
  );
}

void main() {
  group('DeviceNotificationChanges.between', () {
    test('plans every wanted notification again, far from their times', () {
      final wanted = wantedMondayReminder(nextTime: DateTime(2026, 12, 14));

      final changes = DeviceNotificationChanges.between(
        plannedNotifications: [plannedMondayReminder],
        wantedNotifications: [wanted],
        now: DateTime(2026, 12, 9, 10),
      );

      /* Planned again: Android forgets the notifications of a force stopped application */
      expect(changes.notificationsToPlan, [wanted]);
      expect(changes.idsToCancel, isEmpty);
    });

    test('keeps a reminder of every week whose time just came', () {
      final changes = DeviceNotificationChanges.between(
        plannedNotifications: [plannedMondayReminder],
        wantedNotifications: [
          wantedMondayReminder(nextTime: DateTime(2026, 12, 21)),
        ],
        now: DateTime(2026, 12, 14, 13, 20),
      );

      expect(changes.notificationsToPlan, isEmpty);
      expect(changes.idsToCancel, isEmpty);
    });

    test('plans a reminder changed by the user, even right after its time', () {
      final wanted = wantedMondayReminder(
        nextTime: DateTime(2026, 12, 14),
        hour: 18,
      );

      final changes = DeviceNotificationChanges.between(
        plannedNotifications: [plannedMondayReminder],
        wantedNotifications: [wanted],
        now: DateTime(2026, 12, 14, 13, 20),
      );

      expect(changes.notificationsToPlan, [wanted]);
    });

    test('plans the reminder again an hour after its time', () {
      final wanted = wantedMondayReminder(nextTime: DateTime(2026, 12, 21));

      final changes = DeviceNotificationChanges.between(
        plannedNotifications: [plannedMondayReminder],
        wantedNotifications: [wanted],
        now: DateTime(2026, 12, 14, 14, 1),
      );

      expect(changes.notificationsToPlan, [wanted]);
    });

    test(
      'keeps the notification of the end of the month waiting to be shown',
      () {
        final changes = DeviceNotificationChanges.between(
          plannedNotifications: [plannedMonthEnd],
          wantedNotifications: const [],
          now: DateTime(2026, 12, 14, 13, 10),
        );

        expect(changes.idsToCancel, isEmpty);
      },
    );

    test('cancels the notifications that are no longer wanted', () {
      final changes = DeviceNotificationChanges.between(
        plannedNotifications: [plannedMondayReminder, plannedMonthEnd],
        wantedNotifications: const [],
        now: DateTime(2026, 12, 9, 10),
      );

      expect(changes.idsToCancel, [1001, 2000]);
    });

    test('cancels a reminder of every week no longer wanted, even right after its time', () {
      /* Kept, Android would show it again the next weeks */
      final changes = DeviceNotificationChanges.between(
        plannedNotifications: [plannedMondayReminder],
        wantedNotifications: const [],
        now: DateTime(2026, 12, 14, 13, 5),
      );

      expect(changes.idsToCancel, [1001]);
    });

    test('cancels a notification still planned an hour after its time', () {
      final changes = DeviceNotificationChanges.between(
        plannedNotifications: [plannedMonthEnd],
        wantedNotifications: const [],
        now: DateTime(2026, 12, 14, 14, 30),
      );

      expect(changes.idsToCancel, [2000]);
    });
  });

  group('DeviceNotificationChanges.isWaitingToBeShown', () {
    test('finds the last time of a reminder of every week', () {
      bool isWaitingAt(DateTime now) =>
          DeviceNotificationChanges.isWaitingToBeShown(
            plannedMondayReminder,
            now,
          );

      expect(isWaitingAt(DateTime(2026, 12, 7, 12, 59)), isFalse);
      expect(isWaitingAt(DateTime(2026, 12, 7, 13)), isTrue);
      expect(isWaitingAt(DateTime(2026, 12, 28, 13, 59)), isTrue);
      expect(isWaitingAt(DateTime(2026, 12, 28, 14)), isFalse);
      expect(isWaitingAt(DateTime(2026, 12, 29, 13, 30)), isFalse);
    });
  });
}
