import 'dart:convert';
import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:econoris_app/data/services/notifications/browser_notification_permission.dart';
import 'package:econoris_app/domain/models/notifications/browser_push_subscription.dart';
import 'package:flutter/foundation.dart';
import 'package:web/web.dart' as web;

/// Web push notifications of the browser: its permission, and its subscription to its push service.
///
/// The service worker web/push/econoris_push_sw.js shows the notifications sent by the server,
/// even when the application is closed.
class WebPushService {
  const WebPushService();

  /* The service worker of the notifications has a scope of its own: it never takes the place of
     another service worker of the application. Both are relative to the base address of the page. */
  static const String _serviceWorkerUrl = 'push/econoris_push_sw.js';
  static const String _serviceWorkerScope = 'push/';

  /* A service worker starts within milliseconds: past this delay, it failed */
  static const Duration _serviceWorkerStartTimeout = Duration(seconds: 10);
  static const Duration _serviceWorkerCheckInterval = Duration(
    milliseconds: 100,
  );

  /// Whether this browser can receive notifications. Not on an address without HTTPS, nor in Safari
  /// on iPhone outside an application added to the home screen.
  bool get isSupported {
    return web.window.has('Notification') &&
        web.window.has('PushManager') &&
        web.window.navigator.has('serviceWorker');
  }

  BrowserNotificationPermission get permission {
    return _toPermission(web.Notification.permission);
  }

  /// Asks the user to allow the notifications. Browsers only ask right after a tap of the user:
  /// call it before anything else is awaited.
  Future<BrowserNotificationPermission> requestPermission() async {
    final permission = await web.Notification.requestPermission().toDart;
    return _toPermission(permission.toDart);
  }

  /// The subscription of this browser, null when it is not subscribed.
  Future<BrowserPushSubscription?> getSubscription() async {
    final registration = await _findRegistration();
    if (registration == null) {
      return null;
    }

    final subscription = await registration.pushManager
        .getSubscription()
        .toDart;
    if (subscription == null) {
      return null;
    }

    return _toBrowserPushSubscription(subscription);
  }

  /// Subscribes this browser to its push service, for the server whose public key is [vapidPublicKey].
  Future<BrowserPushSubscription> subscribe(String vapidPublicKey) async {
    final registration = await _registerServiceWorker();
    final applicationServerKey = _decodeBase64Url(vapidPublicKey);

    /* A subscription made for another server cannot receive the notifications of this one */
    final existingSubscription = await registration.pushManager
        .getSubscription()
        .toDart;
    if (existingSubscription != null) {
      if (_isMadeFor(existingSubscription, applicationServerKey)) {
        return _toBrowserPushSubscription(existingSubscription);
      }

      await existingSubscription.unsubscribe().toDart;
    }

    final subscription = await registration.pushManager
        .subscribe(
          web.PushSubscriptionOptionsInit(
            userVisibleOnly: true,
            applicationServerKey: applicationServerKey.toJS,
          ),
        )
        .toDart;

    return _toBrowserPushSubscription(subscription);
  }

  /// Unsubscribes this browser: its push service refuses the next notifications.
  Future<void> unsubscribe() async {
    final registration = await _findRegistration();
    final subscription = await registration?.pushManager
        .getSubscription()
        .toDart;

    await subscription?.unsubscribe().toDart;
  }

  /*================*/
  /* SERVICE WORKER */
  /*================*/
  /// Registers the service worker of the notifications, kept as it is when already registered.
  Future<web.ServiceWorkerRegistration> _registerServiceWorker() async {
    final registration = await web.window.navigator.serviceWorker
        .register(
          _serviceWorkerUrl.toJS,
          web.RegistrationOptions(scope: _serviceWorkerScope),
        )
        .toDart;

    await _waitUntilActive(registration);
    return registration;
  }

  /// Waits for the service worker to run: the browsers only subscribe a running service worker.
  Future<void> _waitUntilActive(
    web.ServiceWorkerRegistration registration,
  ) async {
    final deadline = DateTime.now().add(_serviceWorkerStartTimeout);

    while (registration.active == null) {
      if (DateTime.now().isAfter(deadline)) {
        throw StateError(
          'The service worker of the notifications did not start',
        );
      }

      await Future<void>.delayed(_serviceWorkerCheckInterval);
    }
  }

  /// The registration of the service worker of the notifications, null when it is not registered.
  Future<web.ServiceWorkerRegistration?> _findRegistration() async {
    final registration = await web.window.navigator.serviceWorker
        .getRegistration(_serviceWorkerScope)
        .toDart;

    /* Without the service worker of the notifications, the browser gives the one of a wider scope */
    if (registration == null ||
        !registration.scope.endsWith(_serviceWorkerScope)) {
      return null;
    }

    return registration;
  }

  /*===========*/
  /* UTILITIES */
  /*===========*/
  BrowserNotificationPermission _toPermission(String permission) {
    return switch (permission) {
      'granted' => BrowserNotificationPermission.granted,
      'denied' => BrowserNotificationPermission.denied,
      _ => BrowserNotificationPermission.notAsked,
    };
  }

  BrowserPushSubscription _toBrowserPushSubscription(
    web.PushSubscription subscription,
  ) {
    return BrowserPushSubscription(
      endpoint: subscription.endpoint,
      p256dhKey: _encodeBase64Url(subscription.getKey('p256dh')),
      authSecret: _encodeBase64Url(subscription.getKey('auth')),
    );
  }

  /// Whether [subscription] was made for the server whose public key is [applicationServerKey].
  bool _isMadeFor(
    web.PushSubscription subscription,
    Uint8List applicationServerKey,
  ) {
    final subscriptionKey = subscription.options.applicationServerKey;
    if (subscriptionKey == null) {
      return false;
    }

    return listEquals(
      subscriptionKey.toDart.asUint8List(),
      applicationServerKey,
    );
  }

  /// base64url without padding, as the browsers write the keys of their subscriptions.
  String _encodeBase64Url(JSArrayBuffer? key) {
    if (key == null) {
      throw StateError('The push subscription has no key');
    }

    return base64Url.encode(key.toDart.asUint8List()).replaceAll('=', '');
  }

  Uint8List _decodeBase64Url(String value) {
    return base64Url.decode(base64Url.normalize(value));
  }
}
