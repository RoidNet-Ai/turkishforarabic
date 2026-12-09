import 'package:material_ui/material_ui.dart';

import '../core/back.dart';
import '../core/money.dart';
import '../core/store.dart';
import '../core/strings.dart';
import 'home_page.dart';
import 'paywall_page.dart';

/// First launch: three intro screens, a goal choice, then the paywall.
/// Closing the paywall opens the app (and the one-time discount if it exists).
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key, required this.store});
  final Store store;
  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final _c = PageController();
  int _i = 0;
  final _exit = DoubleBackExit();
  Store get st => widget.store;
  S get s => S(st.locale);

  static const _icons = [
    Icons.translate_rounded,
    Icons.volume_up_rounded,
    Icons.flag_rounded,
  ];

  @override
  void dispose() {
    _c.dispose();
    _exit.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    final nav = Navigator.of(context);
    try {
      await st.setOnboarded();
    } catch (e) {
      debugPrint('onboarding flag: $e');
    }
    if (!mounted) return;
    // Leave onboarding for good BEFORE anything else happens. The paywall and
    // the one-time discount open on top of the app and are never awaited, so
    // no store call can strand this button. Awaiting that flow was the dead
    // end: the discount step waits on the store.
    nav.pushReplacement(
      MaterialPageRoute<void>(builder: (_) => HomePage(store: st)),
    );
    if (Money.available && !Money.pro.value) {
      showPaywallWithDiscountOn(nav, st, s);
    }
  }

  void _next() {
    if (_i < 2) {
      _c.nextPage(
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeOut,
      );
    } else {
      _finish();
    }
  }

  Widget _page(ThemeData t, int i) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 28),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 140,
          height: 140,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF6B0F37), Color(0xFFD0457F)],
            ),
          ),
          child: Icon(_icons[i], size: 68, color: Colors.white),
        ),
        const SizedBox(height: 32),
        Text(
          s.t('ob${i + 1}_t'),
          textAlign: TextAlign.center,
          style: t.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          s.t('ob${i + 1}_b'),
          textAlign: TextAlign.center,
          style: t.textTheme.bodyLarge,
        ),
        if (i == 2) ...[
          const SizedBox(height: 24),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: [
              for (final g in const [5, 10, 20])
                ChoiceChip(
                  label: Text(s.t('goal_$g')),
                  selected: st.dailyGoal == g,
                  onSelected: (_) async {
                    await st.setDailyGoal(g);
                    setState(() {});
                  },
                ),
            ],
          ),
        ],
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Directionality(
      textDirection: s.rtl ? TextDirection.rtl : TextDirection.ltr,
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (didPop) return;
          if (_i > 0) {
            _c.previousPage(
              duration: const Duration(milliseconds: 280),
              curve: Curves.easeOut,
            );
          } else {
            _exit.press(context, s.t('back_again'));
          }
        },
        child: Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (final l in kLocales)
                        TextButton(
                          onPressed: () async {
                            await st.setLocale(l);
                            setState(() {});
                          },
                          child: Text(
                            localeNames[l]!,
                            style: TextStyle(
                              fontWeight: st.locale == l
                                  ? FontWeight.w800
                                  : FontWeight.w400,
                            ),
                          ),
                        ),
                      TextButton(
                        onPressed: _finish,
                        child: Text(s.t('ob_skip')),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: PageView(
                    controller: _c,
                    onPageChanged: (v) => setState(() => _i = v),
                    children: [for (var i = 0; i < 3; i++) _page(t, i)],
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (var i = 0; i < 3; i++)
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.all(4),
                        width: i == _i ? 24 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: i == _i
                              ? t.colorScheme.primary
                              : t.colorScheme.outlineVariant,
                        ),
                      ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
                  child: SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: FilledButton(
                      onPressed: _next,
                      style: FilledButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      child: Text(
                        _i < 2 ? s.t('ob_next') : s.t('ob_start'),
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
