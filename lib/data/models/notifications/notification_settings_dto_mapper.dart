import 'package:econoris_app/data/models/notifications/notification_settings_dto.dart';
import 'package:econoris_app/domain/models/notifications/notification_settings.dart';

extension NotificationSettingsDtoMapper on NotificationSettingsDto {
  NotificationSettings toDomain() {
    final reminderTimeParts = reminderTime.split(':');

    return NotificationSettings(
      remindersEnabled: remindersEnabled,
      reminderDays: reminderDays,
      reminderHour: int.parse(reminderTimeParts[0]),
      reminderMinute: int.parse(reminderTimeParts[1]),
      reminderWeekInterval: reminderWeekInterval,
      reminderWeekAnchor: DateTime.parse(reminderWeekAnchor),
      monthEndEnabled: monthEndEnabled,
      monthEndDaysBefore: monthEndDaysBefore,
      timeZone: timeZone,
    );
  }
}
