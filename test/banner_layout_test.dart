import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:turkishforarabic/core/money.dart';
import 'package:turkishforarabic/core/store.dart';
import 'package:turkishforarabic/core/tts.dart';
import 'package:turkishforarabic/features/ad_bar.dart';
import 'package:turkishforarabic/main.dart';

/// The banner shows the ad when one is loaded and takes no space at all when
/// there is none: the user asked for the empty strip to collapse rather than
/// hold a blank bar, while the bar itself keeps loading on every tab.
void main() {
  testWidgets('no ad to show means zero height, not an empty strip', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: Scaffold(body: AdBar.layout(showAds: true, ad: null))),
    );
    expect(tester.getSize(find.byType(SizedBox).first).height, 0);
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

    // Tab 0 is Learn, the tab the user reported the banner missing on: the
    // bar is mounted on every tab. No ad can load in a test, so it takes no
    // space, and what this asserts is that it is mounted and never sits below
    // the navigation bar.
    expect(find.byType(AdBar), findsOneWidget);
    expect(tester.getSize(find.byType(AdBar)).height, 0);

    final bar = tester.getRect(find.byType(AdBar));
    final nav = tester.getRect(find.byType(NavigationBar));
    expect(bar.bottom, lessThanOrEqualTo(nav.top + 1));

    // And it stays mounted when the tab changes.
    await tester.tap(find.text('Practice'));
    await tester.pumpAndSettle();
    expect(find.byType(AdBar), findsOneWidget);
    expect(tester.getSize(find.byType(AdBar)).height, 0);
  });
}
