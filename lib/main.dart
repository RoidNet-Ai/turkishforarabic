import 'dart:async';

import 'core/reminders/reminders.dart';

import 'package:material_ui/material_ui.dart';


import 'core/ads/fullscreen_ads.dart';
import 'core/money.dart';
import 'core/store.dart';
import 'core/strings.dart';
import 'core/theme.dart';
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
  // Consent, then the SDK, then ad loading. FullScreenAds.start owns that
  // order and retries, so nothing is ever requested before the SDK is ready.
  unawaited(FullScreenAds.start());
  Tts.rate = store.speechRate;
  await Reminders.refresh(store.prefs);
  WidgetsBinding.instance.addObserver(_AdLifecycle());
  ErrorWidget.builder = (details) => _BuildErrorCard(details);
  runApp(TurkishForArabic(store: store));
}

class TurkishForArabic extends StatelessWidget {
  const TurkishForArabic({super.key, required this.store, this.home});
  final Store store;

  /// Test hook: shows this page instead of onboarding or home.
  final Widget? home;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: store,
    builder: (_, _) => MaterialApp(
      debugShowCheckedModeBanner: false,
      // Counts in-app screen changes so the interstitial fires on navigation
      // (a capped cadence, never on every tap).
      navigatorObservers: [AdNavObserver()],
      // The stored choice drives the whole app, not only our own strings, so
      // framework-supplied text and direction follow it too (date pickers,
      // dialogs, text selection menus).
      locale: Locale(store.locale),
      supportedLocales: [for (final c in kLocales) Locale(c)],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      theme: AppTheme.of(Brightness.light),
      darkTheme: AppTheme.of(Brightness.dark),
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

/// Replaces Flutter's grey box so a build failure shows its own cause and the
/// first frames of the stack instead of hiding the exception behind a blank
/// screen. Shipped on purpose: it turns the next grey screen into a report.
class _BuildErrorCard extends StatelessWidget {
  const _BuildErrorCard(this.details);
  final FlutterErrorDetails details;

  @override
  Widget build(BuildContext context) {
    final stack = details.stack?.toString().split('\n').take(6).join('\n') ?? '';
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Container(
        color: const Color(0xFFFDF3E7),
        alignment: Alignment.topLeft,
        padding: const EdgeInsets.fromLTRB(14, 40, 14, 14),
        child: SingleChildScrollView(
          child: Text(
            'Build error\n\n${details.exceptionAsString()}\n\n$stack',
            style: const TextStyle(
              fontSize: 12,
              height: 1.35,
              color: Color(0xFF7A1F1F),
            ),
          ),
        ),
      ),
    );
  }
}
