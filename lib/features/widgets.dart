import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/config/app_config.dart' as std;
import '../core/store.dart';
import '../core/strings.dart';
import '../core/tts.dart';

/// Feedback colours with at least 4.5:1 contrast on the page and card
/// backgrounds in both themes (checked in test/contrast_test.dart).
class Pal {
  Pal._();
  static const okLight = Color(0xFF1B6B3A);
  static const okDark = Color(0xFF7BD389);
  static const badLight = Color(0xFFB3261E);
  static const badDark = Color(0xFFFFB4AB);
  static bool _dark(BuildContext c) =>
      Theme.of(c).brightness == Brightness.dark;
  static Color ok(BuildContext c) => _dark(c) ? okDark : okLight;
  static Color bad(BuildContext c) => _dark(c) ? badDark : badLight;
}

/// Privacy Policy and Terms of Use links.
class LegalLinks extends StatelessWidget {
  const LegalLinks({super.key, required this.s});
  final S s;

  Future<void> _open(String url) async {
    try {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) => Wrap(
    alignment: WrapAlignment.center,
    children: [
      TextButton(
        onPressed: () => _open(std.AppConfig.privacyPolicyUrl),
        child: Text(s.t('privacy_link')),
      ),
      TextButton(
        onPressed: () => _open(std.AppConfig.termsOfUseUrl),
        child: Text(s.t('terms_link')),
      ),
    ],
  );
}

/// Speaker button that reads [text] aloud in Turkish.
class SpeakButton extends StatelessWidget {
  const SpeakButton(this.text, {super.key, this.size = 24, this.color});
  final String text;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    // The tooltip is UI text like any other: it comes from the string tables,
    // never a literal, so it reads in the language the app is set to.
    final s = S(Localizations.localeOf(context).languageCode);
    return IconButton(
      tooltip: s.t('speak'),
      iconSize: size,
      color: color ?? Theme.of(context).colorScheme.primary,
      icon: const Icon(Icons.volume_up_rounded),
      onPressed: () => Tts.speak(text),
    );
  }
}

/// A line of Turkish: always left-to-right, in every UI language.
class Tr extends StatelessWidget {
  const Tr(this.text, {super.key, this.style, this.align});
  final String text;
  final TextStyle? style;
  final TextAlign? align;
  @override
  Widget build(BuildContext context) => Text(
    text,
    style: style,
    textAlign: align,
    textDirection: TextDirection.ltr,
  );
}

/// Banner shown when no Turkish voice is installed on the phone.
class TtsNotice extends StatelessWidget {
  const TtsNotice({super.key, required this.s});
  final S s;
  @override
  Widget build(BuildContext context) => ValueListenableBuilder<bool>(
    valueListenable: Tts.missing,
    builder: (_, m, _) => m
        ? Card(
            color: Theme.of(context).colorScheme.errorContainer,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Text(s.t('tts_missing')),
            ),
          )
        : const SizedBox.shrink(),
  );
}

/// Progress towards today's goal and the streak.
class GoalCard extends StatelessWidget {
  const GoalCard({
    super.key,
    required this.store,
    required this.s,
    required this.day,
  });
  final Store store;
  final S s;
  final int day;
  @override
  Widget build(BuildContext context) {
    final n = store.activity(day);
    final g = store.dailyGoal;
    final st = store.streak(day);
    final done = n >= g;
    final t = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.local_fire_department_rounded,
                  color: st > 0 ? const Color(0xFFEF6C00) : Colors.grey,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    st > 0
                        ? s.f('streak_days', {'n': '$st'})
                        : s.t('streak_none'),
                    style: t.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                  ),
                ),
                Text(s.f('goal_today', {'n': '${n > g ? g : n}', 'g': '$g'})),
              ],
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: (n / g).clamp(0.0, 1.0),
                minHeight: 8,
                color: done ? Pal.ok(context) : null,
              ),
            ),
            if (done) ...[
              const SizedBox(height: 8),
              Text(
                s.t('goal_reached'),
                style: t.bodySmall?.copyWith(color: Pal.ok(context)),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
