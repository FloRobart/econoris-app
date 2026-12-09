import 'package:workmanager/workmanager.dart';

/// Refreshes the notifications of this device in the background, while the application stays closed:
/// the notification of the end of the next financial month, and the money left to spend in the current one.
/// Android only, like the notifications of the device.
class BackgroundRefreshService {
  const BackgroundRefreshService();

  static const String _uniqueName = 'econoris-notifications-refresh';
  static const String _taskName = 'refreshNotifications';

  /* Often enough for the money left to spend, rarely enough for the battery */
  static const Duration _frequency = Duration(hours: 12);

  /// Prepares the refresh, at each start of the application: [callbackDispatcher] runs it.
  Future<void> initialize(Function callbackDispatcher) {
    return Workmanager().initialize(callbackDispatcher);
  }

  /// Runs the refresh every [_frequency] when a network is available. Kept as it is when already running.
  Future<void> start() {
    return Workmanager().registerPeriodicTask(
      _uniqueName,
      _taskName,
      frequency: _frequency,
      constraints: Constraints(networkType: NetworkType.connected),
      existingWorkPolicy: ExistingPeriodicWorkPolicy.keep,
    );
  }

  /// Stops the refresh.
  Future<void> stop() {
    return Workmanager().cancelByUniqueName(_uniqueName);
  }
}
