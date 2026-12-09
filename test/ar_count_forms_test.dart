import 'package:flutter_test/flutter_test.dart';
import 'package:turkishforarabic/core/strings.dart';

void main() {
  final ar = S('ar');

  test('lesson counts use the Arabic lesson forms on both sides', () {
    final one = ar.f('hero_lessons', {'done': 1, 'total': 1});
    expect(one.contains('درس واحد'), isTrue, reason: one);
    final two = ar.f('hero_lessons', {'done': 2, 'total': 2});
    expect(two.contains('درسين'), isTrue, reason: two);
    expect(two.contains('درسان'), isFalse, reason: two);
    final few = ar.f('hero_lessons', {'done': 4, 'total': 12});
    expect(few.contains('4 دروس'), isTrue, reason: few);
    expect(few.contains('12 درسًا'), isTrue, reason: few);
    final topics = ar.f('pw_free4', {'n': 3});
    expect(topics.contains('3 مواضيع'), isTrue, reason: topics);
    final rounds = ar.f('pw_free5', {'n': 2});
    expect(rounds.contains('جولتان'), isTrue, reason: rounds);
  });
}
