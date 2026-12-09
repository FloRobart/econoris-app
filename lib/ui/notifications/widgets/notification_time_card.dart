import 'package:econoris_app/domain/models/notifications/notification_settings.dart';
import 'package:econoris_app/ui/core/ui/widgets/card_container.dart';
import 'package:flutter/material.dart';

/// The time of the notifications: the time of the reminders and of the notification of the end of the month.
class NotificationTimeCard extends StatelessWidget {
  const NotificationTimeCard({
    super.key,
    required this.settings,
    required this.onChanged,
  });

  final NotificationSettings settings;
  final ValueChanged<NotificationSettings> onChanged;

  Future<void> _pickTime(BuildContext context) async {
    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(
        hour: settings.reminderHour,
        minute: settings.reminderMinute,
      ),
      helpText: 'Heure des notifications',
    );

    if (pickedTime == null) {
      return;
    }

    onChanged(
      settings.copyWith(
        reminderHour: pickedTime.hour,
        reminderMinute: pickedTime.minute,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final time = TimeOfDay(
      hour: settings.reminderHour,
      minute: settings.reminderMinute,
    );

    return CardContainer(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: Icon(
          Icons.schedule_outlined,
          color: theme.colorScheme.primary,
        ),
        title: const Text('Heure des notifications'),
        trailing: Text(
          time.format(context),
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.primary,
          ),
        ),
        onTap: () => _pickTime(context),
      ),
    );
  }
}
