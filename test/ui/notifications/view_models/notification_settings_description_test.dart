import 'package:econoris_app/domain/models/notifications/notification_settings.dart';
import 'package:econoris_app/ui/notifications/view_models/notification_settings_description.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final defaultSettings = NotificationSettings(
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

  group('describeReminders', () {
    test('names the days and the time of the reminders', () {
      expect(describeReminders(defaultSettings), 'Lundi et vendredi à 13:00');
    });

    test('names a single day', () {
      final settings = defaultSettings.copyWith(
        reminderDays: const [DateTime.sunday],
        reminderHour: 19,
      );

      expect(describeReminders(settings), 'Dimanche à 19:00');
    });

    test('says "Tous les jours" when every day has a reminder', () {
      final settings = defaultSettings.copyWith(
        reminderDays: const [1, 2, 3, 4, 5, 6, 7],
        reminderHour: 8,
        reminderMinute: 5,
      );

      expect(describeReminders(settings), 'Tous les jours à 08:05');
    });

    test('adds how often the reminders come back', () {
      final settings = defaultSettings.copyWith(
        reminderDays: const [
          DateTime.monday,
          DateTime.wednesday,
          DateTime.friday,
        ],
        reminderWeekInterval: 2,
      );

      expect(
        describeReminders(settings),
        'Lundi, mercredi et vendredi à 13:00, une semaine sur deux',
      );
    });

    test('says when the reminders are disabled', () {
      final settings = defaultSettings.copyWith(remindersEnabled: false);

      expect(describeReminders(settings), 'Rappels désactivés');
    });
  });
}
