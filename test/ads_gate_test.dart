import 'package:flutter_test/flutter_test.dart';
import 'package:turkishforarabic/core/ads/fullscreen_ads.dart';
import 'package:turkishforarabic/core/money.dart';
import 'package:turkishforarabic/features/ad_bar.dart';

/// The banner used to be requested the moment the home screen was built,
/// before MobileAds.initialize() had finished, and an ad requested before
/// initialize() never loads. These checks pin the gate that replaced it.
void main() {
  test('banner waits for the ads SDK', () {
    bool can({
      bool isTest = false,
      bool pro = false,
      bool sdkReady = true,
      String unitId = 'ca-app-pub-1/2',
    }) => AdBar.canLoad(
      isTest: isTest,
      pro: pro,
      sdkReady: sdkReady,
      unitId: unitId,
    );

    expect(can(), true);
    expect(can(sdkReady: false), false, reason: 'no request before init');
    expect(can(pro: true), false, reason: 'Pro users see no ads');
    expect(can(unitId: ''), false, reason: 'no unit id, no request');
    expect(can(isTest: true), false, reason: 'never in tests');
  });

  test('the SDK is not ready until start() has run', () {
    expect(Money.adsReady.value, false);
  });

  test('start() is a no-op in tests and returns', () async {
    await FullScreenAds.start().timeout(const Duration(seconds: 2));
    expect(Money.adsReady.value, false);
    expect(FullScreenAds.lastError.value, isNull);
  });

  test('an app open needs a real background trip', () {
    final now = DateTime(2026, 1, 1, 12);
    expect(FullScreenAds.appOpenAllowed(now: now, pausedAt: null), false);
    expect(
      FullScreenAds.appOpenAllowed(
        now: now,
        pausedAt: now.subtract(const Duration(seconds: 5)),
      ),
      false,
    );
    expect(
      FullScreenAds.appOpenAllowed(
        now: now,
        pausedAt: now.subtract(const Duration(minutes: 2)),
      ),
      true,
    );
    expect(
      FullScreenAds.appOpenAllowed(
        now: now,
        pausedAt: now.subtract(const Duration(minutes: 2)),
        lastAdClosedAt: now.subtract(const Duration(seconds: 10)),
      ),
      false,
      reason: 'never right after another full-screen ad',
    );
  });
}
