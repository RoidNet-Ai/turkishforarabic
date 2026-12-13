// App Review screen recording driver (Guideline 2.1 information request).
// Walks the typical user flow at a natural pace while the workflow records
// the iOS simulator screen with simctl. Billing/ads stay off so paid content
// is locked exactly as for a non-subscriber; the paywall plans come from the
// offerings test hook with the real US prices, because a simulator build has
// no StoreKit account to price them from.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:purchases_flutter/purchases_flutter.dart' hide Store;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:turkishforarabic/core/data.dart';
import 'package:turkishforarabic/core/money.dart';
import 'package:turkishforarabic/core/store.dart';
import 'package:turkishforarabic/core/strings.dart';
import 'package:turkishforarabic/core/tts.dart';
import 'package:turkishforarabic/main.dart';

Package _pkg(PackageType t, String id, double price, String ps) => Package(
  id,
  t,
  StoreProduct(id, 'Pro', 'Pro', price, ps, 'USD'),
  PresentedOfferingContext('default', null, null),
);

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  var shotN = 0;
  var converted = false;
  Future<void> shot(WidgetTester tester) async {
    const dirPath = String.fromEnvironment(
      'SHOT_DIR',
      defaultValue: '/tmp/review_shots',
    );
    if (!converted) {
      await binding.convertFlutterSurfaceToImage();
      converted = true;
    }
    await tester.pump();
    final bytes = await binding.takeScreenshot('s$shotN');
    Directory(dirPath).createSync(recursive: true);
    File(
      '$dirPath/${(shotN++).toString().padLeft(2, '0')}.png',
    ).writeAsBytesSync(bytes);
  }

  testWidgets('app review flow recording', (tester) async {
    SharedPreferences.setMockInitialValues({'locale': 'en'});
    Tts.disabled = true;
    Money.disabled = true; // no welcome paywall, paid stays locked
    Money.debugUnlocked = false;
    final store = await Store.open();
    final s = S('en');

    Future<void> pause([int seconds = 3]) async {
      // No pumpAndSettle: a looping animation must never hang the recording.
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      await Future<void>.delayed(Duration(seconds: seconds));
      await tester.pump();
    }

    Future<void> tapText(String text, {bool last = false}) async {
      final f = find.text(text);
      if (f.evaluate().isEmpty) {
        // ignore: avoid_print
        print('REVIEW_VIDEO_MISSING $text');
        return;
      }
      try {
        await tester.ensureVisible(last ? f.last : f.first);
      } catch (_) {}
      await pause(1);
      if (f.evaluate().isNotEmpty) {
        await tester.tap(last ? f.last : f.first, warnIfMissed: false);
      }
      await pause();
    }

    // Launch: onboarding, then Skip to the home screen.
    await tester.pumpWidget(TurkishForArabic(store: store));
    await pause(2);
    expect(find.text(s.t('ob_skip')), findsOneWidget);
    // The workflow trims the recording to start here.
    // ignore: avoid_print
    print('REVIEW_VIDEO_START');
    await pause(2);
    await shot(tester);
    await tapText(s.t('ob_skip'));
    
    await shot(tester);

    // Lessons: course packs and the free 35% split, first lesson opens.
    await tapText(s.t('sec1'));
    final firstTitle = a1.lessons.first.titleEn;
    await tester.dragUntilVisible(find.text(firstTitle), find.byType(ListView).first, const Offset(0, -300), maxIteration: 20);
    await pause(2);
    await shot(tester);
    await tapText(firstTitle);
    await shot(tester);

    // First paid lesson: locked, dialog offers Pro or a rewarded ad.
    final free = Money.freeFor(a1.lessons.length);
    final lockedTitle = '${free + 1}. ${a1.lessons[free].titleEn}';
    await tester.dragUntilVisible(find.text(lockedTitle), find.byType(ListView).first, const Offset(0, -300), maxIteration: 30);
    await pause(2);
    await tapText(lockedTitle);
    
    await shot(tester);

    // Paywall: enable the offerings hook with the real US prices, tap Pro.
    final def = Offering('default', 'default', const <String, Object>{}, [
      _pkg(PackageType.weekly, 'pro_weekly', 1.99, r'$1.99'),
      _pkg(PackageType.monthly, 'pro_monthly', 4.99, r'$4.99'),
      _pkg(PackageType.annual, 'pro_yearly', 34.99, r'$34.99'),
      _pkg(PackageType.lifetime, 'pro_lifetime', 69.99, r'$69.99'),
    ]);
    final disc = Offering('discount', 'discount', const <String, Object>{}, [
      _pkg(PackageType.annual, 'pro_yrdisc', 22.99, r'$22.99'),
      _pkg(PackageType.lifetime, 'pro_lifetime_discount', 44.99, r'$44.99'),
    ]);
    Money.disabled = false;
    Money.debugAvailable = true;
    Money.offeringsOverride = () async =>
        Offerings({'default': def, 'discount': disc}, current: def);
    final proBtn = find.descendant(
      of: find.byType(AlertDialog),
      matching: find.text(s.t('pro')),
    );
    if (proBtn.evaluate().isNotEmpty) {
      await tester.tap(proBtn, warnIfMissed: false);
    }
    await pause();
    
    await shot(tester);
    // Scroll the paywall so every plan and price is seen.
    await tester.drag(find.byType(ListView).last, const Offset(0, -500));
    await shot(tester);
    await tester.drag(find.byType(ListView).last, const Offset(0, 500));
    await pause(1);

    // Close: the one-time welcome offer (discounted yearly/lifetime) shows.
    if (find.byIcon(Icons.close_rounded).evaluate().isNotEmpty) {
      await tester.tap(find.byIcon(Icons.close_rounded), warnIfMissed: false);
    }
    await pause(2);
    await shot(tester);
    await tester.drag(find.byType(ListView).last, const Offset(0, -500));
    await pause(1);
    await shot(tester);
    if (find.byIcon(Icons.close_rounded).evaluate().isNotEmpty) {
      await tester.tap(find.byIcon(Icons.close_rounded), warnIfMissed: false);
    }
    await pause(3);

    // Back to locked state for the feature tour.
    Money.disabled = true;
    Money.debugAvailable = null;
    Money.offeringsOverride = null;

    // Dialogues, phrases, words (flashcards), reading, listening.
    await tester.dragUntilVisible(
      find.text(s.t('sec4')),
      find.byType(ListView).first,
      const Offset(0, 400),
      maxIteration: 20,
    );
    await tapText(s.t('sec4'));
    await shot(tester);
    await tapText(s.t('sec5'));
    await shot(tester);
    await tapText(s.t('sec6'));
    await shot(tester);
    await tapText(s.t('sec2'));
    await shot(tester);
    await tapText(s.t('sec3'));
    await shot(tester);

    // Practice tab, then home again to end.
    await tapText(s.t('tab_practice'), last: true);
    await shot(tester);
    await tapText(s.t('tab_learn'), last: true);
    await shot(tester);
    // ignore: avoid_print
    print('REVIEW_VIDEO_END');
  });
}
