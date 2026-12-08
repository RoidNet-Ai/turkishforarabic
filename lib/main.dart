import 'core/reminders/reminders.dart';

import 'package:material_ui/material_ui.dart';

import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'core/ads/fullscreen_ads.dart';
import 'core/config.dart';
import 'core/money.dart';
import 'core/store.dart';
import 'core/tts.dart';
import 'features/home_page.dart';
import 'features/onboarding_page.dart';

class _AdLifecycle extends WidgetsBindingObserver {
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) FullScreenAds.onAppPaused();
    if (state == AppLifecycleState.resumed) FullScreenAds.onAppResumed();
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final store = await Store.open();
  await Money.init(store);
  // Ads do not depend on the store keys: free users see the banner.
  // Ask for consent where required (EEA/UK), then start the ads SDK.
  // Never block app start on it.
  if (!Money.disabled) {
    Future<void> startAdsWhenAllowed() async {
      // canRequestAds() reflects the UMP state, so this stays policy-safe.
      if (await ConsentInformation.instance.canRequestAds()) {
        await MobileAds.instance.initialize();
        Money.adsReady.value = true;
      }
    }

    ConsentInformation.instance.requestConsentInfoUpdate(
      ConsentRequestParameters(),
      () async {
        await ConsentForm.loadAndShowConsentFormIfRequired((_) {});
        await startAdsWhenAllowed();
      },
      (_) {
        // Consent-info failure must not silently kill ads: start when allowed.
        startAdsWhenAllowed();
      },
    );
  }
  Tts.rate = store.speechRate;
  await Reminders.refresh(store.prefs);
  FullScreenAds.markLaunchSeen();
  FullScreenAds.preloadInterstitial();
  WidgetsBinding.instance.addObserver(_AdLifecycle());
  runApp(TurkishForArabic(store: store));
}

class TurkishForArabic extends StatelessWidget {
  const TurkishForArabic({super.key, required this.store, this.home});
  final Store store;

  /// Test hook: shows this page instead of onboarding or home.
  final Widget? home;

  ThemeData _theme(Brightness b) {
    final dark = b == Brightness.dark;
    final scheme = ColorScheme.fromSeed(
      seedColor: AppConfig.seed,
      brightness: b,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: dark ? null : const Color(0xFFFBF3F6),
      cardTheme: CardThemeData(
        elevation: 0,
        color: dark ? scheme.surfaceContainer : Colors.white,
        margin: const EdgeInsets.symmetric(vertical: 4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: AppConfig.seed.withValues(alpha: 0.12)),
        ),
      ),
      fontFamily: 'Oxygen',
      fontFamilyFallback: const ['Almarai'],
    );
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: store,
    builder: (_, _) => MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: _theme(Brightness.light),
      darkTheme: _theme(Brightness.dark),
      themeMode: switch (store.themeMode) {
        'light' => ThemeMode.light,
        'dark' => ThemeMode.dark,
        _ => ThemeMode.system,
      },
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context)
            .copyWith(textScaler: TextScaler.linear(store.textScale)),
        child: child!,
      ),
      home:
          home ??
          (store.onboarded
              ? HomePage(store: store)
              : OnboardingPage(store: store)),
    ),
  );
}
