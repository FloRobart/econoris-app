import 'package:econoris_app/domain/models/notifications/notification_settings.dart';
import 'package:econoris_app/ui/notifications/view_models/notification_settings_viewmodel.dart';
import 'package:econoris_app/ui/notifications/widgets/month_end_settings_card.dart';
import 'package:econoris_app/ui/notifications/widgets/notification_time_card.dart';
import 'package:econoris_app/ui/notifications/widgets/reminder_settings_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Form of the notification settings: their time, the reminders to note the expenses, and the
/// notification of the end of the financial month.
class NotificationSettingsForm extends ConsumerStatefulWidget {
  const NotificationSettingsForm({super.key, required this.savedSettings});

  final NotificationSettings savedSettings;

  @override
  ConsumerState<NotificationSettingsForm> createState() =>
      _NotificationSettingsFormState();
}

class _NotificationSettingsFormState
    extends ConsumerState<NotificationSettingsForm> {
  late NotificationSettings _settings = widget.savedSettings;
  bool _isSaving = false;

  bool get _hasChanges => _settings != widget.savedSettings;

  void _change(NotificationSettings changedSettings) {
    setState(() {
      _settings = changedSettings;
    });
  }

  Future<void> _save() async {
    final scaffoldMessenger = ScaffoldMessenger.of(context);

    setState(() {
      _isSaving = true;
    });

    try {
      await ref
          .read(notificationSettingsViewModelProvider.notifier)
          .save(_settings);
      scaffoldMessenger.showSnackBar(
        const SnackBar(content: Text('Réglages enregistrés')),
      );
    } catch (error) {
      debugPrint(
        'NotificationSettingsForm: saving the settings failed: $error',
      );
      scaffoldMessenger.showSnackBar(
        const SnackBar(
          content: Text('Impossible d\'enregistrer les réglages. Réessayez.'),
        ),
      );
    }

    /* Once saved, the screen shows a new form, with the settings as saved */
    if (mounted) {
      setState(() {
        _isSaving = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        NotificationTimeCard(settings: _settings, onChanged: _change),

        const SizedBox(height: 12),

        ReminderSettingsCard(settings: _settings, onChanged: _change),

        const SizedBox(height: 12),

        MonthEndSettingsCard(settings: _settings, onChanged: _change),

        const SizedBox(height: 24),

        ElevatedButton(
          onPressed: _isSaving || !_hasChanges ? null : _save,
          style: ElevatedButton.styleFrom(
            minimumSize: const Size.fromHeight(50),
          ),
          child: _isSaving
              ? const SizedBox.square(
                  dimension: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('Enregistrer'),
        ),
      ],
    );
  }
}
