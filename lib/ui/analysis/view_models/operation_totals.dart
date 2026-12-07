import 'package:econoris_app/domain/models/operations/operation.dart';

/// Sum of the amounts of the operations.
double sumOfAmounts(Iterable<Operation> operations) {
  return operations.fold<double>(
    0,
    (total, operation) => total + operation.amount,
  );
}

/// Gathers the operations that share the same key, in the order of the operations.
Map<KeyT, List<Operation>> groupOperationsBy<KeyT>(
  Iterable<Operation> operations,
  KeyT Function(Operation operation) keyOf,
) {
  final operationsByKey = <KeyT, List<Operation>>{};

  for (final operation in operations) {
    operationsByKey.putIfAbsent(keyOf(operation), () => []).add(operation);
  }

  return operationsByKey;
}
