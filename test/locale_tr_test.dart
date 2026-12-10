// Turkish is a locale the app ships, so it must actually render: the tab bar,
// the section headings and the settings screen, with the same Latin direction
// as English (not the Arabic isolate wrapper).
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:turkishforarabic/core/store.dart';
import 'package:turkishforarabic/core/strings.dart';
import 'package:turkishforarabic/core/theme.dart';
import 'package:turkishforarabic/features/settings_tab.dart';
import 'package:turkishforarabic/features/study_tab.dart';

Future<Store> _store(String locale) async {
  SharedPreferences.setMockInitialValues({'locale': locale});
  return Store.open();
}

Widget _app(String locale, Widget home) => MaterialApp(
      locale: Locale(locale),
      supportedLocales: [for (final c in kLocales) Locale(c)],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      theme: AppTheme.of(Brightness.light),
      home: Scaffold(body: home),
    );

void main() {
  test('Turkish carries every key and reads as Turkish', () {
    expect(S.debugKeys('tr'), S.debugKeys('en'));
    expect(S('tr').t('tab_learn'), 'Öğren');
    expect(S('tr').t('tab_settings'), 'Ayarlar');
    expect(S('tr').t('next'), 'Sonraki');
    expect(S('tr').t('check'), 'Kontrol et');
    expect(S('tr').rtl, isFalse);
  });

  testWidgets('the study tab renders Turkish headings in LTR', (t) async {
    final store = await _store('tr');
    final s = S('tr');
    await t.pumpWidget(_app('tr', StudyTab(store: store, s: s)));
    await t.pumpAndSettle();
    expect(find.text(s.t('sec1')), findsOneWidget);
    expect(find.text(s.t('sec2')), findsOneWidget);
    final dir = Directionality.of(t.element(find.byType(StudyTab)));
    expect(dir, TextDirection.ltr);
  });

  testWidgets('the settings screen renders Turkish labels', (t) async {
    final store = await _store('tr');
    final s = S('tr');
    await t.pumpWidget(_app('tr', SettingsTab(store: store, s: s, onChanged: () {})));
    await t.pumpAndSettle();
    expect(find.text(s.t('language')), findsOneWidget);
    expect(find.text('Türkçe'), findsWidgets);
  });
}
