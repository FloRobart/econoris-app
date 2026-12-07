import 'package:econoris_app/ui/core/ui/utils/format_percent.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('formatShare', () {
    test('rounds a share to the nearest percent', () {
      expect(formatShare(0.456), '46 %');
      expect(formatShare(1), '100 %');
    });

    test('tells a tiny share apart from nothing', () {
      expect(formatShare(0.003), '< 1 %');
      expect(formatShare(0), '0 %');
    });
  });

  group('formatChange', () {
    test('signs an increase, and keeps the sign of a decrease', () {
      expect(formatChange(0.124), '+12 %');
      expect(formatChange(-0.08), '-8 %');
      expect(formatChange(0.001), '0 %');
    });
  });
}
