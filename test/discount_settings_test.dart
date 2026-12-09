import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:purchases_flutter/purchases_flutter.dart' hide Store;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:turkishforarabic/core/money.dart';
import 'package:turkishforarabic/core/store.dart';
import 'package:turkishforarabic/core/strings.dart';
import 'package:turkishforarabic/core/tts.dart';
import 'package:turkishforarabic/features/paywall_page.dart';
import 'package:turkishforarabic/main.dart';

Package _pkg(PackageType t, String id, double price, String ps) => Package(
  id,
  t,
  StoreProduct(id, 'd', 't', price, ps, 'USD'),
  PresentedOfferingContext('discount', null, null),
);

void main() {
  tearDown(() {
    Money.debugDiscount = null;
    Money.debugUnlocked = null;
  });

  testWidgets('closing the paywall shows the discount offer once', (t) async {
    Money.debugUnlocked = false;
    Money.debugDiscount = Offering('discount', 'x', const <String, Object>{}, [
      _pkg(PackageType.annual, 'a', 9.99, r'$9.99'),
    ]);
    SharedPreferences.setMockInitialValues({});
    final store = await Store.open();
    final s = S('en');
    await t.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (c) => Scaffold(
            body: TextButton(
              onPressed: () => showPaywallWithDiscount(c, store, s),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await t.tap(find.text('open'));
    await t.pumpAndSettle();
    expect(find.text(s.t('pw_head')), findsOneWidget);
    await t.tap(find.byIcon(Icons.close_rounded));
    await t.pumpAndSettle();
    expect(find.text(s.t('disc_title')), findsOneWidget);
    expect(find.textContaining(r'$9.99'), findsWidgets);
    await t.tap(find.byIcon(Icons.close_rounded));
    await t.pumpAndSettle();
    // Second time: no discount again.
    await t.tap(find.text('open'));
    await t.pumpAndSettle();
    await t.tap(find.byIcon(Icons.close_rounded));
    await t.pumpAndSettle();
    expect(find.text(s.t('disc_title')), findsNothing);
  });

  testWidgets('no discount offering: nothing fake is shown', (t) async {
    Money.debugUnlocked = false;
    SharedPreferences.setMockInitialValues({});
    final store = await Store.open();
    final s = S('en');
    await t.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (c) => Scaffold(
            body: TextButton(
              onPressed: () => showPaywallWithDiscount(c, store, s),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await t.tap(find.text('open'));
    await t.pumpAndSettle();
    await t.tap(find.byIcon(Icons.close_rounded));
    await t.pumpAndSettle();
    expect(find.text(s.t('disc_title')), findsNothing);
  });

  testWidgets('settings has the contact button but prints no phone number', (
    t,
  ) async {
    SharedPreferences.setMockInitialValues({'onboarded': true});
    Tts.disabled = true;
    t.view.physicalSize = const Size(800, 6000);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    final store = await Store.open();
    await t.pumpWidget(TurkishForArabic(store: store));
    await t.pumpAndSettle();
    await t.tap(find.text('Settings'));
    await t.pumpAndSettle();
    for (final txt in [
      'Daily reminder',
      'Remind me to study every day',
      'Reminder time',
      'Rate the app',
      'Send feedback',
      'Share the app',
      'Our other apps',
      'WhatsApp',
      'Privacy Policy',
    ]) {
      expect(find.text(txt), findsWidgets, reason: txt);
    }
    // His instruction: the number is not printed, the chat button is enough.
    expect(find.textContaining('933 025 098'), findsNothing);
  });

  testWidgets('daily reminder: time picker saves the chosen time', (t) async {
    SharedPreferences.setMockInitialValues({'onboarded': true});
    Tts.disabled = true;
    final store = await Store.open();
    await t.pumpWidget(TurkishForArabic(store: store));
    await t.pumpAndSettle();
    await t.tap(find.text('Settings'));
    await t.pumpAndSettle();
    expect(store.prefs.getInt('reminder_minutes'), isNull);
    await t.tap(find.text('Reminder time'));
    await t.pumpAndSettle();
    await t.tap(find.text('OK'));
    await t.pumpAndSettle();
    expect(store.prefs.getInt('reminder_minutes'), 19 * 60);
  });
}
