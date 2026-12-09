import 'dart:async';

import 'package:econoris_app/data/services/auth/auth_manager.dart';
import 'package:econoris_app/domain/use_cases/notifications/notification_usecase.dart';
import 'package:econoris_app/ui/core/ui/categories/view_models/category_viewmodel.dart';
import 'package:econoris_app/ui/notifications/view_models/month_end_summary_builder.dart';
import 'package:econoris_app/ui/notifications/view_models/notification_settings_viewmodel.dart';
import 'package:econoris_app/ui/operations/view_models/operation_viewmodel.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Keeps the notifications of this device in line with the settings and the operations of the user.
/// Watched by the root of the application, so that it runs as long as the application.
final notificationSyncProvider = Provider<void>((ref) {
  final useCase = ref.read(notificationUseCaseProvider);

  /* After a logout, the notifications of the user must not reach the next user of this device */
  ref.listen(authNotifierProvider, (previousStatus, status) {
    final isLoggedOut =
        previousStatus == AuthStatus.authenticated &&
        status == AuthStatus.unauthenticated;

    if (isLoggedOut) {
      _runInBackground(
        useCase.stopNotificationsOfDevice(),
        'stopping the notifications of the device',
      );
    }
  });

  if (ref.watch(authNotifierProvider) != AuthStatus.authenticated) {
    return;
  }

  /* Once per login: the browser may have changed its subscription, or the server lost it */
  if (useCase.isReceivingServerNotifications) {
    _runInBackground(
      useCase.refreshServerSubscription(),
      'sending the subscription of the browser again',
    );
    return;
  }

  if (!useCase.isDevicePlanningNotifications) {
    return;
  }

  /* Planned again at each change: the notification of the end of the month gives the money left to spend */
  final settings = ref.watch(notificationSettingsViewModelProvider).value;
  final operations = ref.watch(
    operationViewModelProvider.select(
      (asyncOperations) => asyncOperations.value?.operations,
    ),
  );
  final categoryCatalog = ref.watch(categoryViewModelProvider).value;

  if (settings == null || operations == null || categoryCatalog == null) {
    return;
  }

  _runInBackground(
    useCase.planDeviceNotifications(
      settings,
      buildCurrentMonthEndSummary(operations, categoryCatalog),
    ),
    'planning the notifications of the device',
  );
});

/// Lets [task] run without waiting for it: a failure is only logged, the notifications stay as they were.
void _runInBackground(Future<void> task, String taskDescription) {
  unawaited(
    task.catchError((Object error) {
      debugPrint('NotificationSync: $taskDescription failed: $error');
    }),
  );
}
