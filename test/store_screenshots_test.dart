// Store screenshots. Run locally with:
//   STORE_SHOTS=1 flutter test test/store_screenshots_test.dart
// Output: build/store_shots/<lang>/<n>.png at 1290x2796. Not part of CI.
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
  testWidgets(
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
          final file = File('build/store_shots/$lang/$n.png')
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

      await run();
      await tester.tap(find.byIcon(Icons.settings));
      await settle();
      await tester.tap(find.text('العربية'));
      await settle();
      lang = 'ar';
      n = 0;
      await run();
      // Turkish is a shipped locale now, so its listing frames come from the
      // app in Turkish rather than English frames under Turkish captions.
      //
      // The Turkish set shoots chrome and course structure only: the course
      // content itself exists in English and Arabic, so a frame that showed a
      // letter note or a word meaning would advertise English text as Turkish.
      await tester.tap(find.byIcon(Icons.settings));
      await settle();
      await tester.tap(find.text('Türkçe'));
      await settle();
      lang = 'tr';
      n = 0;
      await tester.tap(find.byIcon(Icons.school));
      await settle();
      await shoot(); // 1 home
      await tester.tap(find.byIcon(Icons.quiz));
      await settle();
      await shoot(); // 2 practice
      await tester.tap(find.byIcon(Icons.insights));
      await settle();
      await shoot(); // 3 progress
      await tester.tap(find.byIcon(Icons.menu_book));
      await settle();
      await shoot(); // 4 about
      await tester.tap(find.byIcon(Icons.settings));
      await settle();
      await shoot(); // 5 settings
      // Sixth frame: the lower half of settings, still pure Turkish chrome.
      await tester.drag(find.byType(ListView).last, const Offset(0, -760));
      await settle();
      await shoot(); // 6 settings, scrolled
    },
  );
}
