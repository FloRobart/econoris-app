import 'dart:async';

import 'package:econoris_app/data/services/notifications/background_refresh_service.dart';
import 'package:econoris_app/data/services/notifications/device_notification_service.dart';
import 'package:econoris_app/notification_refresh_task.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

import 'app.dart';
import 'config/app_config.dart';

void main() {
  /// Keep binding initialization and runApp in the same zone.
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      /// Set system UI mode to manual to control status bar and navigation bar visibility
      SystemChrome.setEnabledSystemUIMode(
        SystemUiMode.manual,
        overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom],
      );

      /// Capture Flutter framework errors
      FlutterError.onError = (details) {
        FlutterError.presentError(details);
        debugPrint('FlutterError caught: ${details.exceptionAsString()}');
        if (details.stack != null) debugPrint(details.stack.toString());
      };

      // Initialize config from runtime + compile-time sources.
      await AppConfig.load();

      // Prepares the background refresh of the notifications of the device (Android only)
      await _prepareNotificationRefresh();

      // Initialize intl locale data for formatting dates/numbers (French)
      await initializeDateFormatting(AppConfig.localization);
      Intl.defaultLocale = AppConfig.localization;

      runApp(const ProviderScope(child: App()));
    },
    (error, stack) {
      debugPrint('Uncaught zone error: $error');
      debugPrint(stack.toString());
    },
  );
}

/// Tells Android which function refreshes the notifications in the background.
/// A failure only stops the refresh: the application starts anyway.
Future<void> _prepareNotificationRefresh() async {
  if (!DeviceNotificationService.isSupported) {
    return;
  }

  try {
    await const BackgroundRefreshService().initialize(
      notificationRefreshCallbackDispatcher,
    );
  } catch (error) {
    debugPrint(
      'Preparing the background refresh of the notifications failed: $error',
    );
  }
}
