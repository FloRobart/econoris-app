import 'package:econoris_app/config/constantes.dart';
import 'package:econoris_app/domain/models/notifications/notification_settings.dart';
import 'package:econoris_app/ui/core/ui/widgets/card_container.dart';
import 'package:econoris_app/ui/notifications/view_models/notification_settings_description.dart';
import 'package:econoris_app/ui/notifications/widgets/reminder_days_selector.dart';
import 'package:flutter/material.dart';

/// The reminders to note the expenses: their days, and how often they come back.
class ReminderSettingsCard extends StatelessWidget {
  const ReminderSettingsCard({
    super.key,
    required this.settings,
    required this.onChanged,
  });

  final NotificationSettings settings;
  final ValueChanged<NotificationSettings> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isEnabled = settings.remindersEnabled;

    return CardContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            secondary: Icon(
              Icons.edit_note_outlined,
              color: theme.colorScheme.primary,
            ),
            title: const Text('Rappels pour noter vos dépenses'),
            subtitle: const Text('Pour ne pas oublier une dépense'),
            value: isEnabled,
            onChanged: (isOn) =>
                onChanged(settings.copyWith(remindersEnabled: isOn)),
          ),

          const SizedBox(height: 12),

          /* Days of the reminders */
          Text('Jours', style: theme.textTheme.labelLarge),
          const SizedBox(height: 8),
          ReminderDaysSelector(
            selectedDays: settings.reminderDays,
            isEnabled: isEnabled,
            onChanged: (days) =>
                onChanged(settings.copyWith(reminderDays: days)),
          ),

          const SizedBox(height: 20),

          /* How often the reminders come back */
          DropdownButtonFormField<int>(
            initialValue: settings.reminderWeekInterval,
            decoration: const InputDecoration(
              labelText: 'Fréquence',
              prefixIcon: Icon(Icons.repeat),
              border: OutlineInputBorder(),
            ),
            items: [
              for (
                var interval = 1;
                interval <= Constantes.maximumReminderWeekInterval;
                interval++
              )
                DropdownMenuItem(
                  value: interval,
                  child: Text(describeReminderFrequency(interval)),
                ),
            ],
            onChanged: isEnabled
                ? (interval) => onChanged(
                    settings.copyWith(reminderWeekInterval: interval!),
                  )
                : null,
          ),
        ],
      ),
    );
  }
}
