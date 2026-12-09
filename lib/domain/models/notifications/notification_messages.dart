import 'package:econoris_app/domain/models/notifications/month_end_summary.dart';
import 'package:econoris_app/domain/models/notifications/notification_message.dart';
import 'package:intl/intl.dart';

/* The API writes the same texts in the notifications of the browsers (notification_messages.service.ts):
   a change here must be made there too */

/// Texts of the notifications.
class NotificationMessages {
  NotificationMessages._();

  static final NumberFormat _euroFormat = NumberFormat.currency(
    locale: 'fr_FR',
    symbol: '€',
  );

  /*===========*/
  /* REMINDERS */
  /*===========*/
  /// The reminder to note the expenses, on the day [weekday] (see [DateTime.weekday]):
  /// on Monday it speaks of the weekend, on Friday of the week.
  static NotificationMessage reminder(int weekday) {
    if (weekday == DateTime.monday) {
      return const NotificationMessage(
        title: 'Notez vos dépenses du week-end',
        body: 'Courses, sorties, restaurants… Une minute suffit pour garder votre budget à jour.',
      );
    }

    if (weekday == DateTime.friday) {
      return const NotificationMessage(
        title: 'Notez vos dépenses de la semaine',
        body: 'Avant le week-end, une minute suffit pour garder votre budget à jour.',
      );
    }

    return const NotificationMessage(
      title: 'Pensez à noter vos dépenses',
      body: 'Une minute suffit pour garder votre budget à jour.',
    );
  }

  /*===========*/
  /* MONTH END */
  /*===========*/
  /// The notification of the end of the financial month [monthEndSummary], [daysLeft] days before
  /// the next salary: the money still available, or by how much the budget is exceeded.
  static NotificationMessage monthEnd({
    required int daysLeft,
    required MonthEndSummary monthEndSummary,
  }) {
    return NotificationMessage(
      title: _monthEndTitle(daysLeft),
      body: _monthEndBody(monthEndSummary),
    );
  }

  /// "Fin du mois dans 7 jours", or "Fin du mois demain".
  static String _monthEndTitle(int daysLeft) {
    if (daysLeft == 1) {
      return 'Fin du mois demain';
    }

    return 'Fin du mois dans $daysLeft jours';
  }

  static String _monthEndBody(MonthEndSummary monthEndSummary) {
    /* Without any income noted, the money available means nothing */
    if (!monthEndSummary.hasIncome) {
      return 'Votre paie arrive bientôt. Ouvrez l\'application pour faire le point sur votre budget.';
    }

    final possibleExpenses = _roundToCents(monthEndSummary.possibleExpenses);

    if (possibleExpenses > 0) {
      return 'Argent disponible : ${_euroFormat.format(possibleExpenses)}. '
          'Votre paie arrive bientôt, gardez le cap !';
    }

    if (possibleExpenses < 0) {
      return 'Votre budget est dépassé de ${_euroFormat.format(-possibleExpenses)}. '
          'Votre paie arrive bientôt : essayez de limiter les dépenses d\'ici là.';
    }

    return 'Votre budget est entièrement dépensé. '
        'Votre paie arrive bientôt : essayez de limiter les dépenses d\'ici là.';
  }

  /*======*/
  /* TEST */
  /*======*/
  /// The notification that the user sends to check that this device receives the notifications.
  static const NotificationMessage test = NotificationMessage(
    title: 'Les notifications fonctionnent',
    body: 'Vous recevrez ici vos rappels pour noter vos dépenses.',
  );

  /*===========*/
  /* UTILITIES */
  /*===========*/
  /// Rounds like the API: a few hundredths left by the sums are not money.
  static double _roundToCents(double amount) {
    return (amount * 100).round() / 100;
  }
}
