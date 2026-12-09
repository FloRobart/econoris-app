import 'package:econoris_app/data/repositories/notifications/web_push_repository_impl.dart';
import 'package:econoris_app/data/repositories/notifications/web_push_repository_remote.dart';
import 'package:econoris_app/data/services/api/notifications/push_subscription_api_client.dart';
import 'package:econoris_app/data/services/notifications/web_push_service.dart';
import 'package:econoris_app/domain/models/notifications/notification_availability.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides the [WebPushRepository].
final webPushRepositoryProvider = Provider<WebPushRepository>((ref) {
  final remote = WebPushRepositoryRemote(
    pushSubscriptionApiClient: ref.read(pushSubscriptionApiClientProvider),
  );

  return WebPushRepositoryImpl(
    remote: remote,
    webPushService: const WebPushService(),
  );
});

/// Repository interface for the notifications that the server sends to this browser.
abstract class WebPushRepository {
  /// Whether this browser can receive notifications.
  bool get isSupported;

  /// Whether this browser receives the notifications of the user.
  Future<NotificationAvailability> getAvailability();

  /// Asks the user to allow the notifications, then subscribes this browser to them.
  /// Browsers only ask right after a tap of the user: call it before anything else is awaited.
  Future<NotificationAvailability> enable();

  /// Unsubscribes this browser: the server no longer sends it notifications.
  Future<void> disable();

  /// Unsubscribes this browser without the server, which a logged out user can no longer call:
  /// the push service refuses the next notifications, and the server then forgets this browser.
  Future<void> unsubscribeWithoutServer();

  /// Sends the subscription of this browser to the server again, when it has one: the browser may have
  /// changed it, or the server lost it.
  Future<void> refreshSubscription();

  /// Asks the server to send a notification to this browser right away.
  Future<void> sendTestNotification();
}
