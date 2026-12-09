import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:turkishforarabic/core/back.dart';
import 'package:turkishforarabic/core/money.dart';
import 'package:turkishforarabic/core/store.dart';
import 'package:turkishforarabic/core/strings.dart';
import 'package:turkishforarabic/core/tts.dart';
import 'package:turkishforarabic/features/verb_page.dart';
import 'package:turkishforarabic/main.dart';

void main() {
  late int exits;
  setUp(() {
    exits = 0;
    DoubleBackExit.exit = () => exits++;
    Money.debugUnlocked = true;
    Tts.disabled = true;
  });
  tearDown(() => Money.debugUnlocked = null);

  Future<void> boot(WidgetTester t, Map<String, Object> prefs) async {
    SharedPreferences.setMockInitialValues(prefs);
    final store = await Store.open();
    await t.pumpWidget(TurkishForArabic(store: store));
    await t.pumpAndSettle();
  }

  Future<void> back(WidgetTester t) async {
    await t.binding.handlePopRoute();
    await t.pumpAndSettle();
  }

  const snack = 'Press back again to exit';

  testWidgets('home tab: back asks, second back within 2 s exits', (t) async {
    await boot(t, {'onboarded': true});
    await back(t);
    expect(exits, 0);
    expect(find.text(snack), findsOneWidget);
    await back(t);
    expect(exits, 1);
  });

  testWidgets('home tab: a slow second back only asks again', (t) async {
    await boot(t, {'onboarded': true});
    await back(t);
    await t.pump(const Duration(seconds: 3));
    await back(t);
    expect(exits, 0);
  });

  testWidgets('other tab: back goes to the home tab, no exit', (t) async {
    await boot(t, {'onboarded': true});
    await t.tap(find.text('Settings'));
    await t.pumpAndSettle();
    await back(t);
    expect(exits, 0);
    expect(find.text('Sounds'), findsOneWidget);
    expect(find.text(snack), findsNothing);
    await back(t);
    expect(find.text(snack), findsOneWidget);
  });

  testWidgets('practice round: back returns to the mode list, then home', (
    t,
  ) async {
    await boot(t, {'onboarded': true});
    await t.tap(find.text('Practice'));
    await t.pumpAndSettle();
    await t.tap(
      find
          .descendant(of: find.byType(Card), matching: find.byType(InkWell))
          .first,
    );
    await t.pumpAndSettle();
    expect(find.textContaining('Question 1 of'), findsOneWidget);
    await back(t);
    expect(find.textContaining('Question 1 of'), findsNothing);
    expect(find.text(S('en').t('mode')), findsOneWidget);
    await back(t);
    expect(find.text('Sounds'), findsOneWidget);
    expect(exits, 0);
  });

  testWidgets('study section: back returns to the first section', (t) async {
    await boot(t, {'onboarded': true});
    await t.tap(find.text('Words'));
    await t.pumpAndSettle();
    await back(t);
    expect(exits, 0);
    expect(find.text(snack), findsNothing);
    await back(t);
    expect(find.text(snack), findsOneWidget);
  });

  testWidgets('pushed page: back pops it and stays in the app', (t) async {
    await boot(t, {'onboarded': true});
    await t.tap(find.text('Lessons'));
    await t.pumpAndSettle();
    await t.scrollUntilVisible(find.text('Verb tables'), 200);
    await t.tap(find.text('Verb tables'));
    await t.pumpAndSettle();
    expect(find.byType(VerbPage), findsOneWidget);
    await back(t);
    expect(exits, 0);
    expect(find.text(snack), findsNothing);
    expect(find.byType(VerbPage), findsNothing);
    expect(find.text('Verb tables'), findsOneWidget);
  });

  testWidgets('onboarding: back goes one screen, then asks before exit', (
    t,
  ) async {
    await boot(t, {});
    await t.tap(find.text('Next'));
    await t.pumpAndSettle();
    await t.tap(find.text('Next'));
    await t.pumpAndSettle();
    await back(t);
    await back(t);
    expect(exits, 0);
    expect(find.text(snack), findsNothing);
    await back(t);
    expect(find.text(snack), findsOneWidget);
    await back(t);
    expect(exits, 1);
  });
}
