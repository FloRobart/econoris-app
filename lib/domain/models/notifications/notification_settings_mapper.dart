import 'package:econoris_app/data/models/notifications/update/notification_settings_update_dto.dart';
import 'package:econoris_app/domain/models/notifications/notification_settings.dart';

extension NotificationSettingsMapper on NotificationSettings {
  NotificationSettingsUpdateDto toUpdateDto() {
    return NotificationSettingsUpdateDto(
      remindersEnabled: remindersEnabled,
      reminderDays: reminderDays,
      reminderTime: '${_twoDigits(reminderHour)}:${_twoDigits(reminderMinute)}',
      reminderWeekInterval: reminderWeekInterval,
      monthEndEnabled: monthEndEnabled,
      monthEndDaysBefore: monthEndDaysBefore,
      timeZone: timeZone,
    );
  }

  /// "13:05": the API reads the time with two digits for the hour and the minutes.
  String _twoDigits(int number) {
    return number.toString().padLeft(2, '0');
  }
}
