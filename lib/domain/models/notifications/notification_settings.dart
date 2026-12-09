import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_settings.freezed.dart';

/// The notifications chosen by the user: the reminders to note the expenses, and the notification
/// of the end of the financial month. The same settings apply to every device of the user.
@freezed
abstract class NotificationSettings with _$NotificationSettings {
  const factory NotificationSettings({
    required bool remindersEnabled,

    /// Days of the reminders, from 1 (Monday) to 7 (Sunday), like [DateTime.weekday].
    required List<int> reminderDays,

    /// Time of the reminders, and of the notification of the end of the month.
    required int reminderHour,
    required int reminderMinute,

    /// The reminders come back every this number of weeks: 1 every week, 2 every other week...
    required int reminderWeekInterval,

    /// Monday of a week with reminders: the next ones come every [reminderWeekInterval] weeks from it.
    required DateTime reminderWeekAnchor,

    required bool monthEndEnabled,

    /// The notification of the end of the month comes this number of days before the next salary.
    required int monthEndDaysBefore,

    /// IANA time zone of the user, "Europe/Paris": the server sends the notifications of the browsers
    /// at the times of this time zone.
    required String timeZone,
  }) = _NotificationSettings;
}
