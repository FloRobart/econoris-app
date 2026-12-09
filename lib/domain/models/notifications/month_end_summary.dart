import 'package:freezed_annotation/freezed_annotation.dart';

part 'month_end_summary.freezed.dart';

/// The current financial month, as the notification of its end needs it.
@freezed
abstract class MonthEndSummary with _$MonthEndSummary {
  const factory MonthEndSummary({
    /// First day of the financial month: the day of the salary that starts it.
    required DateTime startDate,

    /// First day of the next financial month: the day of the next salary.
    required DateTime nextStartDate,

    /// The money left to spend: the incomes of the month minus its expenses.
    required double possibleExpenses,

    /// Whether the user noted an income in this month: without it, the money left to spend means nothing.
    required bool hasIncome,
  }) = _MonthEndSummary;
}
