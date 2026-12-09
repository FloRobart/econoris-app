/// Days of the calendar, in the time of the device.
///
/// When the clocks change, a day lasts 23 or 25 hours: the days are counted on the calendar,
/// never with durations, so that a time of the day stays the same from one day to the next.
library;

/// The day of [date], at midnight.
DateTime dayOf(DateTime date) {
  return DateTime(date.year, date.month, date.day);
}

/// [days] days after [date], at the same time of the day.
DateTime addDays(DateTime date, int days) {
  return DateTime(
    date.year,
    date.month,
    date.day + days,
    date.hour,
    date.minute,
    date.second,
    date.millisecond,
  );
}

/// Number of days from the day of [from] to the day of [to], whatever the changes of the clocks.
int daysBetween(DateTime from, DateTime to) {
  final fromDay = DateTime.utc(from.year, from.month, from.day);
  final toDay = DateTime.utc(to.year, to.month, to.day);

  return toDay.difference(fromDay).inDays;
}
