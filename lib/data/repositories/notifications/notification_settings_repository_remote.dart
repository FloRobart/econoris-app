import 'package:econoris_app/data/models/notifications/notification_settings_dto.dart';
import 'package:econoris_app/data/models/notifications/update/notification_settings_update_dto.dart';
import 'package:econoris_app/data/services/api/notifications/notification_settings_api_client.dart';

/// Reads and saves the notification settings with the remote API.
class NotificationSettingsRepositoryRemote {
  const NotificationSettingsRepositoryRemote({
    required this.notificationSettingsApiClient,
  });

  final NotificationSettingsApiClient notificationSettingsApiClient;

  Future<NotificationSettingsDto> getNotificationSettings() async {
    final settingsJson = await notificationSettingsApiClient
        .getNotificationSettings();

    return NotificationSettingsDto.fromJson(settingsJson);
  }

  Future<NotificationSettingsDto> updateNotificationSettings(
    NotificationSettingsUpdateDto body,
  ) async {
    final settingsJson = await notificationSettingsApiClient
        .updateNotificationSettings(body.toJson());

    return NotificationSettingsDto.fromJson(settingsJson);
  }
}
