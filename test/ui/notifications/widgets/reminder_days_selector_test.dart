import 'package:econoris_app/ui/notifications/widgets/reminder_days_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Shows the selector, and returns the days it sends to its parent.
Future<List<List<int>>> pumpSelector(
  WidgetTester tester, {
  required List<int> selectedDays,
  bool isEnabled = true,
}) async {
  final sentDays = <List<int>>[];

  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: ReminderDaysSelector(
          selectedDays: selectedDays,
          isEnabled: isEnabled,
          onChanged: sentDays.add,
        ),
      ),
    ),
  );

  return sentDays;
}

void main() {
  testWidgets('adds a day, in the order of the week', (tester) async {
    final sentDays = await pumpSelector(
      tester,
      selectedDays: const [DateTime.monday, DateTime.friday],
    );

    await tester.tap(find.byTooltip('Mercredi'));

    expect(sentDays, [
      [DateTime.monday, DateTime.wednesday, DateTime.friday],
    ]);
  });

  testWidgets('removes a day', (tester) async {
    final sentDays = await pumpSelector(
      tester,
      selectedDays: const [DateTime.monday, DateTime.friday],
    );

    await tester.tap(find.byTooltip('Lundi'));

    expect(sentDays, [
      [DateTime.friday],
    ]);
  });

  testWidgets('keeps the last day: the reminders need one', (tester) async {
    final sentDays = await pumpSelector(
      tester,
      selectedDays: const [DateTime.friday],
    );

    await tester.tap(find.byTooltip('Vendredi'));

    expect(sentDays, isEmpty);
  });

  testWidgets('changes nothing while the reminders are disabled', (
    tester,
  ) async {
    final sentDays = await pumpSelector(
      tester,
      selectedDays: const [DateTime.monday, DateTime.friday],
      isEnabled: false,
    );

    await tester.tap(find.byTooltip('Mercredi'));

    expect(sentDays, isEmpty);
  });
}
