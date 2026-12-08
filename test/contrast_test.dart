import 'dart:math';
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:turkishforarabic/features/widgets.dart';

double _lum(Color c) {
  double f(double v) =>
      v <= 0.03928 ? v / 12.92 : pow((v + 0.055) / 1.055, 2.4).toDouble();
  return 0.2126 * f(c.r) + 0.7152 * f(c.g) + 0.0722 * f(c.b);
}

double ratio(Color a, Color b) {
  final x = _lum(a), y = _lum(b);
  return (max(x, y) + 0.05) / (min(x, y) + 0.05);
}

void main() {
  // Page and card backgrounds used by the two themes (material 3 dark surfaces
  // are near #141218 to #211F26; the light page is #FBF3F6 and cards white).
  const lightBgs = [Color(0xFFFBF3F6), Color(0xFFFFFFFF)];
  const darkBgs = [Color(0xFF141218), Color(0xFF211F26), Color(0xFF2B2930)];

  test('feedback colours reach 4.5:1 in light theme', () {
    for (final bg in lightBgs) {
      expect(ratio(Pal.okLight, bg), greaterThanOrEqualTo(4.5));
      expect(ratio(Pal.badLight, bg), greaterThanOrEqualTo(4.5));
    }
  });

  test('feedback colours reach 4.5:1 in dark theme', () {
    for (final bg in darkBgs) {
      expect(ratio(Pal.okDark, bg), greaterThanOrEqualTo(4.5));
      expect(ratio(Pal.badDark, bg), greaterThanOrEqualTo(4.5));
    }
  });

  test('white text on the green and orange chips reaches 4.5:1', () {
    expect(
      ratio(const Color(0xFFFFFFFF), const Color(0xFF1B7340)),
      greaterThanOrEqualTo(4.5),
    );
  });

  test('white text on the Best value chip reaches 4.5:1', () {
    expect(
      ratio(const Color(0xFFFFFFFF), const Color(0xFFB45309)),
      greaterThanOrEqualTo(4.5),
    );
  });
}
