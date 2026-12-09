import 'package:econoris_app/config/app_config.dart';
import 'package:econoris_app/data/services/api/api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the [PushSubscriptionApiClient].
final pushSubscriptionApiClientProvider = Provider<PushSubscriptionApiClient>((
  ref,
) {
  return PushSubscriptionApiClient(apiClient: ref.read(apiClientProvider));
});

/// Push subscriptions-specific API wrapper using the shared [ApiClient] transport:
/// the browsers where the server sends the notifications of the user.
class PushSubscriptionApiClient {
  const PushSubscriptionApiClient({required this.apiClient});

  final ApiClient apiClient;

  /* Read at each request: the user can choose another server while the application runs */
  static String get _baseUrl => '${AppConfig.dataUrl}/push-subscriptions';

  /// Gets the public key of the server, which a browser needs to subscribe to its notifications.
  Future<String> getVapidPublicKey() async {
    final response = await apiClient.request(
      HttpMethod.get,
      '$_baseUrl/public-key',
      authenticated: true,
    );

    final dynamic rawData = response.data;
    if (rawData is Map && rawData['public_key'] is String) {
      return rawData['public_key'] as String;
    }

    throw FormatException(
      'Unexpected VAPID public key payload: ${rawData.runtimeType}',
    );
  }

  /// Saves the subscription of a browser: the server sends the notifications of the user to [endpoint].
  Future<void> createPushSubscription({
    required String endpoint,
    required String p256dhKey,
    required String authSecret,
  }) async {
    await apiClient.request(
      HttpMethod.post,
      _baseUrl,
      authenticated: true,
      body: {
        'endpoint': endpoint,
        'keys': {'p256dh': p256dhKey, 'auth': authSecret},
      },
    );
  }

  /// Deletes the subscription of a browser: the server no longer sends notifications to [endpoint].
  Future<void> deletePushSubscription(String endpoint) async {
    await apiClient.request(
      HttpMethod.delete,
      _baseUrl,
      authenticated: true,
      body: {'endpoint': endpoint},
    );
  }

  /// Asks the server to send a test notification to [endpoint] right away.
  Future<void> sendTestNotification(String endpoint) async {
    await apiClient.request(
      HttpMethod.post,
      '$_baseUrl/test',
      authenticated: true,
      body: {'endpoint': endpoint},
    );
  }
}
