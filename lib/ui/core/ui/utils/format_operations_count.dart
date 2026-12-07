/// Formats a number of operations: "1 opération", "3 opérations".
String formatOperationsCount(int operationsCount) {
  /* French puts 0 and 1 in the singular */
  if (operationsCount <= 1) {
    return '$operationsCount opération';
  }

  return '$operationsCount opérations';
}
