import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:turkishforarabic/core/money.dart';
import 'package:turkishforarabic/core/store.dart';
import 'package:turkishforarabic/core/tts.dart';
import 'package:turkishforarabic/features/ad_bar.dart';
import 'package:turkishforarabic/main.dart';

/// The banner must be on screen on every tab of the home screen, loaded or
/// not: the strip keeps its height, and an ad sits inside it when one exists.
/// Build 17 could leave the bar at zero height, which is what the user saw as
/// "no banner on the Learn tab".
void main() {
  testWidgets('a free user reserves the banner strip before an ad loads', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: Scaffold(body: AdBar.layout(showAds: true, ad: null))),
    );
    final strip = tester.getSize(find.byType(SizedBox).first);
    expect(strip.height, AdBar.bannerHeight);
    expect(strip.width, greaterThan(0));
  });

  testWidgets('an ad is mounted inside the reserved strip', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AdBar.layout(
            showAds: true,
            ad: const SizedBox(key: Key('fake-ad'), width: 320, height: 50),
          ),
        ),
      ),
    );
    expect(find.byKey(const Key('fake-ad')), findsOneWidget);
    expect(
      tester.getSize(find.byType(SizedBox).first).height,
      AdBar.bannerHeight,
    );
  });

  testWidgets('pro users and test builds get no strip', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AdBar.layout(
            showAds: false,
            ad: const SizedBox(key: Key('fake-ad'), width: 320, height: 50),
          ),
        ),
      ),
    );
    expect(find.byKey(const Key('fake-ad')), findsNothing);
    expect(tester.getSize(find.byType(SizedBox)).height, 0);
  });

  testWidgets('the home screen shows the bar above the navigation bar', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({'onboarded': true});
    Tts.disabled = true;
    Money.disabled = true;
    AdBar.debugForceVisible = true;
    addTearDown(() {
      AdBar.debugForceVisible = false;
      Money.disabled = false;
    });
    final store = await Store.open();
    await tester.pumpWidget(TurkishForArabic(store: store));
    await tester.pumpAndSettle();

    // Tab 0 is Learn, the tab the user reported the banner missing on.
    expect(find.byType(AdBar), findsOneWidget);
    expect(tester.getSize(find.byType(AdBar)).height, AdBar.bannerHeight);

    final bar = tester.getRect(find.byType(AdBar));
    final nav = tester.getRect(find.byType(NavigationBar));
    expect(bar.bottom, lessThanOrEqualTo(nav.top + 1));
    expect(nav.bottom, lessThanOrEqualTo(bar.bottom + nav.height + 1));

    // And it stays when the tab changes.
    await tester.tap(find.text('Practice'));
    await tester.pumpAndSettle();
    expect(tester.getSize(find.byType(AdBar)).height, AdBar.bannerHeight);
  });
}
