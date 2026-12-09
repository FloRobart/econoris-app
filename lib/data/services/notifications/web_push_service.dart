/* The web push notifications only exist in a browser: elsewhere, a version without them */
export 'web_push_service_unsupported.dart'
    if (dart.library.js_interop) 'web_push_service_browser.dart';
