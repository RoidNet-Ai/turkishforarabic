import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:turkishforarabic/core/data.dart';
import 'package:turkishforarabic/core/logic.dart';
import 'package:turkishforarabic/core/money.dart';
import 'package:turkishforarabic/core/store.dart';
import 'package:turkishforarabic/core/strings.dart';
import 'package:turkishforarabic/core/tts.dart';
import 'package:turkishforarabic/main.dart';

void main() {
  testWidgets('learn, practice and progress flow', (tester) async {
    SharedPreferences.setMockInitialValues({'onboarded': true});
    Tts.disabled = true;
    // Pro modes: paid content no longer opens just because no store key
    // is configured in the test build.
    Money.debugUnlocked = true;
    addTearDown(() => Money.debugUnlocked = null);
    final store = await Store.open();
    await tester.pumpWidget(TurkishForArabic(store: store));
    await tester.pumpAndSettle();
    expect(find.text('Sounds'), findsOneWidget);
    await tester.ensureVisible(find.text('Words'));
    await tester.tap(find.text('Words'));
    await tester.pumpAndSettle();
    expect(find.text('${a1.words.length} words'), findsOneWidget);

    await tester.tap(find.text('Practice'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Grammar quiz (choose)'), 200);
    await tester.tap(find.text('Grammar quiz (choose)'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Question 1 of 10'), findsOneWidget);
    await tester.tap(find.byType(OutlinedButton).first);
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Next'), 200);
    expect(find.text('Next'), findsOneWidget);
    var seenAny = false;
    for (var i = 0; i < a1.quiz.length; i++) {
      if (seen(store, 'tr', i, 3)) seenAny = true;
    }
    expect(seenAny, true);

    await tester.tap(find.text('Progress'));
    await tester.pumpAndSettle();
    expect(
      find.textContaining('Seen 1 of ${a1.quiz.length}'),
      findsOneWidget,
    );

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(localeNames['ar']!));
    await tester.pumpAndSettle();
    expect(find.text(S('ar').t('tab_settings')), findsWidgets);
  });
}
