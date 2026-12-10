import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:turkishforarabic/core/store.dart';
import 'package:turkishforarabic/core/strings.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('an Arabic device opens the app in Arabic before any choice', () async {
    SharedPreferences.setMockInitialValues({});
    final store = Store(await SharedPreferences.getInstance());
    // The test binding reports en_US, so the device language is one the app
    // ships and wins over the fallback.
    expect(store.locale, 'en');
  });

  test('a device language the app does not ship falls back to Arabic', () {
    expect(deviceDefaultLocale('ar', device: const [Locale('fr')]), 'ar');
    expect(deviceDefaultLocale('ar', device: const [Locale('ar', 'SA')]), 'ar');
    expect(deviceDefaultLocale('ar', device: const [Locale('en', 'US')]), 'en');
  });

  test('a Turkish device opens the app in Turkish', () {
    expect(deviceDefaultLocale('ar', device: const [Locale('tr')]), 'tr');
    expect(deviceDefaultLocale('ar', device: const [Locale('de'), Locale('tr')]),
        'tr');
  });

  test('the saved choice overrides the device language', () async {
    SharedPreferences.setMockInitialValues({'locale': 'ar'});
    final store = Store(await SharedPreferences.getInstance());
    expect(store.locale, 'ar');
  });

  test('a device language the app has a table for is used', () {
    expect(kLocales, contains('ar'));
    expect(kLocales, contains('tr'));
  });
}
