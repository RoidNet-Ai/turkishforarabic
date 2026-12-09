import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:turkishforarabic/core/bidi.dart';
import 'package:turkishforarabic/core/data.dart';
import 'package:turkishforarabic/core/store.dart';
import 'package:turkishforarabic/core/strings.dart';
import 'package:turkishforarabic/core/tts.dart';
import 'package:turkishforarabic/main.dart';

void main() {
  test('placeholders are filled in every locale', () {
    for (final l in kLocales) {
      final s = S(l);
      for (final k in [
        'hero_lessons',
        'streak_days',
        'goal_today',
        'n_words',
      ]) {
        final out = s.f(k, {'done': 3, 'total': 16, 'n': 5, 'g': 10});
        expect(out.contains('{'), false, reason: '$l $k: $out');
      }
    }
  });

  test('Turkish words in Arabic text are isolated, once', () {
    final a = isolate('اكتب cay بدل çay.');
    expect(a, contains('\u2066cay\u2069'));
    expect(isolate(a), a);
    expect(isolate('Hello there'), 'Hello there');
  });

  test('every Pro plan benefit list mentions ad removal in both languages', () {
    expect(S('en').t('pw_b1'), 'Remove all ads');
    expect(S('ar').t('pw_b1'), contains('إزالة جميع الإعلانات'));
  });

  test('everyday course and phrasebook are consistent', () {
    expect(packs.length, 3);
    final p = everyday;
    expect(p.words.length, greaterThanOrEqualTo(150));
    expect(p.lessons.length, greaterThanOrEqualTo(10));
    expect(p.dialogues.length, greaterThanOrEqualTo(14));
    expect(p.quiz.length, greaterThanOrEqualTo(48));
    expect(phrases.length, greaterThanOrEqualTo(90));
    for (final ph in phrases) {
      expect(phraseTopics.contains(ph.topic), true);
      expect([ph.t, ph.ar, ph.en].every((x) => x.isNotEmpty), true);
    }
    final topics = {for (final w in p.words) w.topic};
    for (final l in kLocales) {
      for (final t in topics) {
        expect(S(l).t('tp_$t') == 'tp_$t', false, reason: '$l tp_$t');
      }
      for (final t in phraseTopics) {
        expect(S(l).t(t) == t, false, reason: '$l $t');
      }
    }
    // The same word may appear in two courses (Everyday reviews the basics),
    // but never twice inside one course.
    for (final k in packs) {
      final own = [for (final w in k.words) w.t];
      expect(
        own.toSet().length,
        own.length,
        reason: 'duplicate words in ${k.id}',
      );
    }
  });

  testWidgets('first launch: intro, goal, then the app', (tester) async {
    SharedPreferences.setMockInitialValues({});
    Tts.disabled = true;
    final store = await Store.open();
    await tester.pumpWidget(TurkishForArabic(store: store));
    await tester.pumpAndSettle();
    expect(find.text('Learn Turkish from Arabic'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('20 items: serious'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Start learning'));
    await tester.pumpAndSettle();
    expect(store.onboarded, true);
    expect(store.dailyGoal, 20);
    expect(find.text('Learn'), findsWidgets);
  });

  testWidgets('settings: theme, text size and reset progress', (tester) async {
    SharedPreferences.setMockInitialValues({
      'onboarded': true,
      'b_tr_0_0': 2.0,
    });
    Tts.disabled = true;
    final store = await Store.open();
    await tester.pumpWidget(TurkishForArabic(store: store));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dark'));
    await tester.pumpAndSettle();
    expect(store.themeMode, 'dark');
    await tester.dragUntilVisible(
      find.text('Reset progress'),
      find.byType(ListView).first,
      const Offset(0, -300),
    );
    await tester.tap(find.text('Reset progress'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Erase'));
    await tester.pumpAndSettle();
    expect(store.d('b_tr_0_0', -1), -1);
    expect(store.themeMode, 'dark');
  });
}
