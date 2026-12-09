import 'package:freezed_annotation/freezed_annotation.dart';

part 'browser_push_subscription.freezed.dart';

/// The subscription of this browser to its push service: the server sends the notifications
/// to [endpoint], encrypted with the keys of the browser.
@freezed
abstract class BrowserPushSubscription with _$BrowserPushSubscription {
  const factory BrowserPushSubscription({
    required String endpoint,

    /// Public key of the browser, in base64url.
    required String p256dhKey,

    /// Secret shared with the browser, in base64url.
    required String authSecret,
  }) = _BrowserPushSubscription;
}
