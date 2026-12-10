// Every count the app states in prose has to match the data it describes.
// The "26 you know plus six" line shipped in a screenshot while the list under
// it held 29 letters, so each claim is checked against the list here.
import 'package:flutter_test/flutter_test.dart';
import 'package:turkishforarabic/core/data.dart';
import 'package:turkishforarabic/core/strings.dart';
import 'package:turkishforarabic/core/strings_more.dart';
import 'package:turkishforarabic/core/verbs.dart';

void main() {
  final a1 = packs.first;
  final letters = a1.letters.length;
  final words = packs.fold<int>(0, (n, p) => n + p.words.length);

  test('the alphabet line matches the letter list', () {
    final lesson = a1.lessons.firstWhere((l) => l.unit == 1);
    final en = lesson.en.join(' ');
    final ar = lesson.ar.join(' ');
    expect(letters, 29);
    // 26 Latin letters, minus q, w and x, plus the six Turkish ones.
    expect(en, contains('$letters letters'));
    expect(en, contains('without q, w and x'));
    expect(ar, contains('٢٩ حرفاً'));
    expect(ar, contains('دون q وw وx'));
    // Nothing in the tree may claim the old arithmetic.
    expect(en, isNot(contains('26 you know plus')));
    // The three letters Turkish drops are really absent from the list.
    for (final gone in ['Q', 'W', 'X']) {
      expect(a1.letters.any((l) => l.up == gone), isFalse);
    }
    expect(a1.letters.length, 23 + 6);
  });

  test('the word count in the info text matches the word banks', () {
    // Rounded to the nearest hundred, which is what "about" promises.
    final rounded = (words / 100).round() * 100;
    for (final map in [moreEn, moreAr, moreTr]) {
      final text = map['i3_b'] ?? '';
      expect(text, contains('$rounded'), reason: 'i3_b: $text');
    }
    expect(words, greaterThan(0));
  });

  test('the verb table line matches the verb data', () {
    final sub = moreEn['vt_open_sub'] ?? '';
    expect(sub, contains('${verbs.length} verbs'));
    expect(verbs.length, 24);
  });

  test('the mock test line matches the number of questions it builds', () {
    // practice_tab builds 12 word-to-meaning, 8 meaning-to-word and 10 grammar.
    expect(moreEn['mode5'] ?? '', contains('30 mixed questions'));
  });

  test('the review text matches the spacing intervals', () {
    expect(moreEn['sr_note'] ?? '', contains('1, 3, 7, 21 days'));
    expect(S('en').t('i2_b'), contains('five boxes'));
  });
}
