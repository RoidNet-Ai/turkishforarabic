import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:turkishforarabic/core/store.dart';
import 'package:turkishforarabic/core/money.dart';
import 'package:turkishforarabic/core/tts.dart';
import 'package:turkishforarabic/main.dart';

void main() {
  testWidgets('mock test runs 30 mixed questions', (tester) async {
    SharedPreferences.setMockInitialValues({'onboarded': true});
    Tts.disabled = true;
    // Pro modes: paid content no longer opens just because no store key
    // is configured in the test build.
    Money.debugUnlocked = true;
    addTearDown(() => Money.debugUnlocked = null);
    final store = await Store.open();
    await tester.pumpWidget(TurkishForArabic(store: store));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Practice'));
    await tester.pumpAndSettle();
    final t = find.text('Mock test: 30 mixed questions with a level');
    await tester.scrollUntilVisible(t, 200);
    await tester.tap(t);
    await tester.pumpAndSettle();
    expect(find.textContaining('Question 1 of 30'), findsOneWidget);
  });
}
