import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:turkishforarabic/core/ad_unlocks.dart';
import 'package:turkishforarabic/core/money.dart';

void main() {
  test('one video opens one item and videos stack', () async {
    SharedPreferences.setMockInitialValues({});
    expect(await AdUnlocks.grant('tr:lessons', 24), 1);
    expect(await AdUnlocks.grant('tr:lessons', 24), 1);
    expect(await AdUnlocks.of('tr:lessons'), 2);
  });

  test('a quiz video opens ten questions and videos stack', () async {
    SharedPreferences.setMockInitialValues({});
    expect(
      await AdUnlocks.grant('tr:questions', 500, per: AdUnlocks.perQuestions),
      10,
    );
    expect(
      await AdUnlocks.grant('tr:questions', 500, per: AdUnlocks.perQuestions),
      10,
    );
    expect(await AdUnlocks.of('tr:questions'), 20);
  });

  test('a section never opens its last paid item', () async {
    SharedPreferences.setMockInitialValues({});
    // Two paid items: one video opens one, and the second always stays locked.
    await AdUnlocks.grant('tr:lessons', 2);
    expect(await AdUnlocks.of('tr:lessons'), 1);
    expect(await AdUnlocks.grant('tr:lessons', 2), 0);
  });

  test('sections keep separate counters', () async {
    SharedPreferences.setMockInitialValues({});
    await AdUnlocks.grant('tr:lessons', 24);
    expect(await AdUnlocks.of('tr:questions'), 0);
    expect(await AdUnlocks.of('tr:dialogues'), 0);
  });

  test('yesterday does not carry over', () async {
    SharedPreferences.setMockInitialValues({
      'tfa_ad_unlock_day': '2020-1-1',
      'tfa_ad_unlock_n_tr:lessons': 5,
    });
    expect(await AdUnlocks.of('tr:lessons'), 0);
  });

  test('free tier is 35 percent of a section, capped at 100', () {
    expect(Money.freeFor(24), 8);
    expect(Money.freeFor(18), 6);
    expect(Money.freeFor(10), 4);
    expect(Money.freeFor(11), 4);
    expect(Money.freeFor(14), 5);
    expect(Money.freeFor(8), 3);
    expect(Money.freeFor(7), 2);
    expect(Money.freeFor(400), 100);
    expect(Money.freeFor(0), 0);
  });

  test('unavailable RevenueCat keeps paid content locked', () {
    // No configure ran in this test, so the store is unavailable: that must
    // not unlock the paid tier (the free tier stays open by index).
    expect(Money.available, isFalse);
    expect(Money.unlocked, isFalse);
    Money.pro.value = true;
    expect(Money.unlocked, isTrue);
    Money.pro.value = false;
  });
}
