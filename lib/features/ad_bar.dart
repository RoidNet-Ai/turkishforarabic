import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:material_ui/material_ui.dart';

import '../core/ads/fullscreen_ads.dart';
import '../core/money.dart';

/// Bottom banner for free users. Shows nothing for Pro, without a unit id, in
/// tests, or before the ads SDK has finished initializing: an ad requested
/// before initialize() never loads, so the banner waits for [Money.adsReady]
/// and retries a few times instead of giving up.
class AdBar extends StatefulWidget {
  const AdBar({super.key});

  /// The one gate for loading a banner, so it can be checked in a test.
  @visibleForTesting
  static bool canLoad({
    required bool isTest,
    required bool pro,
    required bool sdkReady,
    required String unitId,
  }) => !isTest && !pro && sdkReady && unitId.isNotEmpty;

  /// Why the banner is or is not on screen, for the Settings diagnostics.
  static final ValueNotifier<String?> lastBanner = ValueNotifier(null);

  @override
  State<AdBar> createState() => _AdBarState();
}

class _AdBarState extends State<AdBar> {
  BannerAd? _ad;
  bool _ready = false;
  int _tries = 0;

  bool get _isTest =>
      !kIsWeb && Platform.environment.containsKey('FLUTTER_TEST');

  bool get _allowed => AdBar.canLoad(
    isTest: _isTest,
    pro: Money.pro.value,
    sdkReady: Money.adsReady.value,
    unitId: Money.bannerUnitId,
  );

  @override
  void initState() {
    super.initState();
    if (_isTest) return;
    Money.adsReady.addListener(_onSdkReady);
    FullScreenAds.fullScreenClosed.addListener(_reload);
    if (Money.adsReady.value) _load();
  }

  void _onSdkReady() {
    if (_allowed && _ad == null) _load();
  }

  /// A full-screen ad blanks the banner view. Ask for a fresh one instead of
  /// leaving an empty strip for the rest of the session.
  void _reload() {
    if (!_allowed) return;
    if (mounted) setState(() => _ready = false);
    _load();
  }

  void _load() {
    if (!_allowed) return;
    _ad?.dispose();
    _ad = BannerAd(
      adUnitId: Money.bannerUnitId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) {
          AdBar.lastBanner.value = 'loaded';
          if (mounted) setState(() => _ready = true);
        },
        onAdFailedToLoad: (a, e) {
          a.dispose();
          _ad = null;
          AdBar.lastBanner.value = 'failed: ${e.code} ${e.message}';
          debugPrint('Banner failed: ${e.code} ${e.message}');
          if (mounted) setState(() => _ready = false);
          // Keep trying for the whole session, at most a minute apart: a banner
          // that gives up leaves the app with no ad at all.
          _tries++;
          final wait = 15 * _tries > 60 ? 60 : 15 * _tries;
          Future<void>.delayed(Duration(seconds: wait), () {
            if (mounted && _allowed) _load();
          });
        },
      ),
    )..load();
  }

  @override
  void dispose() {
    Money.adsReady.removeListener(_onSdkReady);
    FullScreenAds.fullScreenClosed.removeListener(_reload);
    _ad?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<bool>(
    valueListenable: Money.pro,
    builder: (_, p, _) => (_ready && _ad != null && !p)
        ? SizedBox(
            height: _ad!.size.height.toDouble(),
            width: _ad!.size.width.toDouble(),
            child: AdWidget(ad: _ad!),
          )
        : const SizedBox.shrink(),
  );
}
