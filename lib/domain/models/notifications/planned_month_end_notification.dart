import 'package:freezed_annotation/freezed_annotation.dart';

part 'planned_month_end_notification.freezed.dart';

/// The notification of the end of the month that this device planned last.
/// It is remembered so that each financial month has one notification of its end only.
@freezed
abstract class PlannedMonthEndNotification with _$PlannedMonthEndNotification {
  const factory PlannedMonthEndNotification({
    /// First day of the financial month whose end the notification announces.
    required DateTime monthStartDate,

    /// Day and time the notification is shown.
    required DateTime date,
  }) = _PlannedMonthEndNotification;
}
