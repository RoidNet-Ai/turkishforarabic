// Store screenshots. Run locally with:
//   STORE_SHOTS=1 flutter test test/store_screenshots_test.dart
// Output: test/screenshots/<lang>/<n>.png at 1290x2796, committed, so the
// store frames can be regenerated from the commit that produced them.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:turkishforarabic/main.dart';
import 'package:turkishforarabic/core/store.dart';
import 'package:turkishforarabic/core/tts.dart';

import 'package:clock/clock.dart';
import 'package:turkishforarabic/core/rng.dart';

/// The instant every frame is drawn at: the day the set was shot. These screens
/// print dates and countdowns, so a capture taken on the wall clock asserts that
/// day - a countdown moves a day per day and the frame goes red with no commit
/// to blame. The harness pins the clock here; lib/ reads it through clock.now().
final DateTime kShotAt = DateTime.utc(2026, 12, 21, 9, 30);

/// A capture test with the clock frozen at [kShotAt] for the whole body, so
/// every date on every frame comes from the pin and not from the runner.
void shotTest(String description, Future<void> Function(WidgetTester tester) body,
    {dynamic skip, Timeout? timeout, List<String>? tags}) {
  testWidgets(description,
      (tester) => withClock(Clock.fixed(kShotAt), () => body(tester)),
      skip: skip, timeout: timeout, tags: tags);
}

Future<void> _font(String family, List<String> paths) async {
  final loader = FontLoader(family);
  for (final p in paths) {
    loader.addFont(
      Future.value(ByteData.sublistView(File(p).readAsBytesSync())),
    );
  }
  await loader.load();
}

void main() {
  // The screens this walk draws shuffle questions and answer options. Pinned, so
  // two runs of the same commit produce the same frames; unpinned, ar/05.png was
  // a lesson list in one run and a quiz question in the next.
  pinRng(20261221);
  shotTest(
    'store screenshots',
    skip: Platform.environment['STORE_SHOTS'] == null,
    (tester) async {
      // The capture never needs audio, and a real TTS call has no plugin in a
      // test binding, which is what turned a finished capture into a red test.
      Tts.disabled = true;
      PackageInfo.setMockInitialValues(
        appName: 'Turkish for Arabic Speakers',
        packageName: 'com.roidnet.turkishforarabic',
        version: '1.3.1',
        buildNumber: '1',
        buildSignature: '',
      );
      SharedPreferences.setMockInitialValues({'onboarded': true});
      final sdk =
          Platform.environment['FLUTTER_ROOT'] ??
          '${Platform.environment['HOME']}/flutter';
      await _font('MaterialIcons', [
        '$sdk/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
      ]);
      await _font('Cairo', [
        'assets/fonts/cairo/Cairo-Regular.ttf',
        'assets/fonts/cairo/Cairo-SemiBold.ttf',
        'assets/fonts/cairo/Cairo-ExtraBold.ttf',
      ]);
      
      // Committed with the compositor: /tmp/fonts was a scratch path that no
      // longer exists, which broke this capture.
      await _font('Roboto', [
        'tool/fonts/Roboto-Regular.ttf',
        'tool/fonts/Roboto-Bold.ttf',
      ]);

      tester.view.physicalSize = const Size(1290, 2796);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);

      final store = await Store.open();
      final key = GlobalKey();
      await tester.pumpWidget(
        RepaintBoundary(
          key: key,
          child: TurkishForArabic(store: store),
        ),
      );

      Future<void> settle() async {
        for (var i = 0; i < 6; i++) {
          await tester.pump(const Duration(milliseconds: 400));
        }
      }

      var n = 0;
      var lang = 'en';
      Future<void> shoot() async {
        n++;
        await settle();
        await tester.runAsync(() async {
          final boundary =
              key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
          final image = await boundary.toImage(pixelRatio: 3);
          final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
          // Tracked, not build/: the store frames are composed from these
          // captures, and art whose inputs are untracked cannot be
          // regenerated from the commit that produced it.
          final file = File('test/screenshots/$lang/$n.png')
            ..createSync(recursive: true);
          file.writeAsBytesSync(bytes!.buffer.asUint8List());
        });
      }

      await tester.pump(const Duration(seconds: 1));
      // The labels the walk taps, per language: a frame set has to be captured
      // in the language the listing will show, so a new locale adds one row here
      // rather than another hardcoded if.
      const lessons = {'en': 'Lessons', 'ar': 'الدروس', 'tr': 'Dersler'};
      const mode0 = {
        'en': 'Turkish word to meaning (choose)',
        'ar': 'من الكلمة التركية إلى المعنى (اختيار)',
        'tr': 'Türkçe kelimeden anlamına (seçmeli)',
      };
      Future<void> run() async {
        await tester.tap(find.byIcon(Icons.school));
        await settle();
        await shoot();
        await tester.tap(find.text(lessons[lang]!));
        await settle();
        await tester.tap(find.byType(ExpansionTile).last);
        await settle();
        await shoot();
        await tester.tap(find.byIcon(Icons.quiz));
        await settle();
        await shoot();
        await tester.tap(find.text(mode0[lang]!));
        await settle();
        await shoot();
        await tester.tap(find.byType(OutlinedButton).at(1));
        await settle();
        await shoot();
        await tester.tap(find.byIcon(Icons.insights));
        await settle();
        await shoot();
      }


      const sections = {
        'en': ['Dialogues', 'Phrases', 'Words', 'Reading'],
        'ar': ['الحوارات', 'العبارات', 'الكلمات', 'القراءة'],
        'tr': ['Diyaloglar', 'Kalıplar', 'Kelimeler', 'Okuma'],
      };
      Future<void> extra() async {
        await tester.tap(find.byIcon(Icons.school));
        await settle();
        for (final label in sections[lang]!) {
          final tile = find.text(label).first;
          await tester.ensureVisible(tile);
          await settle();
          await tester.tap(tile);
          await settle();
          await shoot();
        }
      }

      await run();
      await extra();
      await tester.tap(find.byIcon(Icons.settings));
      await settle();
      await tester.tap(find.text('العربية'));
      await settle();
      lang = 'ar';
      n = 0;
      await run();
      await extra();
      // Turkish is a shipped locale, so its listing frames come from the
      // app in Turkish rather than English frames under Turkish captions.
      await tester.tap(find.byIcon(Icons.settings));
      await settle();
      await tester.tap(find.text('Türkçe'));
      await settle();
      lang = 'tr';
      n = 0;
      await run();
      await extra();
    },
  );
}
