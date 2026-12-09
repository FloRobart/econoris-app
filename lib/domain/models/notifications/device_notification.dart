import 'package:econoris_app/domain/models/notifications/notification_message.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'device_notification.freezed.dart';

/// Kinds of the notifications of the device: the user can mute each kind in the settings of the phone.
enum DeviceNotificationChannel { reminders, monthEnd }

/// A notification that this device shows by itself at the given date, without the server.
@freezed
abstract class DeviceNotification with _$DeviceNotification {
  const factory DeviceNotification({
    /// A notification replaces the shown notification that has the same identifier.
    required int id,
    required DeviceNotificationChannel channel,

    /// Day and time of the notification, in the time of the device.
    required DateTime date,

    /// Whether the notification comes back every week, on the same day at the same time.
    @Default(false) bool repeatsWeekly,
    required NotificationMessage message,
  }) = _DeviceNotification;
}
