import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_message.freezed.dart';

/// The text of a notification.
@freezed
abstract class NotificationMessage with _$NotificationMessage {
  const factory NotificationMessage({
    required String title,
    required String body,
  }) = _NotificationMessage;
}
