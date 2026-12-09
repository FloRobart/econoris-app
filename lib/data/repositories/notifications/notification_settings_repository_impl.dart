import 'package:econoris_app/data/models/notifications/notification_settings_dto_mapper.dart';
import 'package:econoris_app/data/repositories/notifications/notification_settings_repository.dart';
import 'package:econoris_app/data/repositories/notifications/notification_settings_repository_remote.dart';
import 'package:econoris_app/data/services/time_zone/device_time_zone_service.dart';
import 'package:econoris_app/domain/models/notifications/notification_settings.dart';
import 'package:econoris_app/domain/models/notifications/notification_settings_mapper.dart';

/// Repository of the notification settings, kept by the remote API.
class NotificationSettingsRepositoryImpl
    implements NotificationSettingsRepository {
  const NotificationSettingsRepositoryImpl({
    required this.remote,
    required this.deviceTimeZoneService,
  });

  final NotificationSettingsRepositoryRemote remote;
  final DeviceTimeZoneService deviceTimeZoneService;

  @override
  Future<NotificationSettings> getNotificationSettings() async {
    final settingsDto = await remote.getNotificationSettings();
    return settingsDto.toDomain();
  }

  @override
  Future<NotificationSettings> updateNotificationSettings(
    NotificationSettings settings,
  ) async {
    final savedSettingsDto = await remote.updateNotificationSettings(
      settings.toUpdateDto(),
    );

    return savedSettingsDto.toDomain();
  }

  @override
  Future<String?> getDeviceTimeZone() {
    return deviceTimeZoneService.readTimeZone();
  }
}
