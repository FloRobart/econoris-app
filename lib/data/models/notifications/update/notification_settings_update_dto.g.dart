// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_settings_update_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NotificationSettingsUpdateDto _$NotificationSettingsUpdateDtoFromJson(
  Map<String, dynamic> json,
) => _NotificationSettingsUpdateDto(
  remindersEnabled: json['reminders_enabled'] as bool,
  reminderDays: (json['reminder_days'] as List<dynamic>)
      .map((e) => (e as num).toInt())
      .toList(),
  reminderTime: json['reminder_time'] as String,
  reminderWeekInterval: (json['reminder_week_interval'] as num).toInt(),
  monthEndEnabled: json['month_end_enabled'] as bool,
  monthEndDaysBefore: (json['month_end_days_before'] as num).toInt(),
  timeZone: json['time_zone'] as String,
);

Map<String, dynamic> _$NotificationSettingsUpdateDtoToJson(
  _NotificationSettingsUpdateDto instance,
) => <String, dynamic>{
  'reminders_enabled': instance.remindersEnabled,
  'reminder_days': instance.reminderDays,
  'reminder_time': instance.reminderTime,
  'reminder_week_interval': instance.reminderWeekInterval,
  'month_end_enabled': instance.monthEndEnabled,
  'month_end_days_before': instance.monthEndDaysBefore,
  'time_zone': instance.timeZone,
};
