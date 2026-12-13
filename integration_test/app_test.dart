// Emulator integration test: real app widget on a real Android emulator.
// Replaces the uiautomator walker, which got no labels from the home screen.
// Billing and ads are switched off (Money.disabled) so paid content must
// stay locked for a non-subscriber and no store/ad call can hang the test.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'device_wait.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:turkishforarabic/core/data.dart';
import 'package:turkishforarabic/core/money.dart';
import 'package:turkishforarabic/core/store.dart';
import 'package:turkishforarabic/core/strings.dart';
import 'package:turkishforarabic/core/tts.dart';
import 'package:turkishforarabic/features/home_page.dart';
import 'package:turkishforarabic/main.dart';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  // Screenshots land in the app-specific external dir; the workflow pulls
  // them with adb and uploads them as artifacts.
  var surfaceConverted = false;
  Future<void> shot(WidgetTester tester, String name) async {
    // Android requires converting the surface once before screenshots;
    // converting again asserts.
    if (!surfaceConverted) {
      await binding.convertFlutterSurfaceToImage();
      surfaceConverted = true;
    }
    await tester.pump();
    final bytes = await binding.takeScreenshot(name);
    // App cache dir: external app-specific storage is not writable before
    // the system creates it. The workflow pulls these with run-as (debug).
    final dir = Directory('/data/data/com.roidnet.turkishforarabic/cache/qa_shots');
    await dir.create(recursive: true);
    await File('${dir.path}/$name.png').writeAsBytes(bytes);
  }

  testWidgets('onboarding, free lesson, locked lesson, settings', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({'locale': 'en'});
    Tts.disabled = true;
    Money.disabled = true;
    Money.debugUnlocked = false;
    addTearDown(() {
      Money.disabled = false;
      Money.debugUnlocked = null;
    });
    final store = await Store.open();
    final s = S('en');

    // Launch: first run shows onboarding; Skip reaches home (no paywall,
    // billing is off, so nothing can strand the button).
    await tester.pumpWidget(TurkishForArabic(store: store));
    await tester.pumpAndSettle();
    expect(find.text(s.t('ob_skip')), findsOneWidget);
    await shot(tester, '01_onboarding');
    await tester.tap(find.text(s.t('ob_skip')));
    // Skip writes the onboarding flag through the store before home mounts, so
    // a settle can land before the screen it was waiting for.
    await until(tester, find.byType(HomePage));
    expect(find.byType(HomePage), findsOneWidget);
    expect(find.text(s.t('tab_learn')), findsWidgets);
    await shot(tester, '02_home');

    // Lessons section: first lesson is free and opens.
    await tester.tap(find.text(s.t('sec1')).first);
    await tester.pumpAndSettle();
    final firstTitle = a1.lessons.first.titleEn;
    await tester.scrollUntilVisible(find.text(firstTitle), 200);
    await tester.tap(find.text(firstTitle));
    await tester.pumpAndSettle();
    final tile = tester.widget<ExpansionTile>(
      find.ancestor(
        of: find.text(firstTitle),
        matching: find.byType(ExpansionTile),
      ),
    );
    expect(tile.initiallyExpanded, isFalse);
    // Expanded body is on screen: the lesson's first English line.
    final bodyLine = a1.lessons.first.en.firstWhere(
      (t) => t.trim().isNotEmpty,
    );
    expect(find.textContaining(bodyLine.trim()), findsWidgets);
    await shot(tester, '03_free_lesson');

    // First paid lesson: locked for a non-subscriber, tap shows the
    // Pro/ad-unlock dialog instead of the lesson.
    final free = Money.freeFor(a1.lessons.length);
    expect(free, greaterThan(0));
    expect(free, lessThan(a1.lessons.length));
    final lockedTitle = '${free + 1}. ${a1.lessons[free].titleEn}';
    await tester.scrollUntilVisible(find.text(lockedTitle), 300);
    expect(find.byIcon(Icons.lock_outline), findsWidgets);
    await tester.tap(find.text(lockedTitle));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.text(s.t('ad_unlock_title')),
      ),
      findsOneWidget,
    );
    await shot(tester, '04_locked_dialog');
    await tester.tap(find.text(s.t('ad_later')));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);

    // Settings: appearance picker (wrap chips after the word-break fix).
    await tester.tap(find.text(s.t('tab_settings')).last);
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text(s.t('set_appearance')), 200);
    for (final m in const ['system', 'light', 'dark']) {
      expect(find.text(s.t('theme_$m')), findsOneWidget);
    }
    await tester.tap(find.text(s.t('theme_dark')));
    await tester.pumpAndSettle();
    expect(store.themeMode, 'dark');
    await shot(tester, '05_settings_appearance');
  });
}
