import 'package:econoris_app/ui/notifications/view_models/notification_settings_description.dart';
import 'package:flutter/material.dart';

/// The days of the reminders: one round button for each day of the week, from Monday.
class ReminderDaysSelector extends StatelessWidget {
  const ReminderDaysSelector({
    super.key,
    required this.selectedDays,
    required this.isEnabled,
    required this.onChanged,
  });

  /// Days from 1 (Monday) to 7 (Sunday), like [DateTime.weekday].
  final List<int> selectedDays;
  final bool isEnabled;
  final ValueChanged<List<int>> onChanged;

  /// Adds or removes [weekday]. The last day stays: the reminders need at least one day.
  void _toggle(int weekday) {
    if (!selectedDays.contains(weekday)) {
      onChanged([...selectedDays, weekday]..sort());
      return;
    }

    if (selectedDays.length == 1) {
      return;
    }

    onChanged(selectedDays.where((day) => day != weekday).toList());
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (
          var weekday = DateTime.monday;
          weekday <= DateTime.sunday;
          weekday++
        )
          _DayButton(
            dayName: weekdayNames[weekday - 1],
            isSelected: selectedDays.contains(weekday),
            onPressed: isEnabled ? () => _toggle(weekday) : null,
          ),
      ],
    );
  }
}

/// A day of the week, shown by its first letter.
class _DayButton extends StatelessWidget {
  const _DayButton({
    required this.dayName,
    required this.isSelected,
    required this.onPressed,
  });

  static const double _size = 40;

  final String dayName;
  final bool isSelected;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isEnabled = onPressed != null;

    return Tooltip(
      message: dayName,
      child: Semantics(
        label: dayName,
        button: true,
        selected: isSelected,
        enabled: isEnabled,
        child: Opacity(
          opacity: isEnabled ? 1 : 0.4,
          child: Material(
            color: isSelected ? colorScheme.primary : Colors.transparent,
            shape: CircleBorder(
              side: BorderSide(
                color: isSelected ? colorScheme.primary : colorScheme.outline,
              ),
            ),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: onPressed,
              child: SizedBox.square(
                dimension: _size,
                child: Center(
                  child: ExcludeSemantics(
                    child: Text(
                      dayName.substring(0, 1),
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: isSelected
                            ? colorScheme.onPrimary
                            : colorScheme.onSurface,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
