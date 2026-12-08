// Visual review. REVIEW_SHOTS=1 flutter test test/review_shots_test.dart
// Output: build/review/<name>.png
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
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
  testWidgets(
    'review shots',
    skip: Platform.environment['REVIEW_SHOTS'] == null,
    (tester) async {
      Tts.disabled = true;
      final sdk = Platform.environment['FLUTTER_ROOT']!;
      await _font('MaterialIcons', [
        '$sdk/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
      ]);
      await _font('Oxygen', [
        'assets/fonts/oxygen/Oxygen-Bold.ttf',
        'assets/fonts/oxygen/Oxygen-Regular.ttf',
      ]);
      await _font('Almarai', [
        'assets/fonts/almarai/Almarai-Bold.ttf',
        'assets/fonts/almarai/Almarai-Regular.ttf',
      ]);
      tester.view.physicalSize = const Size(1080, 2200);
      tester.view.devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      final dark = Platform.environment['REVIEW_DARK'] != null;
      final pre = dark ? 'd_' : '';
      SharedPreferences.setMockInitialValues({
        'locale': 'ar',
        if (dark) 'theme_mode': 'dark',
      });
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
          await tester.pump(const Duration(milliseconds: 300));
        }
      }

      Future<void> shoot(String name) async {
        await settle();
        await tester.runAsync(() async {
          final b =
              key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
          final img = await b.toImage(pixelRatio: 1);
          final bytes = await img.toByteData(format: ui.ImageByteFormat.png);
          File('build/review/$pre$name.png')
            ..createSync(recursive: true)
            ..writeAsBytesSync(bytes!.buffer.asUint8List());
        });
      }

      await shoot('1_onboarding');
      await tester.tap(find.text('التالي'));
      await settle();
      await tester.tap(find.text('التالي'));
      await shoot('2_onboarding_goal');
      await tester.tap(find.text('ابدأ التعلّم'));
      await settle();
      await shoot('3_learn');
      await tester.tap(find.text('العبارات'));
      await shoot('4_phrases');
      await tester.tap(find.text('الدروس'));
      await settle();
      await tester.tap(find.byType(ExpansionTile).first);
      await shoot('5_lesson');
      await tester.tap(find.byIcon(Icons.quiz));
      await shoot('6_practice');
      await tester.tap(
        find
            .descendant(of: find.byType(Card), matching: find.byType(InkWell))
            .first,
        warnIfMissed: false,
      );
      await settle();
      final opt = find.byType(OutlinedButton);
      if (opt.evaluate().isNotEmpty) {
        await tester.tap(opt.first);
        await shoot('6b_answered');
      }
      await tester.tap(find.byIcon(Icons.school));
      await settle();
      await tester.tap(find.text('الدروس'));
      await settle();
      await tester.tap(find.byIcon(Icons.table_chart_rounded));
      await shoot('8_verbs');
      await tester.pageBack();
      await settle();
      await tester.tap(find.byIcon(Icons.settings));
      await shoot('7_settings');
    },
  );
}
