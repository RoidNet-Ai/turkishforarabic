// PAYWALL_SHOTS=1 flutter test test/paywall_shots_test.dart -> build/pw/*.png
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:purchases_flutter/purchases_flutter.dart' hide Store;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:turkishforarabic/core/store.dart';
import 'package:turkishforarabic/core/strings.dart';
import 'package:turkishforarabic/features/paywall_page.dart';
import 'package:turkishforarabic/main.dart';

Future<void> _font(String family, List<String> paths) async {
  final l = FontLoader(family);
  for (final p in paths) {
    l.addFont(Future.value(ByteData.sublistView(File(p).readAsBytesSync())));
  }
  await l.load();
}

Package _pkg(PackageType t, String id, double price, String ps) => Package(
  id,
  t,
  StoreProduct(id, 'd', 't', price, ps, 'USD'),
  PresentedOfferingContext('default', null, null),
);

void main() {
  for (final lang in ['ar', 'en']) {
    for (final dark in [false, true]) {
      testWidgets(
        'paywall $lang dark=$dark',
        skip: Platform.environment['PAYWALL_SHOTS'] == null,
        (tester) async {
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
          SharedPreferences.setMockInitialValues({
            'locale': lang,
            'theme_mode': dark ? 'dark' : 'light',
          });
          final store = await Store.open();
          final off = Offering('default', 'x', const <String, Object>{}, [
            _pkg(PackageType.weekly, 'w', 1.99, r'$1.99'),
            _pkg(PackageType.monthly, 'm', 4.99, r'$4.99'),
            _pkg(PackageType.annual, 'a', 29.99, r'$29.99'),
            _pkg(PackageType.lifetime, 'l', 59.99, r'$59.99'),
          ]);
          final key = GlobalKey();
          await tester.pumpWidget(
            RepaintBoundary(
              key: key,
              child: TurkishForArabic(
                store: store,
                home: PaywallPage(
                  store: store,
                  s: S(lang),
                  previewOffering: off,
                ),
              ),
            ),
          );
          for (var i = 0; i < 6; i++) {
            await tester.pump(const Duration(milliseconds: 300));
          }
          await tester.runAsync(() async {
            final b =
                key.currentContext!.findRenderObject()!
                    as RenderRepaintBoundary;
            final img = await b.toImage(pixelRatio: 2);
            final bytes = await img.toByteData(format: ui.ImageByteFormat.png);
            File('build/pw/${lang}_${dark ? 'dark' : 'light'}.png')
              ..createSync(recursive: true)
              ..writeAsBytesSync(bytes!.buffer.asUint8List());
          });
        },
      );
    }
  }
}
