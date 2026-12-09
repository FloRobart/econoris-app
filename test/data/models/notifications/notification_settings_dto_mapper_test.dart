import 'package:econoris_app/data/models/notifications/notification_settings_dto.dart';
import 'package:econoris_app/data/models/notifications/notification_settings_dto_mapper.dart';
import 'package:econoris_app/domain/models/notifications/notification_settings.dart';
import 'package:econoris_app/domain/models/notifications/notification_settings_mapper.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // Raw JSON of the default settings, as returned by GET /notification-settings
  final Map<String, dynamic> defaultSettingsJson = {
    'reminders_enabled': true,
    'reminder_days': [1, 5],
    'reminder_time': '13:00',
    'reminder_week_interval': 1,
    'reminder_week_anchor': '2026-12-07',
    'month_end_enabled': true,
    'month_end_days_before': 7,
    'time_zone': 'Europe/Paris',
  };

  group('NotificationSettingsDtoMapper.toDomain', () {
    test('reads the settings sent by the API', () {
      final settings = NotificationSettingsDto.fromJson(defaultSettingsJson)
          .toDomain();

      expect(
        settings,
        NotificationSettings(
          remindersEnabled: true,
          reminderDays: const [DateTime.monday, DateTime.friday],
          reminderHour: 13,
          reminderMinute: 0,
          reminderWeekInterval: 1,
          reminderWeekAnchor: DateTime(2026, 12, 7),
          monthEndEnabled: true,
          monthEndDaysBefore: 7,
          timeZone: 'Europe/Paris',
        ),
      );
    });

    test('reads the hour and the minutes of the time', () {
      final settings = NotificationSettingsDto.fromJson({
        ...defaultSettingsJson,
        'reminder_time': '08:45',
      }).toDomain();

      expect(settings.reminderHour, 8);
      expect(settings.reminderMinute, 45);
    });
  });

  group('NotificationSettingsMapper.toUpdateDto', () {
    test('writes the time with two digits, without the week of reference', () {
      final settings = NotificationSettingsDto.fromJson(defaultSettingsJson)
          .toDomain()
          .copyWith(reminderHour: 9, reminderMinute: 5);

      final json = settings.toUpdateDto().toJson();

      expect(json, {
        'reminders_enabled': true,
        'reminder_days': [1, 5],
        'reminder_time': '09:05',
        'reminder_week_interval': 1,
        'month_end_enabled': true,
        'month_end_days_before': 7,
        'time_zone': 'Europe/Paris',
      });
    });
  });
}
