import 'package:flutter_test/flutter_test.dart';
import 'package:roidnet_qa_guards/string_table.dart';
import 'package:turkishforarabic/core/strings.dart';

void main() {
  // The guard itself lives in roidnet_qa_guards so no app can drift from it:
  // a locale short of a key is a red test with the count, not a review note.
  test('every locale carries every key and none is empty', () {
    final missing = missingKeysByLocale(S.debugTables, reference: 'en');
    expect(missing, isEmpty, reason: describeGaps(missing));
    final blank = blankValuesByLocale(S.debugTables);
    expect(blank, isEmpty, reason: describeGaps(blank));
  });

  test('the table holds the expected number of keys in every locale', () {
    // A count, printed in the failure message, so "the table is complete"
    // can be checked against a number instead of a claim.
    for (final l in kLocales) {
      expect(S.debugKeys(l).length, S.debugKeys('en').length, reason: l);
    }
    expect(S.debugKeys('en').length, greaterThan(280));
  });

  test('app name matches the store title in every locale', () {
    expect(S('en').t('app_name'), 'Turkish for Arabic Speakers');
    expect(S('ar').t('app_name'), 'تعلم التركية للعرب من الصفر');
  });
}
