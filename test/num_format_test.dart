import 'package:flutter_test/flutter_test.dart';
import 'package:turkishforarabic/core/calc.dart';
import 'package:turkishforarabic/core/num_format.dart';

void main() {
  test('numbers are grouped and separated for the UI language', () {
    // Turkish: dot groups, comma separates.
    expect(fmtNum(1234.5, 2, 'tr'), '1.234,50');
    expect(fmtNum(9.9, 2, 'tr'), '9,90');
    // English and Arabic group the same way, and Arabic keeps Latin digits.
    expect(fmtNum(1234.5, 2, 'en'), '1,234.50');
    expect(fmtNum(1234.5, 2, 'ar'), '1,234.50');
    expect(RegExp(r'[0-9]').hasMatch(fmtNum(1234.5, 2, 'ar')), true);
    expect(RegExp(r'[\u0660-\u0669]').hasMatch(fmtNum(1234.5, 2, 'ar')), false);
  });

  test('a store price keeps the store currency code and follows the language',
      () {
    expect(fmtPrice('TRY', 1.523, 'tr'), 'TRY 1,52');
    expect(fmtPrice('USD', 1.523, 'ar'), 'USD 1.52');
    expect(fmtPrice('USD', 1.523, 'en'), 'USD 1.52');
  });

  test('a number that goes into a text field stays machine-shaped', () {
    expect(plainNum(1234.5), '1234.5');
    expect(plainNum(2.0), '2');
    expect(plainNum(0.25), '0.25');
    // and reads back through the parser unchanged
    for (final v in [1234.5, 2.0, 0.25]) {
      expect(num_(plainNum(v)), v);
    }
  });
}
