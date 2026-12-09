// The onboarding finish must reach the app even when the store never answers:
// the paywall and its one-time discount are opened on top of the app, never
// awaited, so no store call can strand the last button.
import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:purchases_flutter/purchases_flutter.dart'
    hide Store;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:turkishforarabic/core/money.dart';
import 'package:turkishforarabic/core/store.dart';
import 'package:turkishforarabic/core/strings.dart';
import 'package:turkishforarabic/core/tts.dart';
import 'package:turkishforarabic/features/home_page.dart';
import 'package:turkishforarabic/features/onboarding_page.dart';

void main() {
  testWidgets('onboarding reaches the app while the store never answers', (
    t,
  ) async {
    SharedPreferences.setMockInitialValues({});
    Tts.disabled = true;
    final store = await Store.open();
    // A store that is configured but never answers, the way a stalled network
    // behaves on a real device.
    Money.debugAvailable = true;
    Money.offeringsOverride = () => Completer<Offerings?>().future;
    addTearDown(() {
      Money.offeringsOverride = null;
      Money.debugAvailable = null;
    });
    await t.pumpWidget(MaterialApp(home: OnboardingPage(store: store)));
    await t.pumpAndSettle();
    await t.tap(find.text(S(store.locale).t('ob_skip')));
    // A few frames only: nowhere near the 5s cap on the store call.
    await t.pump();
    await t.pump(const Duration(milliseconds: 100));
    expect(find.byType(HomePage, skipOffstage: false), findsOneWidget);
    // The capped call gives up later and must not change where we are.
    await t.pump(const Duration(seconds: 6));
    expect(find.byType(HomePage, skipOffstage: false), findsOneWidget);
  });
}
