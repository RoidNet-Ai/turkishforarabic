// Store screenshots. Run locally with:
//   STORE_SHOTS=1 flutter test test/store_screenshots_test.dart
// Output: build/store_shots/<lang>/<n>.png at 1290x2796. Not part of CI.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:turkishforarabic/main.dart';
import 'package:turkishforarabic/core/store.dart';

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
      SharedPreferences.setMockInitialValues({'onboarded': true});
      final sdk =
          Platform.environment['FLUTTER_ROOT'] ??
          '${Platform.environment['HOME']}/flutter';
      await _font('MaterialIcons', [
        '$sdk/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
      ]);
      await _font('Oxygen', [
        'assets/fonts/oxygen/Oxygen-Bold.ttf',
        'assets/fonts/oxygen/Oxygen-Regular.ttf',
      ]);
      await _font('Almarai', [
        'assets/fonts/almarai/Almarai-Bold.ttf',
        'assets/fonts/almarai/Almarai-ExtraBold.ttf',
        'assets/fonts/almarai/Almarai-Light.ttf',
        'assets/fonts/almarai/Almarai-Regular.ttf',
      ]);
      await _font('Roboto', [
        '/tmp/fonts/Roboto-Regular.ttf',
        '/tmp/fonts/Roboto-Bold.ttf',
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
      Future<void> run() async {
        await tester.tap(find.byIcon(Icons.school));
        await settle();
        await shoot();
        await tester.tap(find.text(lang == 'en' ? 'Lessons' : 'الدروس'));
        await settle();
        await tester.tap(find.byType(ExpansionTile).at(2));
        await settle();
        await shoot();
        await tester.tap(find.byIcon(Icons.quiz));
        await settle();
        await shoot();
        await tester.tap(
          find.text(
            lang == 'en'
                ? 'Turkish word to meaning (choose)'
                : 'من الكلمة التركية إلى المعنى (اختيار)',
          ),
        );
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
    },
  );
}
