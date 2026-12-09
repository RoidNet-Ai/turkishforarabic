import 'package:flutter_test/flutter_test.dart';
import 'package:turkishforarabic/core/strings.dart';

void main() {
  test('dual after preposition uses oblique form', () {
    final ar = S('ar');
    // hero_lessons: 'أنجزت {done} من {total}' -> درسين (oblique), not درسان
    final s = ar.f('hero_lessons', {'done': 1, 'total': 2});
    expect(s.contains('درسين'), isTrue, reason: s);
    expect(s.contains('درسان'), isFalse, reason: s);
  });
}
