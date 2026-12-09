import 'package:econoris_app/data/repositories/notifications/web_push_repository.dart';
import 'package:econoris_app/data/repositories/notifications/web_push_repository_remote.dart';
import 'package:econoris_app/data/services/notifications/browser_notification_permission.dart';
import 'package:econoris_app/data/services/notifications/web_push_service.dart';
import 'package:econoris_app/domain/models/notifications/notification_availability.dart';

/// Repository of the notifications of this browser: its subscription, known by the browser and the API.
class WebPushRepositoryImpl implements WebPushRepository {
  const WebPushRepositoryImpl({
    required this.remote,
    required this.webPushService,
  });

  final WebPushRepositoryRemote remote;
  final WebPushService webPushService;

  @override
  bool get isSupported => webPushService.isSupported;

  @override
  Future<NotificationAvailability> getAvailability() async {
    if (!isSupported) {
      return NotificationAvailability.unsupported;
    }

    final permission = webPushService.permission;
    if (permission == BrowserNotificationPermission.denied) {
      return NotificationAvailability.blocked;
    }

    if (permission == BrowserNotificationPermission.notAsked) {
      return NotificationAvailability.disabled;
    }

    final subscription = await webPushService.getSubscription();
    if (subscription == null) {
      return NotificationAvailability.disabled;
    }

    return NotificationAvailability.enabled;
  }

  @override
  Future<NotificationAvailability> enable() async {
    /* First, before anything else is awaited: browsers only ask right after a tap of the user */
    final permission = await webPushService.requestPermission();

    if (permission == BrowserNotificationPermission.denied) {
      return NotificationAvailability.blocked;
    }

    if (permission == BrowserNotificationPermission.notAsked) {
      return NotificationAvailability.disabled;
    }

    final vapidPublicKey = await remote.getVapidPublicKey();
    final subscription = await webPushService.subscribe(vapidPublicKey);
    await remote.createPushSubscription(subscription);

    return NotificationAvailability.enabled;
  }

  @override
  Future<void> disable() async {
    final subscription = await webPushService.getSubscription();
    if (subscription == null) {
      return;
    }

    /* The server first: it needs the subscription to find it */
    await remote.deletePushSubscription(subscription);
    await webPushService.unsubscribe();
  }

  @override
  Future<void> unsubscribeWithoutServer() {
    return webPushService.unsubscribe();
  }

  @override
  Future<void> refreshSubscription() async {
    if (!isSupported ||
        webPushService.permission != BrowserNotificationPermission.granted) {
      return;
    }

    final subscription = await webPushService.getSubscription();
    if (subscription == null) {
      return;
    }

    await remote.createPushSubscription(subscription);
  }

  @override
  Future<void> sendTestNotification() async {
    final subscription = await webPushService.getSubscription();
    if (subscription == null) {
      throw StateError('This browser is not subscribed to the notifications');
    }

    await remote.sendTestNotification(subscription);
  }
}
