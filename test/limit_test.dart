import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:turkishforarabic/core/logic.dart';
import 'package:turkishforarabic/core/money.dart';
import 'package:turkishforarabic/core/store.dart';
import 'package:turkishforarabic/core/tts.dart';
import 'package:turkishforarabic/main.dart';

Future<void> _font(String family, List<String> paths) async {
  final l = FontLoader(family);
  for (final p in paths) {
    l.addFont(Future.value(ByteData.sublistView(File(p).readAsBytesSync())));
  }
  await l.load();
}

void main() {
  tearDown(() => Money.debugUnlocked = null);

  Future<Store> boot(WidgetTester t, Map<String, Object> prefs) async {
    SharedPreferences.setMockInitialValues({'onboarded': true, ...prefs});
    Tts.disabled = true;
    final store = await Store.open();
    await t.pumpWidget(TurkishForArabic(store: store));
    await t.pumpAndSettle();
    await t.tap(find.text('Practice'));
    await t.pumpAndSettle();
    return store;
  }

  Finder firstMode() => find
      .descendant(of: find.byType(Card), matching: find.byType(InkWell))
      .first;

  testWidgets('free user: rounds are counted, the 4th opens the paywall', (
    t,
  ) async {
    Money.debugUnlocked = false;
    final key = 'rounds_${today(DateTime.now())}';
    final store = await boot(t, {});
    await t.tap(firstMode());
    await t.pumpAndSettle();
    expect(find.textContaining('Question 1 of'), findsOneWidget);
    expect(store.d(key, 0), 1);
  });

  testWidgets('free user at the limit is offered the video and Pro', (t) async {
    Money.debugUnlocked = false;
    final key = 'rounds_${today(DateTime.now())}';
    final s2 = await boot(t, {key: 3.0});
    expect(s2.d(key, 0), Money.freeRoundsPerDay.toDouble());
    await t.tap(firstMode());
    await t.pumpAndSettle();
    // The same opt-in video the lock row offers, plus Pro, before any paywall.
    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.text('Watch ad'), findsOneWidget);
    expect(find.text('Not now'), findsOneWidget);
    expect(find.textContaining('Question 1 of'), findsNothing);
    expect(s2.d(key, 0), 3);
    await t.tap(find.text('Pro'));
    await t.pumpAndSettle();
    expect(find.text('Speak Turkish with confidence'), findsOneWidget);
    expect(s2.d(key, 0), 3);
  });

  testWidgets('Pro user: no limit, no counting', (t) async {
    Money.debugUnlocked = true;
    final key = 'rounds_${today(DateTime.now())}';
    final store = await boot(t, {key: 99.0});
    await t.tap(firstMode());
    await t.pumpAndSettle();
    expect(find.textContaining('Question 1 of'), findsOneWidget);
    expect(store.d(key, 0), 99);
  });

  for (final dark in [false, true]) {
    testWidgets(
      'paywall shots ${dark ? 'dark' : 'light'}',
      skip: Platform.environment['REVIEW_SHOTS'] == null,
      (t) async {
        Money.debugUnlocked = false;
        final sdk = Platform.environment['FLUTTER_ROOT']!;
        await _font('MaterialIcons', [
          '$sdk/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
        ]);
        await _font('Cairo', [
        'assets/fonts/cairo/Cairo-Regular.ttf',
        'assets/fonts/cairo/Cairo-SemiBold.ttf',
        'assets/fonts/cairo/Cairo-ExtraBold.ttf',
      ]);
        
        t.view.physicalSize = const Size(1080, 3300);
        t.view.devicePixelRatio = 3;
        addTearDown(t.view.reset);
        final k = GlobalKey();
        final day = today(DateTime.now());
        SharedPreferences.setMockInitialValues({
          'onboarded': true,
          'locale': 'ar',
          if (dark) 'theme_mode': 'dark',
          'rounds_$day': 3.0,
        });
        Tts.disabled = true;
        final store = await Store.open();
        await t.pumpWidget(
          RepaintBoundary(
            key: k,
            child: TurkishForArabic(store: store),
          ),
        );
        await t.pumpAndSettle();
        await t.tap(find.byIcon(Icons.quiz));
        await t.pumpAndSettle();
        await t.tap(firstMode());
        await t.pump(const Duration(seconds: 1));
        await t.pump(const Duration(seconds: 1));
        await t.runAsync(() async {
          final b =
              k.currentContext!.findRenderObject()! as RenderRepaintBoundary;
          final img = await b.toImage(pixelRatio: 1);
          final bytes = await img.toByteData(format: ui.ImageByteFormat.png);
          File('build/review/limit_paywall_${dark ? 'dark' : 'light'}.png')
            ..createSync(recursive: true)
            ..writeAsBytesSync(bytes!.buffer.asUint8List());
        });
      },
    );
  }
}
