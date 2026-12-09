import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_settings_update_dto.freezed.dart';
part 'notification_settings_update_dto.g.dart';

/// The notification settings sent to the API (PUT /notification-settings).
/// Without the week of reference of the reminders: the API chooses it.
@freezed
abstract class NotificationSettingsUpdateDto
    with _$NotificationSettingsUpdateDto {
  const factory NotificationSettingsUpdateDto({
    @JsonKey(name: 'reminders_enabled') required bool remindersEnabled,
    @JsonKey(name: 'reminder_days') required List<int> reminderDays,

    /// "13:00"
    @JsonKey(name: 'reminder_time') required String reminderTime,
    @JsonKey(name: 'reminder_week_interval') required int reminderWeekInterval,
    @JsonKey(name: 'month_end_enabled') required bool monthEndEnabled,
    @JsonKey(name: 'month_end_days_before') required int monthEndDaysBefore,
    @JsonKey(name: 'time_zone') required String timeZone,
  }) = _NotificationSettingsUpdateDto;

  factory NotificationSettingsUpdateDto.fromJson(Map<String, dynamic> json) =>
      _$NotificationSettingsUpdateDtoFromJson(json);
}
