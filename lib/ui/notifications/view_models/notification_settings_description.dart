import 'package:econoris_app/domain/models/notifications/notification_settings.dart';

/// Names of the days of the week, from Monday: the day [DateTime.weekday] is at the index weekday - 1.
const List<String> weekdayNames = [
  'Lundi',
  'Mardi',
  'Mercredi',
  'Jeudi',
  'Vendredi',
  'Samedi',
  'Dimanche',
];

/// How often the reminders come back: "Toutes les semaines", "Une semaine sur deux"...
String describeReminderFrequency(int reminderWeekInterval) {
  return switch (reminderWeekInterval) {
    1 => 'Toutes les semaines',
    2 => 'Une semaine sur deux',
    3 => 'Une semaine sur trois',
    _ => 'Une semaine sur quatre',
  };
}

/// Short description of the reminders, for the profile screen: "Lundi et vendredi à 13:00".
String describeReminders(NotificationSettings settings) {
  if (!settings.remindersEnabled) {
    return 'Rappels désactivés';
  }

  final description =
      '${_describeDays(settings.reminderDays)} à '
      '${_twoDigits(settings.reminderHour)}:${_twoDigits(settings.reminderMinute)}';

  if (settings.reminderWeekInterval == 1) {
    return description;
  }

  final frequency = describeReminderFrequency(settings.reminderWeekInterval)
      .toLowerCase();

  return '$description, $frequency';
}

/// "Lundi et vendredi", "Lundi, mercredi et vendredi", or "Tous les jours".
String _describeDays(List<int> weekdays) {
  if (weekdays.length == DateTime.daysPerWeek) {
    return 'Tous les jours';
  }

  final dayNames = [
    for (final weekday in weekdays) weekdayNames[weekday - 1].toLowerCase(),
  ];

  final description = dayNames.length == 1
      ? dayNames.single
      : '${dayNames.sublist(0, dayNames.length - 1).join(', ')} et ${dayNames.last}';

  return '${description[0].toUpperCase()}${description.substring(1)}';
}

String _twoDigits(int number) {
  return number.toString().padLeft(2, '0');
}
