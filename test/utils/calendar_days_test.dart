import 'package:econoris_app/utils/calendar_days.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('dayOf', () {
    test('keeps the day, at midnight', () {
      expect(dayOf(DateTime(2026, 12, 9, 13, 45)), DateTime(2026, 12, 9));
    });
  });

  group('addDays', () {
    test('keeps the time of the day, across months and years', () {
      expect(
        addDays(DateTime(2026, 12, 28, 13, 30), 7),
        DateTime(2027, 1, 4, 13, 30),
      );
    });

    test('keeps the time of the day when the clocks change', () {
      /* The clocks of most of Europe go back an hour on October 25th 2026 */
      expect(
        addDays(DateTime(2026, 10, 24, 13), 1),
        DateTime(2026, 10, 25, 13),
      );
    });

    test('goes back with a negative number of days', () {
      expect(addDays(DateTime(2026, 3, 1, 8), -1), DateTime(2026, 2, 28, 8));
    });
  });

  group('daysBetween', () {
    test('counts the days, whatever the times of the day', () {
      expect(
        daysBetween(DateTime(2026, 12, 9, 23, 59), DateTime(2026, 12, 10)),
        1,
      );
    });

    test('is negative when the second day comes first', () {
      expect(daysBetween(DateTime(2026, 12, 9), DateTime(2026, 12, 2)), -7);
    });

    test('counts the days of a change of the clocks as whole days', () {
      expect(daysBetween(DateTime(2026, 10, 24), DateTime(2026, 10, 26)), 2);
    });
  });
}
