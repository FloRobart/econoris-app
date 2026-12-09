import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_settings_dto.freezed.dart';
part 'notification_settings_dto.g.dart';

/// The notification settings of the user, as sent by the API (GET and PUT /notification-settings).
@freezed
abstract class NotificationSettingsDto with _$NotificationSettingsDto {
  const factory NotificationSettingsDto({
    @JsonKey(name: 'reminders_enabled') required bool remindersEnabled,
    @JsonKey(name: 'reminder_days') required List<int> reminderDays,

    /// "13:00"
    @JsonKey(name: 'reminder_time') required String reminderTime,
    @JsonKey(name: 'reminder_week_interval') required int reminderWeekInterval,

    /// "2026-12-07"
    @JsonKey(name: 'reminder_week_anchor') required String reminderWeekAnchor,
    @JsonKey(name: 'month_end_enabled') required bool monthEndEnabled,
    @JsonKey(name: 'month_end_days_before') required int monthEndDaysBefore,
    @JsonKey(name: 'time_zone') required String timeZone,
  }) = _NotificationSettingsDto;

  factory NotificationSettingsDto.fromJson(Map<String, dynamic> json) =>
      _$NotificationSettingsDtoFromJson(json);
}
