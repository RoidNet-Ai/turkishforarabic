import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:purchases_flutter/purchases_flutter.dart' hide Store;

import 'store.dart';

/// Monetization: free tier with a banner ad, plus Pro through RevenueCat.
/// Keys come from dart-define. The free tier is open with or without a key;
/// the paid tier opens only for a confirmed Pro entitlement, so a keyless
/// build or a failed RevenueCat init never leaks the paid content.
class Money {
  Money._();

  // This app's own RevenueCat public keys are built in (project
  // proj14eeb655, read 2026-12-18): a public key is meant to ship inside the
  // app, and an empty --dart-define falls back here instead of blanking it.
  static const _androidDefine = String.fromEnvironment('RC_ANDROID_KEY');
  static const _iosDefine = String.fromEnvironment('RC_IOS_KEY');
  static const _androidBuiltIn = 'goog_AGTDobTAkQstIPVwWRuQGKGBKkz';
  static const _iosBuiltIn = 'appl_hBhaRQaZXOnFusmeFsppxbgDwZF';
  static const rcAndroidKey = _androidDefine == ''
      ? _androidBuiltIn
      : _androidDefine;
  static const rcIosKey = _iosDefine == '' ? _iosBuiltIn : _iosDefine;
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
  static const defaultOfferingId = 'default';

  /// Offering id of the list built straight from the declared product ids.
  static const productsOfferingId = 'products';
  static const _proKey = 'is_pro';

  static const _bannerAndroidRelease = String.fromEnvironment(
    'ADMOB_BANNER_ANDROID',
  );
  static const _bannerIosRelease = String.fromEnvironment('ADMOB_BANNER_IOS');

  static String get bannerUnitId {
    final ios = defaultTargetPlatform == TargetPlatform.iOS;
    // Rule 5: a placement with no real unit id is disabled, not substituted.
    // The Google test units that used to stand in here made a debug build look
    // like working ads and hid a missing id until a release shipped without one.
    return ios ? _bannerIosRelease : _bannerAndroidRelease;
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
  static const _appopenIosRelease = String.fromEnvironment('ADMOB_APPOPEN_IOS');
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
    // Rule 5: a placement with no real unit id is disabled, not substituted.
    // The Google test units that used to stand in here made a debug build look
    // like working ads and hid a missing id until a release shipped without one.
    return ios ? _interIosRelease : _interAndroidRelease;
  }

  static String get appOpenUnitId {
    final ios = defaultTargetPlatform == TargetPlatform.iOS;
    // Rule 5: a placement with no real unit id is disabled, not substituted.
    // The Google test units that used to stand in here made a debug build look
    // like working ads and hid a missing id until a release shipped without one.
    return ios ? _appopenIosRelease : _appopenAndroidRelease;
  }

  static String get rewardedUnitId {
    final ios = defaultTargetPlatform == TargetPlatform.iOS;
    // Rule 5: a placement with no real unit id is disabled, not substituted.
    // The Google test units that used to stand in here made a debug build look
    // like working ads and hid a missing id until a release shipped without one.
    return ios ? _rewardedIosRelease : _rewardedAndroidRelease;
  }

  static String get nativeUnitId {
    final ios = defaultTargetPlatform == TargetPlatform.iOS;
    // Rule 5: a placement with no real unit id is disabled, not substituted.
    // The Google test units that used to stand in here made a debug build look
    // like working ads and hid a missing id until a release shipped without one.
    return ios ? _nativeIosRelease : _nativeAndroidRelease;
  }

  /// The billing side of the diagnostics screen: whether Purchases.configure
  /// ran and what the last offerings fetch returned.
  static final ValueNotifier<String?> lastStore = ValueNotifier(null);

  /// The last store failure, kept apart from [lastStore]: the fallback path
  /// overwrites the state line, and the paywall still has to say whether the
  /// store was unreachable or simply has no plans.
  static String? lastBillingError;

  static final ValueNotifier<bool> pro = ValueNotifier(false);

  /// Set once the ads SDK has initialized (consent permitting).
  static final ValueNotifier<bool> adsReady = ValueNotifier(false);
  static bool disabled = false; // tests
  static bool _configured = false;

  static bool get available => debugAvailable ?? (!disabled && _configured);

  /// Tests can force the entitlement without RevenueCat.
  @visibleForTesting
  static bool? debugUnlocked;

  /// A screenshot capture build opens the whole app, so the store images show the
  /// real lessons, dialogues and question banks instead of rows with a lock on
  /// them. The flag is a dart-define that only the capture workflow passes; a
  /// release build never sets it, so shipped users are gated exactly as before.
  static const bool captureUnlocked =
      bool.fromEnvironment('SHOTS_UNLOCKED') && !kReleaseMode;

  /// Paid content is open only for Pro. An unavailable store (no key,
  /// configure failure, offline) keeps the free tier open and the paid tier
  /// locked; it must never unlock everything.
  static bool get unlocked => debugUnlocked ?? (captureUnlocked || pro.value);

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
      } catch (e) {
        lastStore.value = 'offerings error: $e';
        lastBillingError = 'offerings: $e';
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
          'offerings: ${o.all.keys.join(', ')}, '
          'current=${o.current?.identifier ?? 'none'}, '
          'packages=${o.current?.availablePackages.length ?? 0}';
      return o;
    } catch (e) {
      // Recorded, not swallowed: the paywall tells "store unreachable" from
      // "store has no plans" by reading this.
      lastStore.value = 'offerings error: $e';
      lastBillingError = 'offerings: $e';
      return null;
    }
  }

  /// The RevenueCat offering the paywall should show, and what to do when the
  /// dashboard has none: the offering named [defaultOfferingId], else the
  /// current one, else any offering that carries packages, else the product
  /// ids this app declares fetched straight from the store. The last case
  /// keeps the paywall sellable when only the dashboard wiring is missing, and
  /// names any product id the store does not know in [lastStore].
  static Future<Offering?> proOffering() async {
    lastBillingError = null;
    final all = await offerings();
    final pick = pickOffering(all);
    if (pick != null) return pick;
    // When the store call itself failed, asking it for products would fail the
    // same way and only make the paywall wait twice as long.
    if (lastBillingError != null) return null;
    return productsOffering();
  }

  @visibleForTesting
  static Offering? pickOffering(Offerings? all) {
    if (all == null) return null;
    final named = all.all[defaultOfferingId];
    if (named != null && named.availablePackages.isNotEmpty) return named;
    final cur = all.current;
    if (cur != null && cur.availablePackages.isNotEmpty) return cur;
    for (final o in all.all.values) {
      if (o.availablePackages.isNotEmpty) return o;
    }
    return null;
  }

  /// Test hook: replaces the store product lookup.
  @visibleForTesting
  static Future<List<StoreProduct>> Function(
    List<String> ids,
    ProductCategory category,
  )?
  productsOverride;

  static Future<List<StoreProduct>> _products(
    List<String> ids, [
    ProductCategory category = ProductCategory.subscription,
  ]) async {
    final o = productsOverride;
    if (o != null) return o(ids, category).timeout(storeTimeout);
    return Purchases.getProducts(
      ids,
      productCategory: category,
    ).timeout(storeTimeout);
  }

  /// Builds the plan list straight from the four product ids this app
  /// declares, for when RevenueCat has no sellable offering wired up.
  @visibleForTesting
  static Future<Offering?> productsOffering() async {
    if (!available) return null;
    final subs = <StoreProduct>[];
    final once = <StoreProduct>[];
    try {
      subs.addAll(await _products([proWeekly, proMonthly, proYearly]));
    } catch (e) {
      lastStore.value = 'products error: $e';
      lastBillingError = 'products: $e';
    }
    try {
      once.addAll(
        await _products([proLifetime], ProductCategory.nonSubscription),
      );
    } catch (e) {
      lastBillingError = 'products: $e';
    }
    final found = {...subs, ...once}.map((p) => p.identifier).toSet();
    final missing = [
      for (final id in [proWeekly, proMonthly, proYearly, proLifetime])
        if (!found.contains(id)) id,
    ];
    lastStore.value =
        'products: found ${found.length} of 4'
        '${missing.isEmpty ? '' : ', missing ${missing.join(', ')}'}';
    final pk = <Package>[];
    for (final p in subs) {
      final t = p.identifier == proWeekly
          ? PackageType.weekly
          : p.identifier == proMonthly
          ? PackageType.monthly
          : PackageType.annual;
      pk.add(
        Package(
          'pro_${t.name}',
          t,
          p,
          PresentedOfferingContext(productsOfferingId, null, null),
        ),
      );
    }
    for (final p in once) {
      pk.add(
        Package(
          'pro_lifetime',
          PackageType.lifetime,
          p,
          PresentedOfferingContext(productsOfferingId, null, null),
        ),
      );
    }
    if (pk.isEmpty) return null;
    return Offering(
      productsOfferingId,
      productsOfferingId,
      const <String, Object>{},
      pk,
    );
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
      // Packages from the [productsOffering] fallback carry a made-up offering
      // id, so they are bought by store product: no offering context goes to
      // RevenueCat that its dashboard cannot resolve.
      final r = await Purchases.purchase(
        p.presentedOfferingContext.offeringIdentifier == productsOfferingId
            ? PurchaseParams.storeProduct(p.storeProduct)
            : PurchaseParams.package(p),
      );
      await _apply(store, r.customerInfo);
      // A completed payment that does not activate pro is a store/RevenueCat
      // misconfiguration, not a success to celebrate.
      return pro.value ? 1 : -1;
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
