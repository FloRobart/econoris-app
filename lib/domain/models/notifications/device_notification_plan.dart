import 'package:econoris_app/domain/models/notifications/device_notification.dart';
import 'package:econoris_app/domain/models/notifications/planned_month_end_notification.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'device_notification_plan.freezed.dart';

/// The notifications that this device must show, replacing those it planned before.
@freezed
abstract class DeviceNotificationPlan with _$DeviceNotificationPlan {
  const factory DeviceNotificationPlan({
    required List<DeviceNotification> notifications,

    /// The notification of the end of the month to remember, null to forget it.
    required PlannedMonthEndNotification? plannedMonthEnd,
  }) = _DeviceNotificationPlan;
}
