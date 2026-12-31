import 'package:flutter_test/flutter_test.dart';
import 'package:shareva/core/utils/validators.dart';

void main() {
  group('AppValidators', () {
    test('validates full name', () {
      expect(AppValidators.fullName(''), isNotNull);
      expect(AppValidators.fullName('A'), isNotNull);
      expect(AppValidators.fullName('Aarav Patel'), isNull);
    });

    test('validates email address', () {
      expect(AppValidators.email('invalid'), isNotNull);
      expect(AppValidators.email('user@shareva.local'), isNull);
    });

    test('validates phone number', () {
      expect(AppValidators.phone('12345'), isNotNull);
      expect(AppValidators.phone('+1 555 234 8910'), isNull);
    });

    test('validates password and confirmation', () {
      expect(AppValidators.password('123'), isNotNull);
      expect(AppValidators.password('secret1'), isNull);
      expect(AppValidators.confirmPassword('diff', 'secret1'), isNotNull);
      expect(AppValidators.confirmPassword('secret1', 'secret1'), isNull);
    });

    test('validates tool listing fields', () {
      expect(AppValidators.toolName(''), isNotNull);
      expect(AppValidators.toolName('Hammer Drill'), isNull);
      expect(AppValidators.toolDescription('Too short'), isNotNull);
      expect(
        AppValidators.toolDescription('20V brushless drill with two batteries'),
        isNull,
      );
      expect(AppValidators.requiredLocation(''), isNotNull);
      expect(AppValidators.requiredLocation('Oakridge Commons'), isNull);
    });
  });
}
