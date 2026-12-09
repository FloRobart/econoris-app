import 'package:econoris_app/domain/models/notifications/month_end_summary.dart';
import 'package:econoris_app/domain/models/notifications/notification_messages.dart';
import 'package:flutter_test/flutter_test.dart';

/* The French format of the amounts separates the thousands with a narrow no-break space,
   and the amount from the euro sign with a no-break space, like the API */
const String _thousandsSeparator = ' ';
const String _euroSeparator = ' ';

MonthEndSummary _buildMonthEndSummary({
  required double possibleExpenses,
  bool hasIncome = true,
}) {
  return MonthEndSummary(
    startDate: DateTime(2026, 11, 28),
    nextStartDate: DateTime(2026, 12, 28),
    possibleExpenses: possibleExpenses,
    hasIncome: hasIncome,
  );
}

void main() {
  group('NotificationMessages.reminder', () {
    test('speaks of the weekend on Monday', () {
      final message = NotificationMessages.reminder(DateTime.monday);

      expect(message.title, 'Notez vos dépenses du week-end');
      expect(
        message.body,
        'Courses, sorties, restaurants… Une minute suffit pour garder votre budget à jour.',
      );
    });

    test('speaks of the week on Friday', () {
      final message = NotificationMessages.reminder(DateTime.friday);

      expect(message.title, 'Notez vos dépenses de la semaine');
      expect(
        message.body,
        'Avant le week-end, une minute suffit pour garder votre budget à jour.',
      );
    });

    test('is the same on the other days', () {
      const otherDays = [
        DateTime.tuesday,
        DateTime.wednesday,
        DateTime.thursday,
        DateTime.saturday,
        DateTime.sunday,
      ];

      for (final weekday in otherDays) {
        final message = NotificationMessages.reminder(weekday);

        expect(message.title, 'Pensez à noter vos dépenses');
        expect(
          message.body,
          'Une minute suffit pour garder votre budget à jour.',
        );
      }
    });
  });

  group('NotificationMessages.monthEnd', () {
    test('counts the days left before the next salary', () {
      final message = NotificationMessages.monthEnd(
        daysLeft: 7,
        monthEndSummary: _buildMonthEndSummary(possibleExpenses: 100),
      );

      expect(message.title, 'Fin du mois dans 7 jours');
    });

    test('says "demain" on the last day', () {
      final message = NotificationMessages.monthEnd(
        daysLeft: 1,
        monthEndSummary: _buildMonthEndSummary(possibleExpenses: 100),
      );

      expect(message.title, 'Fin du mois demain');
    });

    test('tells the money available', () {
      final message = NotificationMessages.monthEnd(
        daysLeft: 7,
        monthEndSummary: _buildMonthEndSummary(possibleExpenses: 1234.56),
      );

      expect(
        message.body,
        'Argent disponible : 1${_thousandsSeparator}234,56$_euroSeparator€. '
        'Votre paie arrive bientôt, gardez le cap !',
      );
    });

    test('tells by how much the budget is exceeded', () {
      final message = NotificationMessages.monthEnd(
        daysLeft: 7,
        monthEndSummary: _buildMonthEndSummary(possibleExpenses: -45.2),
      );

      expect(
        message.body,
        'Votre budget est dépassé de 45,20$_euroSeparator€. '
        'Votre paie arrive bientôt : essayez de limiter les dépenses d\'ici là.',
      );
    });

    test('tells that the budget is spent when less than a cent is left', () {
      for (final possibleExpenses in [0.0, 0.004, -0.004]) {
        final message = NotificationMessages.monthEnd(
          daysLeft: 7,
          monthEndSummary: _buildMonthEndSummary(
            possibleExpenses: possibleExpenses,
          ),
        );

        expect(
          message.body,
          'Votre budget est entièrement dépensé. '
          'Votre paie arrive bientôt : essayez de limiter les dépenses d\'ici là.',
        );
      }
    });

    test('tells no amount without any income in the month', () {
      final message = NotificationMessages.monthEnd(
        daysLeft: 7,
        monthEndSummary: _buildMonthEndSummary(
          possibleExpenses: -300,
          hasIncome: false,
        ),
      );

      expect(
        message.body,
        'Votre paie arrive bientôt. Ouvrez l\'application pour faire le point sur votre budget.',
      );
    });
  });
}
