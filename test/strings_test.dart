import 'package:turkishforarabic/core/strings.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('every key exists in every locale and none is empty', () {
    final en = S.debugKeys('en');
    for (final l in kLocales) {
      expect(S.debugKeys(l), en, reason: l);
      for (final k in en) {
        expect(S(l).t(k).trim().isNotEmpty, isTrue, reason: '$l $k');
      }
    }
  });
  test('app name matches the store title in every locale', () {
    expect(S('en').t('app_name'), 'Turkish for Arabic Speakers');
    expect(S('ar').t('app_name'), 'تعلم التركية للعرب من الصفر');
  });
}
