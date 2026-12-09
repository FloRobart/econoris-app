import 'package:econoris_app/config/app_config.dart';
import 'package:econoris_app/data/services/api/api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the [NotificationSettingsApiClient].
final notificationSettingsApiClientProvider =
    Provider<NotificationSettingsApiClient>((ref) {
      return NotificationSettingsApiClient(
        apiClient: ref.read(apiClientProvider),
      );
    });

/// Notification settings-specific API wrapper using the shared [ApiClient] transport.
class NotificationSettingsApiClient {
  const NotificationSettingsApiClient({required this.apiClient});

  final ApiClient apiClient;

  /* Read at each request: the user can choose another server while the application runs */
  static String get _baseUrl => '${AppConfig.dataUrl}/notification-settings';

  /// Gets the notification settings of the user: the default ones when the user never changed them.
  Future<Map<String, dynamic>> getNotificationSettings() async {
    final response = await apiClient.request(
      HttpMethod.get,
      _baseUrl,
      authenticated: true,
    );

    return _toJsonObject(response.data);
  }

  /// Replaces the notification settings of the user, and gets them as saved.
  Future<Map<String, dynamic>> updateNotificationSettings(
    Map<String, dynamic> body,
  ) async {
    final response = await apiClient.request(
      HttpMethod.put,
      _baseUrl,
      authenticated: true,
      body: body,
    );

    return _toJsonObject(response.data);
  }

  Map<String, dynamic> _toJsonObject(dynamic rawData) {
    if (rawData is Map) {
      return Map<String, dynamic>.from(rawData);
    }

    throw FormatException(
      'Unexpected notification settings payload type: ${rawData.runtimeType}',
    );
  }
}
