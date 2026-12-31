import 'package:flutter_test/flutter_test.dart';
import 'package:shareva/core/utils/date_formatter.dart';

void main() {
  group('DateFormatter', () {
    test('formats short dates', () {
      expect(DateFormatter.shortDate(DateTime(2026, 1, 5)), 'Jan 5');
      expect(DateFormatter.shortDate(DateTime(2026, 12, 31)), 'Dec 31');
    });

    test('formats date ranges', () {
      final range = DateFormatter.dateRange(
        DateTime(2026, 1, 2),
        DateTime(2026, 1, 4),
      );
      expect(range, 'Jan 2 – Jan 4');
    });

    test('formats distances in meters and kilometers', () {
      expect(DateFormatter.distanceKm(0.4), '400 m');
      expect(DateFormatter.distanceKm(1.25), '1.3 km');
    });
  });
}
