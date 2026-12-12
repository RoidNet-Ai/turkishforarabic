import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:purchases_flutter/purchases_flutter.dart' hide Store;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:turkishforarabic/core/money.dart';
import 'package:turkishforarabic/core/store.dart';
import 'package:turkishforarabic/core/strings.dart';
import 'package:turkishforarabic/core/theme.dart';
import 'package:turkishforarabic/features/paywall_page.dart';

Package _pkg(PackageType t, String id, double price, String ps) => Package(
  id,
  t,
  StoreProduct(id, 'd', 't', price, ps, 'USD'),
  PresentedOfferingContext('x', null, null),
);

Offering _offering(String id, List<Package> pk) =>
    Offering(id, id, const <String, Object>{}, pk);

void main() {
  tearDown(() {
    Money.debugAvailable = null;
    Money.debugUnlocked = null;
    Money.offeringsOverride = null;
    Money.productsOverride = null;
    Money.lastStore.value = null;
    Money.lastBillingError = null;
  });

  group('which offering the paywall shows', () {
    test('the one named default wins', () {
      final d = _offering('default', [
        _pkg(PackageType.annual, 'a', 20, r'$20'),
      ]);
      final cur = _offering('current', [
        _pkg(PackageType.monthly, 'm', 3, r'$3'),
      ]);
      final all = Offerings({'default': d, 'current': cur}, current: cur);
      expect(Money.pickOffering(all)?.identifier, 'default');
    });

    test('an empty default falls back to the current offering', () {
      final d = _offering('default', const []);
      final cur = _offering('current', [
        _pkg(PackageType.monthly, 'm', 3, r'$3'),
      ]);
      final all = Offerings({'default': d, 'current': cur}, current: cur);
      expect(Money.pickOffering(all)?.identifier, 'current');
    });

    test('no current flag falls back to any offering with packages', () {
      final other = _offering('main', [
        _pkg(PackageType.weekly, 'w', 1, r'$1'),
      ]);
      final all = Offerings({'main': other});
      expect(Money.pickOffering(all)?.identifier, 'main');
    });

    test('nothing sellable gives null', () {
      expect(Money.pickOffering(null), isNull);
      expect(
        Money.pickOffering(
          Offerings({'default': _offering('default', const [])}),
        ),
        isNull,
      );
    });
  });

  group('what the paywall says when it has no plans', () {
    Future<void> pump(WidgetTester t, S s) async {
      SharedPreferences.setMockInitialValues({});
      final store = await Store.open();
      await t.pumpWidget(
        MaterialApp(
          theme: AppTheme.of(Brightness.light),
          home: PaywallPage(store: store, s: s),
        ),
      );
      await t.pumpAndSettle();
    }

    testWidgets('a store error says the store was unreachable', (t) async {
      Money.debugAvailable = true;
      Money.offeringsOverride = () async => throw Exception('network down');
      Money.productsOverride = (ids, cat) async => throw Exception('network down');
      await pump(t, S('en'));
      expect(find.text(S('en').t('pro_none_offline')), findsOneWidget);
      expect(find.text(S('en').t('pw_retry')), findsOneWidget);
    });

    testWidgets('no plans configured says so without blaming the network', (
      t,
    ) async {
      Money.debugAvailable = true;
      Money.offeringsOverride = () async =>
          Offerings({'default': _offering('default', const [])});
      Money.productsOverride = (ids, cat) async => const [];
      await pump(t, S('ar'));
      expect(find.text(S('ar').t('pro_none_yet')), findsOneWidget);
    });

    testWidgets('plans render when the store has them', (t) async {
      final o = _offering('default', [
        _pkg(PackageType.weekly, 'w', 2, r'$2'),
        _pkg(PackageType.annual, 'a', 40, r'$40'),
      ]);
      Money.debugAvailable = true;
      Money.offeringsOverride = () async => Offerings({'default': o}, current: o);
      await pump(t, S('en'));
      expect(find.text(S('en').t('yearly')), findsOneWidget);
      expect(find.text(r'$40'), findsOneWidget);
      // Six benefit rows push Continue below the fold; the paywall scrolls.
      await t.scrollUntilVisible(find.text(S('en').t('pw_continue')), 120);
      expect(find.text(S('en').t('pw_continue')), findsOneWidget);
    });
  });
}
