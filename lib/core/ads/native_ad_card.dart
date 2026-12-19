import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../money.dart';

/// Quiz-area native ad, placed below the answer options: clearly labeled
/// "Ad", in its own card so it can never be mistaken for an answer button,
/// with fixed height so it never shifts the options, and hidden for Pro.
class NativeAdCard extends StatefulWidget {
  const NativeAdCard({super.key, required this.label});

  final String label;

  @override
  State<NativeAdCard> createState() => _NativeAdCardState();
}

class _NativeAdCardState extends State<NativeAdCard> {
  NativeAd? _ad;
  bool _loaded = false;

  static final bool _isTest =
      kIsWeb || Platform.environment.containsKey('FLUTTER_TEST');

  @override
  void initState() {
    super.initState();
    if (_isTest || Money.pro.value || Money.nativeUnitId.isEmpty) return;
    if (Money.adsReady.value) {
      _loadAd();
    } else {
      // SDK not initialized yet (consent/init still running): wait for it.
      Money.adsReady.addListener(_onReady);
    }
  }

  void _onReady() {
    if (Money.adsReady.value) {
      Money.adsReady.removeListener(_onReady);
      if (mounted && _ad == null) _loadAd();
    }
  }

  void _loadAd() {
    _ad = NativeAd(
      adUnitId: Money.nativeUnitId,
      listener: NativeAdListener(
        onAdLoaded: (ad) {
          if (mounted) setState(() => _loaded = true);
        },
        onAdFailedToLoad: (ad, error) {
          ad.dispose();
          _ad = null;
        },
      ),
      request: const AdRequest(nonPersonalizedAds: true),
      nativeTemplateStyle: NativeTemplateStyle(
        templateType: TemplateType.small,
      ),
    )..load();
  }

  @override
  void dispose() {
    Money.adsReady.removeListener(_onReady);
    _ad?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (Money.pro.value) return const SizedBox.shrink();
    final ad = _ad;
    if (!_loaded || ad == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 4),
          SizedBox(height: 100, child: AdWidget(ad: ad)),
        ],
      ),
    );
  }
}
