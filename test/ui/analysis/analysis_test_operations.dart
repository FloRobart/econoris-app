import 'package:econoris_app/domain/models/operations/operation.dart';

/* Each operation built by the tests of the analysis has its own id */
int _lastOperationId = 0;

/// A day of the month [monthOffset] months away from the current one.
/// Without a salary in the middle of a month, a financial month is a calendar month.
DateTime dayOfMonth(int monthOffset, int day) {
  final now = DateTime.now();

  return DateTime(now.year, now.month + monthOffset, day);
}

/// An operation of the tests, levied on the first day of the current month unless [levyDate] is given.
Operation buildOperation({
  required double amount,
  required int categoryId,
  DateTime? levyDate,
  String? label,
}) {
  _lastOperationId++;
  final now = DateTime.now();

  return Operation(
    id: _lastOperationId,
    levyDate: levyDate ?? dayOfMonth(0, 1),
    label: label ?? 'Opération $_lastOperationId',
    amount: amount,
    categoryId: categoryId,
    source: null,
    destination: null,
    costs: 0,
    isValidate: true,
    userId: 42,
    subscriptionId: null,
    createdAt: now,
    updatedAt: now,
    isSelected: true,
  );
}
