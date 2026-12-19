import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart'
    show NavigatorObserver, Route;
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../money.dart';

/// Full-screen ads (interstitial, app open, rewarded) with a strict
/// Play/AdMob policy:
///
/// * Pro users never see any ad (checked live on every decision).
/// * Interstitial: offered on in-app navigation, at most one per [_navPerAd]
///   screen changes, never closer than [_navGap], [_navPerDay] a day, never
///   while a quiz round is on screen, and not in the first [_navWarmup] of a
///   session. An ad on every tap is what gets an account flagged, so the
///   cadence is the cap.
/// * App open: at most one per 4 hours and 3 per day, never on the very
///   first launch, and never right after another full-screen ad.
/// * Rewarded: shown only from an explicit user button (opt-in); the reward
///   is granted exclusively from the SDK's onUserEarnedReward callback.
/// * Everything is a no-op in tests and when no unit id is configured.
class FullScreenAds {
  FullScreenAds._();

  /// When this session started, anchored in [start]. Deliberately not a
  /// `static final DateTime _startedAt = DateTime.now()`: Dart creates a
  /// static field on its first read, and the only reader used to be
  /// [maybeShowInterstitial], so the session rule measured from the first ad
  /// decision instead of from app launch, which skipped that decision every
  /// time and made the interstitial look broken.
  static DateTime _startedAt = DateTime.now();
  static DateTime _lastFullScreen = DateTime.fromMillisecondsSinceEpoch(0);

  /// True while a quiz round is on screen: an interstitial must never
  /// interrupt one.
  static bool inQuiz = false;

  static const _interLastKey = 'ad_inter_last';
  static const _interDayKey = 'ad_inter_day';
  static const _interCountKey = 'ad_inter_count';
  static const _aoLastKey = 'ad_ao_last';
  static const _aoDayKey = 'ad_ao_day';
  static const _aoCountKey = 'ad_ao_count';

  static bool get _isTest =>
      !kIsWeb && Platform.environment.containsKey('FLUTTER_TEST');

  static Future<bool> _isPro() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('is_pro') ?? false;
  }

  static String _today() {
    final n = DateTime.now();
    return '${n.year}-${n.month.toString().padLeft(2, '0')}-${n.day.toString().padLeft(2, '0')}';
  }

  static Future<bool> _underCap(String lastKey, String dayKey,
      String countKey, int minGapSeconds, int maxPerDay) async {
    final prefs = await SharedPreferences.getInstance();
    final last = prefs.getInt(lastKey) ?? 0;
    final now = DateTime.now().millisecondsSinceEpoch;
    if (now - last < minGapSeconds * 1000) return false;
    final count =
        prefs.getString(dayKey) == _today() ? (prefs.getInt(countKey) ?? 0) : 0;
    return count < maxPerDay;
  }

  static Future<void> _stamp(
      String lastKey, String dayKey, String countKey) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(lastKey, DateTime.now().millisecondsSinceEpoch);
    final count =
        prefs.getString(dayKey) == _today() ? (prefs.getInt(countKey) ?? 0) : 0;
    await prefs.setString(dayKey, _today());
    await prefs.setInt(countKey, count + 1);
    _lastFullScreen = DateTime.now();
  }

  // ---------------- navigation ----------------

  /// One interstitial per this many screen changes: a normal session sees one
  /// quickly, a fast tapper does not turn every tap into an ad.
  static const _navPerAd = 3;

  /// Hard floor between two interstitials, enforced in the session and again
  /// across restarts through prefs.
  static const _navGap = Duration(seconds: 120);

  /// No interstitial in the first seconds of a session, so launch and the
  /// first screen never carry an ad.
  static const _navWarmup = Duration(seconds: 10);

  /// Daily ceiling.
  static const _navPerDay = 6;

  static int _navCount = 0;

  /// Called on every in-app screen change: a route push or pop, or a tab
  /// switch. Every [_navPerAd]th change is offered an interstitial.
  static Future<void> onNavigated() async {
    _navCount++;
    if (_navCount % _navPerAd != 0) return;
    await maybeShowInterstitial();
  }

  // ---------------- boot ----------------

  /// Why ad loading is not running, for the long-press diagnostics in
  /// Settings. Null when everything is healthy.
  static final ValueNotifier<String?> lastError = ValueNotifier(null);

  /// What the interstitial decided last and why, for the same screen.
  static final ValueNotifier<String?> lastInterstitial = ValueNotifier(null);

  /// What the app-open ad decided last and why.
  static final ValueNotifier<String?> lastAppOpen = ValueNotifier(null);

  /// Bumped every time a full-screen ad closes or fails to show. A banner goes
  /// blank once a full-screen ad covers it, so the banner listens here and
  /// asks for a new one; without this the strip disappears for the rest of the
  /// session after the first interstitial.
  static final ValueNotifier<int> fullScreenClosed = ValueNotifier(0);

  static void _closed() {
    _lastFullScreen = DateTime.now();
    fullScreenClosed.value = fullScreenClosed.value + 1;
  }

  /// The only place that decides when ad loading may start. AdMob refuses to
  /// load any ad before initialize() completes, so consent, initialization and
  /// the first preload all happen here, in that order, with retries: a consent
  /// check that comes back false or a failed init must not leave the app with
  /// no ads for the whole session.
  static Future<void> start() async {
    _startedAt = DateTime.now();
    if (_isTest || Money.disabled) return;
    try {
      final done = Completer<void>();
      void finish() {
        if (!done.isCompleted) done.complete();
      }

      ConsentInformation.instance.requestConsentInfoUpdate(
        ConsentRequestParameters(),
        finish,
        (e) {
          lastError.value = 'consent: ${e.message}';
          finish();
        },
      );
      await done.future.timeout(const Duration(seconds: 8), onTimeout: finish);
      await ConsentForm.loadAndShowConsentFormIfRequired((e) {
        if (e != null) lastError.value = 'consent form: ${e.message}';
      }).timeout(const Duration(seconds: 20), onTimeout: () {});
    } catch (e) {
      lastError.value = 'consent: $e';
    }
    await _initialize(0);
  }

  static Future<void> _initialize(int attempt) async {
    if (Money.adsReady.value) return;
    var allowed = false;
    try {
      allowed = await ConsentInformation.instance.canRequestAds();
    } catch (e) {
      lastError.value = 'consent: $e';
    }
    if (!allowed) {
      if (attempt < 4) {
        await Future<void>.delayed(Duration(seconds: 3 * (attempt + 1)));
        return _initialize(attempt + 1);
      }
      lastError.value ??= 'consent not granted';
      return;
    }
    try {
      await MobileAds.instance.updateRequestConfiguration(
        RequestConfiguration(
          // General-audience app: explicitly not child-directed. The SDK
          // deprecates these in favour of ageRestrictedTreatment; keep the
          // explicit tags until the mediation SDK migration.
          // ignore: deprecated_member_use
          tagForChildDirectedTreatment: TagForChildDirectedTreatment.no,
          // ignore: deprecated_member_use
          tagForUnderAgeOfConsent: TagForUnderAgeOfConsent.no,
        ),
      );
      await MobileAds.instance.initialize();
      Money.adsReady.value = true;
      lastError.value = null;
      await preloadInterstitial();
      // The app-open ad is loaded in the foreground, long before the trip that
      // shows it: loading it only on pause left the load unfinished at resume,
      // so the decision always found nothing loaded.
      unawaited(_preloadAppOpen());
    } catch (e) {
      lastError.value = 'init: $e';
      if (attempt < 4) {
        await Future<void>.delayed(Duration(seconds: 3 * (attempt + 1)));
        return _initialize(attempt + 1);
      }
    }
  }

  // ---------------- interstitial ----------------

  static InterstitialAd? _interstitial;
  static bool _interLoading = false;

  /// Preload so an ad is ready at the next natural break. Never shows
  /// anything by itself. A failed load is retried twice with a short backoff:
  /// one transient failure at cold start must not cost the format the whole
  /// session.
  static Future<void> preloadInterstitial([int attempt = 0]) async {
    if (_isTest || Money.interstitialUnitId.isEmpty || await _isPro()) return;
    if (!Money.adsReady.value) return; // SDK not initialized yet
    if (_interstitial != null || _interLoading) return;
    // Loading is not showing: only the daily count gates a preload, so an ad
    // is ready again at the next break instead of waiting out the gap.
    if (!await _underCap(
        _interLastKey, _interDayKey, _interCountKey, 0, _navPerDay)) {
      return;
    }
    _interLoading = true;
    InterstitialAd.load(
      adUnitId: Money.interstitialUnitId,
      request: const AdRequest(nonPersonalizedAds: true),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _interstitial = ad;
          _interLoading = false;
        },
        onAdFailedToLoad: (e) {
          _interstitial = null;
          _interLoading = false;
          lastError.value = 'interstitial: ${e.code} ${e.message}';
          lastInterstitial.value = 'load failed: ${e.code} ${e.message}';
          if (attempt < 2) {
            Timer(Duration(seconds: 5 * (attempt + 1)),
                () => preloadInterstitial(attempt + 1));
          }
        },
      ),
    );
  }

  /// One bounded on-demand load for a natural break when nothing was
  /// preloaded, so a single missed preload cannot hide the format.
  static Future<InterstitialAd?> _loadInterstitialNow() async {
    if (!Money.adsReady.value || Money.interstitialUnitId.isEmpty) return null;
    final done = Completer<InterstitialAd?>();
    InterstitialAd.load(
      adUnitId: Money.interstitialUnitId,
      request: const AdRequest(nonPersonalizedAds: true),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          if (done.isCompleted) {
            ad.dispose();
          } else {
            done.complete(ad);
          }
        },
        onAdFailedToLoad: (e) {
          lastError.value = 'interstitial: ${e.code} ${e.message}';
          if (!done.isCompleted) done.complete(null);
        },
      ),
    );
    return done.future.timeout(const Duration(seconds: 6),
        onTimeout: () => null);
  }

  /// Show an interstitial at a natural break (a screen change), if the
  /// cadence, the gap and the daily cap all allow it.
  static Future<void> maybeShowInterstitial() async {
    if (_isTest || await _isPro()) return;
    if (inQuiz) {
      lastInterstitial.value = 'skipped: a quiz round is on screen';
      return;
    }
    if (DateTime.now().difference(_startedAt) < _navWarmup) {
      lastInterstitial.value =
          'skipped: first ${_navWarmup.inSeconds}s of the session';
      return;
    }
    if (DateTime.now().difference(_lastFullScreen) <
        const Duration(seconds: 60)) {
      lastInterstitial.value = 'skipped: another full-screen ad just closed';
      return;
    }
    if (!await _underCap(_interLastKey, _interDayKey, _interCountKey,
        _navGap.inSeconds, _navPerDay)) {
      lastInterstitial.value =
          'skipped: cap (${_navGap.inSeconds}s gap, $_navPerDay/day)';
      return;
    }
    var ad = _interstitial;
    _interstitial = null;
    ad ??= await _loadInterstitialNow();
    if (ad == null) {
      lastInterstitial.value = 'not shown: nothing loaded';
      return;
    }
    await _stamp(_interLastKey, _interDayKey, _interCountKey);
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (a) {
        a.dispose();
        _closed();
        preloadInterstitial();
      },
      onAdFailedToShowFullScreenContent: (a, e) {
        lastInterstitial.value = 'show failed: ${e.code} ${e.message}';
        a.dispose();
        _closed();
      },
    );
    try {
      ad.show();
      lastInterstitial.value = 'shown';
    } catch (e) {
      lastInterstitial.value = 'show threw: $e';
      ad.dispose();
    }
  }

  // ---------------- app open ----------------

  static AppOpenAd? _appOpen;
  static bool _aoLoading = false;
  static DateTime? _pausedAt;

  /// An app-open ad needs a real background trip: a quick switch (a
  /// notification peek, the app switcher) must not turn into a full-screen ad.
  static const Duration _minBackground = Duration(seconds: 30);
  static const Duration _suppressWindow = Duration(seconds: 60);

  /// The whole app-open decision, as a pure function so it can be tested.
  @visibleForTesting
  static bool appOpenAllowed({
    required DateTime now,
    DateTime? pausedAt,
    DateTime? lastAdClosedAt,
  }) {
    if (lastAdClosedAt != null &&
        now.difference(lastAdClosedAt) < _suppressWindow) {
      return false;
    }
    if (pausedAt == null) return false;
    return now.difference(pausedAt) >= _minBackground;
  }

  /// Loads the app-open ad in the foreground so it is ready when the user
  /// comes back. Bounded retries, and the reason is kept for Settings.
  static Future<void> _preloadAppOpen([int attempt = 0]) async {
    if (_isTest || Money.appOpenUnitId.isEmpty || await _isPro()) return;
    if (!Money.adsReady.value) return; // SDK not initialized yet
    if (_appOpen != null || _aoLoading) return;
    if (!await _underCap(_aoLastKey, _aoDayKey, _aoCountKey, 4 * 3600, 3)) {
      lastAppOpen.value = 'not loaded: cap (4h gap, 3/day)';
      return;
    }
    _aoLoading = true;
    AppOpenAd.load(
      adUnitId: Money.appOpenUnitId,
      request: const AdRequest(nonPersonalizedAds: true),
      adLoadCallback: AppOpenAdLoadCallback(
        onAdLoaded: (ad) {
          _appOpen = ad;
          _aoLoading = false;
          lastAppOpen.value = 'loaded, waiting for a background trip';
        },
        onAdFailedToLoad: (e) {
          _appOpen = null;
          _aoLoading = false;
          lastAppOpen.value = 'load failed: ${e.code} ${e.message}';
          if (attempt < 2) {
            Timer(Duration(seconds: 5 * (attempt + 1)),
                () => _preloadAppOpen(attempt + 1));
          }
        },
      ),
    );
  }

  static Future<void> onAppPaused() async {
    _pausedAt = DateTime.now();
    // Normally already loaded in the foreground; this only covers a first trip
    // that beat the preload.
    unawaited(_preloadAppOpen());
  }

  static Future<void> onAppResumed() async {
    if (_isTest || await _isPro()) return;
    final ad = _appOpen;
    _appOpen = null;
    if (ad == null) {
      lastAppOpen.value =
          'skipped: nothing loaded, preloading for the next trip';
      unawaited(_preloadAppOpen());
      return;
    }
    // Same rules ekpssprep uses: no app-open right after another full-screen ad,
    // and none after a background trip shorter than [_minBackground].
    final allowed = appOpenAllowed(
      now: DateTime.now(),
      pausedAt: _pausedAt,
      lastAdClosedAt: _lastFullScreen == DateTime.fromMillisecondsSinceEpoch(0)
          ? null
          : _lastFullScreen,
    );
    if (!allowed) {
      lastAppOpen.value = 'skipped: quick switch or another ad just closed';
      ad.dispose();
      return;
    }
    await _stamp(_aoLastKey, _aoDayKey, _aoCountKey);
    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (a) {
        a.dispose();
        _closed();
        unawaited(_preloadAppOpen());
      },
      onAdFailedToShowFullScreenContent: (a, e) {
        lastAppOpen.value = 'show failed: ${e.code} ${e.message}';
        a.dispose();
        _closed();
      },
    );
    ad.show();
    lastAppOpen.value = 'shown';
  }

  // ---------------- rewarded (strictly opt-in) ----------------

  /// Called only from an explicit button tap. Returns true when the ad was
  /// shown; [onEarned] fires only if the SDK confirms the reward.
  static Future<bool> showRewarded({required void Function() onEarned}) async {
    if (_isTest || Money.rewardedUnitId.isEmpty || await _isPro()) return false;
    if (!Money.adsReady.value) return false; // SDK not initialized yet
    final completer = _RewardSession(onEarned);
    RewardedAd.load(
      adUnitId: Money.rewardedUnitId,
      request: const AdRequest(nonPersonalizedAds: true),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          ad.fullScreenContentCallback = FullScreenContentCallback(
            onAdDismissedFullScreenContent: (a) {
              a.dispose();
              _closed();
              completer.finish(true);
            },
            onAdFailedToShowFullScreenContent: (a, _) {
              a.dispose();
              _closed();
              completer.finish(false);
            },
          );
          ad.show(onUserEarnedReward: (ad, reward) => completer.earn());
        },
        onAdFailedToLoad: (_) => completer.finish(false),
      ),
    );
    return completer.future;
  }
}

/// Counts in-app screen changes for the interstitial: route pushes and pops
/// here, tab switches from the home screen. The first route of a session is
/// launch, not navigation, so it is not counted.
class AdNavObserver extends NavigatorObserver {
  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    if (previousRoute != null) unawaited(FullScreenAds.onNavigated());
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    unawaited(FullScreenAds.onNavigated());
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    unawaited(FullScreenAds.onNavigated());
  }
}

class _RewardSession {
  _RewardSession(this.onEarned);

  final void Function() onEarned;
  final Completer<bool> _completer = Completer<bool>();
  bool _done = false;

  Future<bool> get future => _completer.future;

  void earn() {
    if (_done) return;
    onEarned();
  }

  void finish(bool shown) {
    if (_done) return;
    _done = true;
    if (!_completer.isCompleted) _completer.complete(shown);
  }
}
