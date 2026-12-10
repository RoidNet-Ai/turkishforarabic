// Visual check of the overhaul screens. Run locally with:
//   OVERHAUL_SHOTS=1 flutter test test/overhaul_shots_test.dart
// Output: build/shots/<lang>-<n>.png. Not part of CI.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:turkishforarabic/core/store.dart';
import 'package:turkishforarabic/core/strings.dart';
import 'package:turkishforarabic/core/theme.dart';
import 'package:turkishforarabic/core/tts.dart';
import 'package:turkishforarabic/features/settings_tab.dart';
import 'package:turkishforarabic/features/study_tab.dart';

Future<void> _font(String family, List<String> paths) async {
  final l = FontLoader(family);
  for (final p in paths) {
    l.addFont(Future.value(ByteData.sublistView(File(p).readAsBytesSync())));
  }
  await l.load();
}

void main() {
  for (final lang in ['en', 'ar', 'tr']) {
    testWidgets(
      'overhaul shots $lang',
      skip: Platform.environment['OVERHAUL_SHOTS'] == null,
      (tester) async {
        Tts.disabled = true;
        PackageInfo.setMockInitialValues(
          appName: 'Turkish for Arabic Speakers',
          packageName: 'com.roidnet.turkishforarabic',
          version: '1.3.1',
          buildNumber: '1',
          buildSignature: '',
        );
        SharedPreferences.setMockInitialValues({'onboarded': true});
        final sdk = Platform.environment['FLUTTER_ROOT']!;
        await _font('MaterialIcons', [
          '$sdk/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
        ]);
        await _font('Cairo', [
          'assets/fonts/cairo/Cairo-Regular.ttf',
          'assets/fonts/cairo/Cairo-SemiBold.ttf',
          'assets/fonts/cairo/Cairo-ExtraBold.ttf',
        ]);

        tester.view.physicalSize = const Size(1170, 2532);
        tester.view.devicePixelRatio = 3;
        addTearDown(tester.view.reset);

        final store = await Store.open();
        final s = S(lang);
        final key = GlobalKey();
        var n = 0;

        Future<void> shoot() async {
          n++;
          for (var i = 0; i < 4; i++) {
            await tester.pump(const Duration(milliseconds: 300));
          }
          await tester.runAsync(() async {
            final boundary =
                key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
            final image = await boundary.toImage(pixelRatio: 2);
            final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
            final file = File('build/shots/$lang-$n.png')
              ..createSync(recursive: true);
            file.writeAsBytesSync(bytes!.buffer.asUint8List());
          });
        }

        var page = 0;
        Future<void> show(Widget child) async {
          page++;
          await tester.pumpWidget(
            RepaintBoundary(
              key: key,
              child: KeyedSubtree(
                key: ValueKey('page$page'),
                child: MaterialApp(
                  debugShowCheckedModeBanner: false,
                  // Pinned: the shots must render the language under test, not
                  // whatever the test binding reports.
                  locale: Locale(lang),
                  supportedLocales: [for (final c in kLocales) Locale(c)],
                  localizationsDelegates: GlobalMaterialLocalizations.delegates,
                  theme: AppTheme.of(Brightness.light),
                  home: Scaffold(body: child),
                ),
              ),
            ),
          );
          for (var i = 0; i < 6; i++) {
            await tester.pump(const Duration(milliseconds: 250));
          }
        }

        await show(StudyTab(store: store, s: s));
        await shoot(); // 1 sounds

        await tester.tap(find.text(s.t('sec1')));
        await shoot(); // 2 lessons
        await tester.drag(find.byType(ListView).first, const Offset(0, -260));
        await shoot(); // 3 lessons scrolled
        await tester.tap(find.byType(ExpansionTile).first);
        await shoot(); // 4 lesson open
        await tester.drag(find.byType(ListView).first, const Offset(0, -420));
        await shoot(); // 5 lesson body

        await show(StudyTab(store: store, s: s));
        await tester.tap(find.text(s.t('sec2')));
        await shoot(); // 6 reading list
        await tester.tap(find.text(s.a(s.rtl ? 'عائلتي' : 'My family')));
        await shoot(); // 7 passage
        await tester.tap(find.byType(OutlinedButton).first);
        await shoot(); // 8 passage with an answer

        await show(StudyTab(store: store, s: s));
        await tester.tap(find.text(s.t('sec3')));
        await shoot(); // 9 listening section
        await tester.tap(find.text(s.t('listening_start')));
        await shoot(); // 10 listening round
        await tester.tap(find.byType(OutlinedButton).first);
        await shoot(); // 11 listening answered

        await show(StudyTab(store: store, s: s));
        await tester.tap(find.text(s.t('sec6')));
        await shoot(); // 12 words

        await show(
          SettingsTab(store: store, s: s, onChanged: () {}),
        );
        await shoot(); // 13 settings top
        await tester.drag(find.byType(ListView).first, const Offset(0, -700));
        await shoot(); // 14 settings middle
        await tester.drag(find.byType(ListView).first, const Offset(0, -900));
        await shoot(); // 15 settings bottom
        await tester.longPress(find.textContaining('1.3.1'));
        await shoot(); // 16 ads diagnostics
      },
    );
  }
}
