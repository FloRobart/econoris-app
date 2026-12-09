import 'package:econoris_app/config/constantes.dart';
import 'package:econoris_app/domain/models/notifications/notification_settings.dart';
import 'package:econoris_app/ui/core/ui/widgets/card_container.dart';
import 'package:flutter/material.dart';

/// The notification of the end of the financial month: the money left to spend before the next salary.
class MonthEndSettingsCard extends StatelessWidget {
  const MonthEndSettingsCard({
    super.key,
    required this.settings,
    required this.onChanged,
  });

  final NotificationSettings settings;
  final ValueChanged<NotificationSettings> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isEnabled = settings.monthEndEnabled;

    return CardContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            secondary: Icon(
              Icons.event_outlined,
              color: theme.colorScheme.primary,
            ),
            title: const Text('Rappel de fin de mois'),
            subtitle: const Text(
              'L\'argent disponible jusqu\'à votre prochaine paie',
            ),
            value: isEnabled,
            onChanged: (isOn) =>
                onChanged(settings.copyWith(monthEndEnabled: isOn)),
          ),

          const SizedBox(height: 12),

          /* Number of days before the next salary */
          DropdownButtonFormField<int>(
            initialValue: settings.monthEndDaysBefore,
            decoration: const InputDecoration(
              labelText: 'Me prévenir',
              helperText:
                  'Une seule fois par mois, à l\'heure des notifications',
              prefixIcon: Icon(Icons.hourglass_bottom_outlined),
              border: OutlineInputBorder(),
            ),
            items: [
              for (
                var daysBefore = Constantes.minimumMonthEndDaysBefore;
                daysBefore <= Constantes.maximumMonthEndDaysBefore;
                daysBefore++
              )
                DropdownMenuItem(
                  value: daysBefore,
                  child: Text('$daysBefore jours avant la fin du mois'),
                ),
            ],
            onChanged: isEnabled
                ? (daysBefore) => onChanged(
                    settings.copyWith(monthEndDaysBefore: daysBefore!),
                  )
                : null,
          ),
        ],
      ),
    );
  }
}
