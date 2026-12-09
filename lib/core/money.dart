import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:purchases_flutter/purchases_flutter.dart' hide Store;

import 'store.dart';

/// Monetization: free tier with a banner ad, plus Pro through RevenueCat.
/// Keys come from dart-define; without a key nothing is gated and no ad or
/// purchase is offered, so a keyless build never locks users out.
class Money {
  Money._();

  static const rcAndroidKey = String.fromEnvironment('RC_ANDROID_KEY');
  static const rcIosKey = String.fromEnvironment('RC_IOS_KEY');
  static const entitlement = 'pro';
  static const productPrefix = 'com.roidnet.turkishforarabic';
  static const proWeekly = '$productPrefix.pro_weekly';
  static const proMonthly = '$productPrefix.pro_monthly';
  static const proYearly = '$productPrefix.pro_yearly';
  static const proLifetime = '$productPrefix.pro_lifetime';

  /// Free tier: first lessons and dialogues of each course; the rest need Pro.
  static const freeRoundsPerDay = 3;

  /// Free tier for one section: 35% of its items, rounded to the nearest item
  /// and capped at 100, so a small section gives its 35% and a big one stops at
  /// 100. Both conditions apply in every section.
  static int freeFor(int total) {
    if (total <= 0) return 0;
    // Integer arithmetic on purpose: (total * 0.35).round() turns 10 items
    // into 3 free, because 0.35 is stored as 0.34999... and 3.5 rounds down.
    final n = (total * 35 + 50) ~/ 100;
    return n > 100 ? 100 : n;
  }
  static const discountOfferingId = 'discount';
  static const _proKey = 'is_pro';

  static const _bannerAndroidRelease = String.fromEnvironment(
    'ADMOB_BANNER_ANDROID',
  );
  static const _bannerIosRelease = String.fromEnvironment('ADMOB_BANNER_IOS');

  static String get bannerUnitId {
    final ios = defaultTargetPlatform == TargetPlatform.iOS;
    if (kReleaseMode) return ios ? _bannerIosRelease : _bannerAndroidRelease;
    return ios
        ? 'ca-app-pub-3940256099942544/2934735716'
        : 'ca-app-pub-3940256099942544/6300978111';
  }

  static const _interAndroidRelease = String.fromEnvironment(
    'ADMOB_INTERSTITIAL_ANDROID',
  );
  static const _interIosRelease = String.fromEnvironment(
    'ADMOB_INTERSTITIAL_IOS',
  );
  static const _appopenAndroidRelease = String.fromEnvironment(
    'ADMOB_APPOPEN_ANDROID',
  );
  static const _appopenIosRelease = String.fromEnvironment(
    'ADMOB_APPOPEN_IOS',
  );
  static const _rewardedAndroidRelease = String.fromEnvironment(
    'ADMOB_REWARDED_ANDROID',
  );
  static const _rewardedIosRelease = String.fromEnvironment(
    'ADMOB_REWARDED_IOS',
  );
  static const _nativeAndroidRelease = String.fromEnvironment(
    'ADMOB_NATIVE_ANDROID',
  );
  static const _nativeIosRelease = String.fromEnvironment('ADMOB_NATIVE_IOS');

  static String get interstitialUnitId {
    final ios = defaultTargetPlatform == TargetPlatform.iOS;
    if (kReleaseMode) return ios ? _interIosRelease : _interAndroidRelease;
    return ios
        ? 'ca-app-pub-3940256099942544/4411468910'
        : 'ca-app-pub-3940256099942544/1033173712';
  }

  static String get appOpenUnitId {
    final ios = defaultTargetPlatform == TargetPlatform.iOS;
    if (kReleaseMode) return ios ? _appopenIosRelease : _appopenAndroidRelease;
    return ios
        ? 'ca-app-pub-3940256099942544/5575463023'
        : 'ca-app-pub-3940256099942544/9257395921';
  }

  static String get rewardedUnitId {
    final ios = defaultTargetPlatform == TargetPlatform.iOS;
    if (kReleaseMode) return ios ? _rewardedIosRelease : _rewardedAndroidRelease;
    return ios
        ? 'ca-app-pub-3940256099942544/1712485313'
        : 'ca-app-pub-3940256099942544/5224354917';
  }

  static String get nativeUnitId {
    final ios = defaultTargetPlatform == TargetPlatform.iOS;
    if (kReleaseMode) return ios ? _nativeIosRelease : _nativeAndroidRelease;
    return ios
        ? 'ca-app-pub-3940256099942544/3986624511'
        : 'ca-app-pub-3940256099942544/2247696110';
  }

  /// The billing side of the diagnostics screen: whether Purchases.configure
  /// ran and what the last offerings fetch returned.
  static final ValueNotifier<String?> lastStore = ValueNotifier(null);

  static final ValueNotifier<bool> pro = ValueNotifier(false);
  /// Set once the ads SDK has initialized (consent permitting).
  static final ValueNotifier<bool> adsReady = ValueNotifier(false);
  static bool disabled = false; // tests
  static bool _configured = false;

  static bool get available => debugAvailable ?? (!disabled && _configured);

  /// Tests can force the entitlement without RevenueCat.
  @visibleForTesting
  static bool? debugUnlocked;
  static bool get unlocked => debugUnlocked ?? (pro.value || !available);

  static Future<void> init(Store store) async {
    pro.value = store.flag(_proKey);
    if (disabled) return;
    final key = Platform.isIOS ? rcIosKey : rcAndroidKey;
    if (key.isEmpty) {
      lastStore.value = 'no RevenueCat key in this build';
      return;
    }
    try {
      await Purchases.configure(PurchasesConfiguration(key));
      _configured = true;
      lastStore.value = 'configured';
      Purchases.addCustomerInfoUpdateListener((i) => _apply(store, i));
      _apply(store, await Purchases.getCustomerInfo());
    } catch (e) {
      lastStore.value = 'configure failed: $e';
      debugPrint('Purchases init: $e');
    }
  }

  static Future<void> _apply(Store store, CustomerInfo info) async {
    final v = info.entitlements.active.containsKey(entitlement);
    await store.setFlag(_proKey, v);
    pro.value = v;
  }

  /// Test hooks: force the store as available, and replace the store call so
  /// a stalled network can be reproduced.
  @visibleForTesting
  static bool? debugAvailable;
  @visibleForTesting
  static Future<Offerings?> Function()? offeringsOverride;

  /// Never waits on the store forever: a stalled RevenueCat call gives up
  /// after this, so no screen can sit on a spinner or a stuck button.
  static const Duration storeTimeout = Duration(seconds: 5);

  static Future<Offerings?> offerings() async {
    final override = offeringsOverride;
    if (override != null) {
      try {
        return await override().timeout(storeTimeout);
      } catch (_) {
        return null;
      }
    }
    if (!available) {
      lastStore.value = lastStore.value == 'configured'
          ? 'offerings skipped: store not configured'
          : 'offerings skipped: ${lastStore.value ?? 'store not available'}';
      return null;
    }
    try {
      final o = await Purchases.getOfferings().timeout(storeTimeout);
      lastStore.value =
          'offerings: ${o.all.length} total, current=${o.current?.identifier ?? 'none'}, '
          'packages=${o.current?.availablePackages.length ?? 0}';
      return o;
    } catch (e) {
      lastStore.value = 'offerings error: $e';
      return null;
    }
  }

  /// A real discounted offering configured in RevenueCat, or null.
  @visibleForTesting
  static Offering? debugDiscount;

  static Future<Offering?> discountOffering() async {
    if (debugDiscount != null) return debugDiscount;
    final o = await offerings();
    final d = o?.all[discountOfferingId];
    return (d != null && d.availablePackages.isNotEmpty) ? d : null;
  }

  /// 1 = bought, 0 = cancelled, -1 = failed.
  static Future<int> buy(Store store, Package p) async {
    if (!available) return -1;
    try {
      final r = await Purchases.purchase(PurchaseParams.package(p));
      await _apply(store, r.customerInfo);
      return 1;
    } on PlatformException catch (e) {
      return PurchasesErrorHelper.getErrorCode(e) ==
              PurchasesErrorCode.purchaseCancelledError
          ? 0
          : -1;
    } catch (_) {
      return -1;
    }
  }

  static Future<bool> restore(Store store) async {
    if (!available) return false;
    try {
      await _apply(store, await Purchases.restorePurchases());
      return pro.value;
    } catch (_) {
      return false;
    }
  }
}
