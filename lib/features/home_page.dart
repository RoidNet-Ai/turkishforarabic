import 'package:material_ui/material_ui.dart';

import '../core/ads/fullscreen_ads.dart';
import '../core/back.dart';
import '../core/store.dart';
import '../core/strings.dart';
import 'ad_bar.dart';
import 'info_tab.dart';
import 'study_tab.dart';
import 'practice_tab.dart';
import 'settings_tab.dart';
import 'stats_tab.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.store, this.initialTab = 0});
  final Store store;
  final int initialTab;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late int tab = widget.initialTab;
  final _exit = DoubleBackExit();

  @override
  void dispose() {
    _exit.dispose();
    super.dispose();
  }

  void _back() {
    if (BackGuard.handle()) return;
    if (tab != 0) {
      setState(() => tab = 0);
      return;
    }
    _exit.press(context, s.t('back_again'));
  }

  S get s => S(widget.store.locale);
  void refresh() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final st = widget.store;
    final pages = [
      StudyTab(store: st, s: s),
      PracticeTab(store: st, s: s),
      StatsTab(store: st, s: s),
      InfoTab(s: s),
      SettingsTab(store: st, s: s, onChanged: refresh),
    ];
    return Directionality(
      textDirection: s.rtl ? TextDirection.rtl : TextDirection.ltr,
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _back();
        },
        child: Scaffold(
          appBar: AppBar(title: Text(s.t('app_name'))),
          body: SafeArea(child: pages[tab]),
          bottomNavigationBar: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const AdBar(),
              NavigationBar(
                selectedIndex: tab,
                onDestinationSelected: (v) {
                  setState(() => tab = v);
                  // A tab switch is a screen change, so it counts towards the
                  // interstitial cadence like any other navigation.
                  FullScreenAds.onNavigated();
                },
                destinations: [
                  NavigationDestination(
                    icon: const Icon(Icons.school),
                    label: s.t('tab_learn'),
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.quiz),
                    label: s.t('tab_practice'),
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.insights),
                    label: s.t('tab_stats'),
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.menu_book),
                    label: s.t('tab_info'),
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.settings),
                    label: s.t('tab_settings'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
