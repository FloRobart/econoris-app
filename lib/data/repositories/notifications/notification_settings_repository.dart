import 'package:econoris_app/data/repositories/notifications/notification_settings_repository_impl.dart';
import 'package:econoris_app/data/repositories/notifications/notification_settings_repository_remote.dart';
import 'package:econoris_app/data/services/api/notifications/notification_settings_api_client.dart';
import 'package:econoris_app/data/services/time_zone/device_time_zone_service.dart';
import 'package:econoris_app/domain/models/notifications/notification_settings.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the [NotificationSettingsRepository].
final notificationSettingsRepositoryProvider =
    Provider<NotificationSettingsRepository>((ref) {
      final remote = NotificationSettingsRepositoryRemote(
        notificationSettingsApiClient: ref.read(
          notificationSettingsApiClientProvider,
        ),
      );

      return NotificationSettingsRepositoryImpl(
        remote: remote,
        deviceTimeZoneService: const DeviceTimeZoneService(),
      );
    });

/// Repository interface for the notification settings of the user.
abstract class NotificationSettingsRepository {
  Future<NotificationSettings> getNotificationSettings();

  /// Saves the settings, and returns them as saved.
  Future<NotificationSettings> updateNotificationSettings(
    NotificationSettings settings,
  );

  /// The IANA time zone of this device, null when the device does not tell it.
  Future<String?> getDeviceTimeZone();
}
