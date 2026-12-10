// QA screenshot set: the screens a reviewer must see, in both languages.
// Run with:
//   QA_SHOTS=1 flutter test test/qa_set_test.dart
// Output: build/qa/<lang>/<nn>-<name>.png at 1080x2340 (dpr 3).
//
// Each frame is a real page pumped with the real theme, locale and store, and
// each one is checked against the previous frame, so a set can never ship the
// same screen twice.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:turkishforarabic/core/money.dart';
import 'package:turkishforarabic/core/store.dart';
import 'package:turkishforarabic/core/strings.dart';
import 'package:turkishforarabic/core/theme.dart';
import 'package:turkishforarabic/core/tts.dart';
import 'package:turkishforarabic/features/home_page.dart';
import 'package:turkishforarabic/features/onboarding_page.dart';
import 'package:turkishforarabic/features/practice_tab.dart';
import 'package:turkishforarabic/features/settings_tab.dart';
import 'package:turkishforarabic/features/stats_tab.dart';

Future<void> _font(String family, List<String> paths) async {
  final l = FontLoader(family);
  for (final p in paths) {
    l.addFont(Future.value(ByteData.sublistView(File(p).readAsBytesSync())));
  }
  await l.load();
}

void main() {
  for (final lang in ['en', 'ar']) {
    testWidgets(
      'qa set $lang',
      skip: Platform.environment['QA_SHOTS'] == null,
      (tester) async {
        Tts.disabled = true;
        // A fresh install has every mode behind the free-tier limit; the shots
        // have to show the question screen, not the offer that guards it.
        Money.debugUnlocked = true;
        addTearDown(() => Money.debugUnlocked = null);
        PackageInfo.setMockInitialValues(
          appName: 'Turkish for Arabic Speakers',
          packageName: 'com.roidnet.turkishforarabic',
          version: '1.3.2',
          buildNumber: '25',
          buildSignature: '',
        );
        final sdk = Platform.environment['FLUTTER_ROOT']!;
        await _font('MaterialIcons', [
          '$sdk/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
        ]);
        await _font('Cairo', [
          'assets/fonts/cairo/Cairo-Regular.ttf',
          'assets/fonts/cairo/Cairo-SemiBold.ttf',
          'assets/fonts/cairo/Cairo-ExtraBold.ttf',
        ]);

        tester.view.physicalSize = const Size(1080, 2340);
        tester.view.devicePixelRatio = 3;
        addTearDown(tester.view.reset);

        SharedPreferences.setMockInitialValues({
          'locale': lang,
          'onboarded': true,
        });
        final store = await Store.open();
        final s = S(lang);
        final key = GlobalKey();
        var n = 0;
        final sigs = <int, String>{};

        Future<void> settle() async {
          for (var i = 0; i < 6; i++) {
            await tester.pump(const Duration(milliseconds: 250));
          }
        }

        Future<void> shoot(String name) async {
          n++;
          await settle();
          final file = File(
            'build/qa/$lang/${n.toString().padLeft(2, '0')}-$name.png',
          )..createSync(recursive: true);
          await tester.runAsync(() async {
            final boundary =
                key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
            final image = await boundary.toImage(pixelRatio: 2);
            final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
            file.writeAsBytesSync(bytes!.buffer.asUint8List());
          });
          final data = file.readAsBytesSync();
          var sig = data.length;
          for (var i = 0; i < data.length; i += 997) {
            sig = (sig * 31 + data[i]) & 0x7fffffff;
          }
          final dup = sigs[sig];
          if (dup != null) {
            throw StateError('frame $name repeats $dup');
          }
          sigs[sig] = name;
          // ignore: avoid_print
          print('shot ${file.path} ${data.length} bytes');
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
                  // Pinned: the frames must render the language under test.
                  locale: Locale(lang),
                  supportedLocales: [for (final c in kLocales) Locale(c)],
                  localizationsDelegates: GlobalMaterialLocalizations.delegates,
                  theme: AppTheme.of(Brightness.light),
                  home: child,
                ),
              ),
            ),
          );
          await settle();
        }

        Future<bool> tapTab(int i) async {
          final f = find.byType(NavigationDestination);
          if (!tester.any(f) || f.evaluate().length <= i) return false;
          await tester.tap(f.at(i));
          await settle();
          return true;
        }

        Future<bool> tapText(String t) async {
          final f = find.text(t);
          if (!tester.any(f)) return false;
          await tester.tap(f.first);
          await settle();
          return true;
        }

        // 1-2: what an installed app opens on, then the letter cards below
        // the alphabet intro (the letter drill a learner actually uses).
        await show(HomePage(store: store));
        await shoot('launch');
        if (tester.any(find.byType(ListView))) {
          await tester.drag(find.byType(ListView).first, const Offset(0, -420));
          await settle();
          await shoot('letters');
        }

        // 2-3: first run, the two onboarding steps.
        SharedPreferences.setMockInitialValues({'locale': lang});
        final fresh = await Store.open();
        await show(OnboardingPage(store: fresh));
        await shoot('onboarding');
        if (await tapText(s.t('ob_next'))) {
          await shoot('onboarding-step2');
          await tapText(s.t('ob_next'));
        }

        // 4-6: the lesson list, a lesson open on its content, the letters.
        await show(HomePage(store: store));
        if (await tapText(s.t('sec1'))) {
          await shoot('lessons');
          var tiles = find.byType(ExpansionTile);
          for (var i = 0; i < 4 && !tester.any(tiles); i++) {
            await tester.drag(
              find.byType(ListView).first,
              const Offset(0, -320),
            );
            await settle();
            tiles = find.byType(ExpansionTile);
          }
          if (tester.any(tiles)) {
            await tester.tap(tiles.first);
            await settle();
            await shoot('lesson');
          }
        }
        // 7-9: practice, a quiz question, and the same question answered.
        // Pumped as the real tab so the mode list and the question screen come
        // from the app itself, not from a route the test had to guess.
        await show(Scaffold(body: PracticeTab(store: store, s: s)));
        await shoot('practice');
        // The mode rows sit below the topic chips, so each one is scrolled into
        // view and tapped through its own InkWell: tapping the label alone
        // misses, which is what made an earlier run publish the same screen.
        for (final k in [0, 1, 3]) {
          final row = find.text(s.t('mode$k'));
          if (!tester.any(row)) continue;
          await tester.ensureVisible(row.first);
          await settle();
          final ink = find.ancestor(of: row.first, matching: find.byType(InkWell));
          if (!tester.any(ink)) continue;
          await tester.tap(ink.first);
          await settle();
          // The check button only exists once an answer is chosen, so the
          // question screen is recognised by its answer options instead.
          if (!tester.any(find.byType(OutlinedButton))) continue;
          await shoot('quiz');
          final opt = find.byType(OutlinedButton);
          if (tester.any(opt)) {
            await tester.ensureVisible(opt.first);
            await settle();
            await tester.tap(opt.first);
            await settle();
          }
          final check = find.text(s.t('check'));
          if (tester.any(check)) {
            await tester.tap(check.first);
            await settle();
            await shoot('quiz-answered');
          }
          break;
        }

        // 10-12: progress and settings. Pumped as the real tabs with the real
        // theme and store: the nav bar's own tap targets do not survive being
        // driven from a test, and the screen is what matters here.
        await show(Scaffold(body: StatsTab(store: store, s: s)));
        await shoot('stats');
        await show(
          Scaffold(body: SettingsTab(store: store, s: s, onChanged: () {})),
        );
        {
          await shoot('settings');
          if (tester.any(find.byType(ListView))) {
            await tester.drag(
              find.byType(ListView).first,
              const Offset(0, -600),
            );
            await settle();
            await shoot('settings-lower');
          }
        }
      },
    );
  }
}
