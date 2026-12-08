import 'dart:io' show Platform;

import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:material_ui/material_ui.dart';

import '../core/money.dart';

/// Bottom banner for free users. Shows nothing for Pro, without keys, or in tests.
class AdBar extends StatefulWidget {
  const AdBar({super.key});
  @override
  State<AdBar> createState() => _AdBarState();
}

class _AdBarState extends State<AdBar> {
  BannerAd? _ad;
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    if (Platform.environment.containsKey('FLUTTER_TEST')) return;
    if (Money.pro.value || Money.bannerUnitId.isEmpty) return;
    _load();
  }

  int _tries = 0;

  void _load() {
    _ad?.dispose();
    _ad = BannerAd(
      adUnitId: Money.bannerUnitId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) {
          if (mounted) setState(() => _ready = true);
        },
        onAdFailedToLoad: (a, e) {
          a.dispose();
          _ad = null;
          debugPrint('Banner failed: ${e.code} ${e.message}');
          if (++_tries <= 4) {
            Future<void>.delayed(Duration(seconds: 20 * _tries), () {
              if (mounted && !Money.pro.value) _load();
            });
          }
        },
      ),
    )..load();
  }

  @override
  void dispose() {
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
