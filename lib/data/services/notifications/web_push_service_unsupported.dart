import 'package:econoris_app/data/services/notifications/browser_notification_permission.dart';
import 'package:econoris_app/domain/models/notifications/browser_push_subscription.dart';

/// Web push notifications of the browser: none outside a browser.
/// Same members as the version of the browsers (web_push_service_browser.dart).
class WebPushService {
  const WebPushService();

  bool get isSupported => false;

  BrowserNotificationPermission get permission => throw _unsupported();

  Future<BrowserNotificationPermission> requestPermission() async {
    throw _unsupported();
  }

  Future<BrowserPushSubscription?> getSubscription() async {
    throw _unsupported();
  }

  Future<BrowserPushSubscription> subscribe(String vapidPublicKey) async {
    throw _unsupported();
  }

  Future<void> unsubscribe() async {
    throw _unsupported();
  }

  UnsupportedError _unsupported() {
    return UnsupportedError('Web push notifications only exist in a browser');
  }
}
