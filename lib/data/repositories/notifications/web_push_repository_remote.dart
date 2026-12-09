import 'package:econoris_app/data/services/api/notifications/push_subscription_api_client.dart';
import 'package:econoris_app/domain/models/notifications/browser_push_subscription.dart';

/// Tells the remote API where to send the notifications of the user: the subscriptions of the browsers.
class WebPushRepositoryRemote {
  const WebPushRepositoryRemote({required this.pushSubscriptionApiClient});

  final PushSubscriptionApiClient pushSubscriptionApiClient;

  Future<String> getVapidPublicKey() {
    return pushSubscriptionApiClient.getVapidPublicKey();
  }

  Future<void> createPushSubscription(BrowserPushSubscription subscription) {
    return pushSubscriptionApiClient.createPushSubscription(
      endpoint: subscription.endpoint,
      p256dhKey: subscription.p256dhKey,
      authSecret: subscription.authSecret,
    );
  }

  Future<void> deletePushSubscription(BrowserPushSubscription subscription) {
    return pushSubscriptionApiClient.deletePushSubscription(
      subscription.endpoint,
    );
  }

  Future<void> sendTestNotification(BrowserPushSubscription subscription) {
    return pushSubscriptionApiClient.sendTestNotification(
      subscription.endpoint,
    );
  }
}
