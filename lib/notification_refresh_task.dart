import 'dart:async';
import 'dart:ui' show DartPluginRegistrant;

import 'package:econoris_app/config/app_config.dart';
import 'package:econoris_app/data/services/auth/auth_manager.dart';
import 'package:econoris_app/domain/use_cases/categories/category_usecase.dart';
import 'package:econoris_app/domain/use_cases/notifications/notification_usecase.dart';
import 'package:econoris_app/domain/use_cases/operations/operation_usecase.dart';
import 'package:econoris_app/ui/notifications/view_models/month_end_summary_builder.dart';
import 'package:econoris_app/ui/operations/view_models/loaded_operations.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:workmanager/workmanager.dart';

/* The session is read from the storage of the device within milliseconds */
const Duration _sessionReadingTimeout = Duration(seconds: 10);

/// Entry point of the background refresh of the notifications (see BackgroundRefreshService).
/// Android runs it in an isolate of its own, even when the application is closed.
@pragma('vm:entry-point')
void notificationRefreshCallbackDispatcher() {
  Workmanager().executeTask((_, _) => refreshDeviceNotifications());
}

/// Plans the notifications of this device again, from the settings and the operations of the server.
///
/// Always reports a success: a failed refresh is tried again at the next period, never sooner,
/// and the notifications planned before stay meanwhile.
Future<bool> refreshDeviceNotifications() async {
  /* The plugins of this isolate: the main isolate registers its own at start */
  DartPluginRegistrant.ensureInitialized();

  final container = ProviderContainer();

  try {
    await AppConfig.load();

    /* Without a session, the planned notifications stay: the user only has to log in again */
    if (await _isUserLoggedIn(container)) {
      await _planDeviceNotifications(container);
    }
  } catch (error) {
    debugPrint('Background refresh of the notifications failed: $error');
  } finally {
    container.dispose();
  }

  return true;
}

/// Whether the session saved on this device is still valid.
Future<bool> _isUserLoggedIn(ProviderContainer container) async {
  final readStatus = Completer<AuthStatus>();

  /* The status is unknown until the session is read from the storage of the device */
  final subscription = container.listen<AuthStatus>(authNotifierProvider, (
    _,
    status,
  ) {
    if (status != AuthStatus.unknown && !readStatus.isCompleted) {
      readStatus.complete(status);
    }
  }, fireImmediately: true);

  try {
    final status = await readStatus.future.timeout(_sessionReadingTimeout);
    return status == AuthStatus.authenticated;
  } finally {
    subscription.close();
  }
}

Future<void> _planDeviceNotifications(ProviderContainer container) async {
  final notificationUseCase = container.read(notificationUseCaseProvider);

  /* The same operations as the first page of the home screen: enough for the current financial month */
  final (settings, operations, categoryCatalog) = await (
    notificationUseCase.getNotificationSettings(),
    container
        .read(operationUseCaseProvider)
        .getOperations(
          startDate: LoadedOperations.firstPageStartDate(DateTime.now()),
        ),
    container.read(categoryUseCaseProvider).getCategoryCatalog(),
  ).wait;

  await notificationUseCase.planDeviceNotifications(
    settings,
    buildCurrentMonthEndSummary(operations, categoryCatalog),
  );
}
