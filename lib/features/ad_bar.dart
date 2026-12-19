import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:material_ui/material_ui.dart';

import '../core/ads/fullscreen_ads.dart';
import '../core/money.dart';

/// Bottom banner for free users.
///
/// Two rules keep it on screen, because a banner that vanishes looks like the
/// app has no ads at all:
///
/// * The strip keeps [bannerHeight] whenever ads are on for this user, loaded
///   or not. It never collapses to zero, so the layout does not jump and a
///   slow or failed load cannot remove the banner.
/// * One load is in flight at a time, and every load carries a generation
///   token: a callback from an older request can never clear the ad that a
///   newer request is holding.
class AdBar extends StatefulWidget {
  const AdBar({super.key});

  /// Height reserved for the strip. AdSize.banner is 320x50.
  static const double bannerHeight = 50;

  /// Widget tests run without the ads SDK. Setting this renders the bar's real
  /// layout in a test so the reserved strip can be measured.
  @visibleForTesting
  static bool debugForceVisible = false;

  /// Whether this build shows the banner at all, ignoring the load state: a
  /// free user, a unit id, and not a test.
  @visibleForTesting
  static bool showsAds({
    required bool isTest,
    required bool pro,
    required String unitId,
  }) => (!isTest || debugForceVisible) && !pro && unitId.isNotEmpty;

  /// The one gate for loading a banner, so it can be checked in a test.
  @visibleForTesting
  static bool canLoad({
    required bool isTest,
    required bool pro,
    required bool sdkReady,
    required String unitId,
  }) =>
      showsAds(isTest: isTest, pro: pro, unitId: unitId) && sdkReady;

  /// The bar's layout: the ad when there is one, and nothing at all
  /// otherwise. With no ad to show the bar takes zero height instead of
  /// leaving an empty strip on screen.
  @visibleForTesting
  static Widget layout({required bool showAds, required Widget? ad}) {
    if (!showAds || ad == null) return const SizedBox.shrink();
    return SizedBox(
      height: bannerHeight,
      width: double.infinity,
      child: Center(child: ad),
    );
  }

  /// Why the banner is or is not on screen, for the Settings diagnostics.
  static final ValueNotifier<String?> lastBanner = ValueNotifier(null);

  @override
  State<AdBar> createState() => _AdBarState();
}

class _AdBarState extends State<AdBar> {
  BannerAd? _ad;
  bool _loading = false;
  int _gen = 0;
  int _tries = 0;
  Timer? _retry;

  bool get _isTest =>
      !kIsWeb && Platform.environment.containsKey('FLUTTER_TEST');

  /// A test build or a build with money switched off counts as "no ads".
  bool get _show => AdBar.showsAds(
    isTest: _isTest || Money.disabled,
    pro: Money.pro.value,
    unitId: Money.bannerUnitId,
  );

  bool get _allowed => AdBar.canLoad(
    isTest: _isTest || Money.disabled,
    pro: Money.pro.value,
    sdkReady: Money.adsReady.value,
    unitId: Money.bannerUnitId,
  );

  @override
  void initState() {
    super.initState();
    if (_isTest) return;
    Money.adsReady.addListener(_kick);
    FullScreenAds.fullScreenClosed.addListener(_reload);
    if (_allowed) _request();
  }

  void _kick() {
    if (_allowed) _request();
  }

  /// A full-screen ad blanks the banner view. Drop the blanked one and ask for
  /// a fresh ad; the strip stays at its reserved height meanwhile.
  void _reload() {
    if (!_show) return;
    final stale = _ad;
    if (stale != null) {
      if (mounted) setState(() => _ad = null);
      // Dispose after the frame that removes the old AdWidget.
      WidgetsBinding.instance.addPostFrameCallback((_) => stale.dispose());
    }
    if (_allowed) _request();
  }

  void _request() {
    if (!_allowed || _loading) return;
    _loading = true;
    final gen = ++_gen;
    final ad = BannerAd(
      adUnitId: Money.bannerUnitId,
      size: AdSize.banner,
      request: const AdRequest(nonPersonalizedAds: true),
      listener: BannerAdListener(
        onAdLoaded: (a) {
          _loading = false;
          if (!mounted || gen != _gen) {
            a.dispose();
            return;
          }
          final old = _ad;
          setState(() {
            _ad = a as BannerAd;
            _tries = 0;
          });
          AdBar.lastBanner.value = 'loaded';
          if (old != null) {
            // Dispose after the frame that swapped the AdWidget over.
            WidgetsBinding.instance.addPostFrameCallback((_) => old.dispose());
          }
        },
        onAdFailedToLoad: (a, e) {
          a.dispose();
          if (gen != _gen) {
            _loading = false;
            return;
          }
          _loading = false;
          _tries++;
          AdBar.lastBanner.value = 'failed: ${e.code} ${e.message}';
          debugPrint('Banner failed: ${e.code} ${e.message}');
          // Keep whatever ad is already on screen; the strip stays reserved
          // either way. Retry for the whole session, at most a minute apart.
          final wait = 15 * _tries > 60 ? 60 : 15 * _tries;
          _retry?.cancel();
          _retry = Timer(Duration(seconds: wait), () {
            if (mounted) _request();
          });
        },
      ),
    );
    ad.load();
  }

  @override
  void dispose() {
    _retry?.cancel();
    if (!_isTest) {
      Money.adsReady.removeListener(_kick);
      FullScreenAds.fullScreenClosed.removeListener(_reload);
    }
    _ad?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<bool>(
    valueListenable: Money.pro,
    builder: (_, p, _) {
      final ad = _ad;
      return AdBar.layout(
        showAds: AdBar.showsAds(
          isTest: _isTest || Money.disabled,
          pro: p,
          unitId: Money.bannerUnitId,
        ),
        ad: ad == null
            ? null
            : AdWidget(key: ValueKey<int>(identityHashCode(ad)), ad: ad),
      );
    },
  );
}
