import 'package:econoris_app/config/shared_preferences_keys.dart';
import 'package:econoris_app/domain/models/notifications/planned_month_end_notification.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Stores on the device the notification of the end of the month planned last.
class DeviceNotificationRepositoryLocal {
  const DeviceNotificationRepositoryLocal();

  static const String _monthStartKey =
      SharedPreferencesKeys.plannedMonthEndNotificationMonthStart;
  static const String _dateKey =
      SharedPreferencesKeys.plannedMonthEndNotificationDate;

  /// The notification of the end of the month planned last, null if there is none.
  Future<PlannedMonthEndNotification?> getPlannedMonthEnd() async {
    final sharedPreferences = await SharedPreferences.getInstance();

    /* The background refresh runs in another isolate: the values kept in memory may be out of date */
    await sharedPreferences.reload();

    final monthStartDate = sharedPreferences.getString(_monthStartKey);
    final date = sharedPreferences.getString(_dateKey);

    /* Both are always saved together: one without the other is a broken state */
    if (monthStartDate == null || date == null) {
      return null;
    }

    return PlannedMonthEndNotification(
      monthStartDate: DateTime.parse(monthStartDate),
      date: DateTime.parse(date),
    );
  }

  /// Remembers [plannedMonthEnd], or forgets the notification planned before when it is null.
  Future<void> savePlannedMonthEnd(
    PlannedMonthEndNotification? plannedMonthEnd,
  ) async {
    if (plannedMonthEnd == null) {
      await deletePlannedMonthEnd();
      return;
    }

    final sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.setString(
      _monthStartKey,
      plannedMonthEnd.monthStartDate.toIso8601String(),
    );
    await sharedPreferences.setString(
      _dateKey,
      plannedMonthEnd.date.toIso8601String(),
    );
  }

  /// Forgets the notification of the end of the month planned last.
  Future<void> deletePlannedMonthEnd() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.remove(_monthStartKey);
    await sharedPreferences.remove(_dateKey);
  }
}
