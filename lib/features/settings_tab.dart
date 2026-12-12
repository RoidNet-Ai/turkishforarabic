import 'dart:io' show Platform;

import 'package:material_ui/material_ui.dart';

import '../core/reminders/reminders.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'package:in_app_review/in_app_review.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/config/app_config.dart' as std;
import '../core/ads/fullscreen_ads.dart';
import 'ad_bar.dart';
import '../core/money.dart';
import '../core/store.dart';
import '../core/strings.dart';
import '../core/tts.dart';
import 'paywall_page.dart';
import 'widgets.dart';

class SettingsTab extends StatefulWidget {
  const SettingsTab({
    super.key,
    required this.store,
    required this.s,
    required this.onChanged,
  });
  final Store store;
  final S s;
  final VoidCallback onChanged;
  @override
  State<SettingsTab> createState() => _SettingsTabState();
}

class _SettingsTabState extends State<SettingsTab> {
  String _version = '';
  @override
  void initState() {
    super.initState();
    PackageInfo.fromPlatform().then((p) {
      if (mounted) setState(() => _version = p.version);
    });
  }

  S get s => widget.s;
  Store get store => widget.store;

  Widget _h(String k) => Padding(
    padding: const EdgeInsets.fromLTRB(0, 20, 0, 8),
    child: Text(
      s.t(k),
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w800,
        color: Theme.of(context).colorScheme.primary,
      ),
    ),
  );

  Future<void> _open(String url) async {
    try {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } catch (_) {}
  }

  Future<void> _rate() async {
    try {
      final r = InAppReview.instance;
      if (await r.isAvailable()) {
        await r.requestReview();
        return;
      }
    } catch (_) {}
    await _open(Platform.isIOS ? std.AppConfig.appStoreUrl : std.AppConfig.playStoreUrl);
  }

  Future<void> _feedback() => _open(
    'mailto:${std.AppConfig.supportEmail}?subject='
    '${Uri.encodeComponent('${std.AppConfig.appNameEn} feedback')}',
  );

  Rect _shareOrigin() {
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return const Rect.fromLTWH(0, 0, 1, 1);
    return box.localToGlobal(Offset.zero) & box.size;
  }

  Future<void> _share() async {
    try {
      await Share.share(
        '${s.t('app_name')}\n${Platform.isIOS ? std.AppConfig.appStoreUrl : std.AppConfig.playStoreUrl}',
        sharePositionOrigin: _shareOrigin(),
      );
    } catch (_) {}
  }

  Widget _tile(IconData i, String k, VoidCallback on) => Card(
    child: ListTile(
      leading: Icon(i),
      title: Text(s.t(k)),
      trailing: const Icon(Icons.chevron_right),
      onTap: on,
    ),
  );

  /// Hidden behind a long press on the version: what the ads SDK is doing and
  /// which unit ids this build carries, so a tester can screenshot the real
  /// reason instead of guessing between "not wired" and "no fill".
  void _adsDiagnostics() {
    final ids = <String, String>{
      'Banner': Money.bannerUnitId,
      'Interstitial': Money.interstitialUnitId,
      'App open': Money.appOpenUnitId,
      'Rewarded': Money.rewardedUnitId,
      'Native': Money.nativeUnitId,
    };
    final lines = <String>[
      '${s.t('ad_diag_sdk')}: ${s.t(Money.adsReady.value ? 'yes' : 'no')}',
      for (final e in ids.entries)
        '${e.key}: ${e.value.isEmpty ? s.t('not_set') : e.value}',
      '${s.t('ad_diag_error')}: ${FullScreenAds.lastError.value ?? s.t('none')}',
      'Interstitial ${s.t('ad_diag_last')}: '
          '${FullScreenAds.lastInterstitial.value ?? s.t('none')}',
      'App open ${s.t('ad_diag_last')}: '
          '${FullScreenAds.lastAppOpen.value ?? s.t('none')}',
      'Banner ${s.t('ad_diag_last')}: '
          '${AdBar.lastBanner.value ?? s.t('none')}',
      'Billing ${s.t('ad_diag_last')}: '
          '${Money.lastStore.value ?? s.t('none')}',
    ];
    showDialog<void>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(s.t('ad_diag')),
        content: SingleChildScrollView(
          child: SelectableText(
            lines.join('\n'),
            textDirection: TextDirection.ltr,
            style: const TextStyle(fontSize: 12.5, height: 1.5),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c),
            child: Text(s.t('close')),
          ),
        ],
      ),
    );
  }

  Future<void> _reset() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => Directionality(
        textDirection: s.rtl ? TextDirection.rtl : TextDirection.ltr,
        child: AlertDialog(
          content: Text(s.t('reset_confirm')),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(c, false),
              child: Text(s.t('cancel')),
            ),
            TextButton(
              onPressed: () => Navigator.pop(c, true),
              child: Text(s.t('erase')),
            ),
          ],
        ),
      ),
    );
    if (ok != true) return;
    await store.resetProgress();
    widget.onChanged();
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(s.t('reset_done'))));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ValueListenableBuilder<bool>(
          valueListenable: Money.pro,
          builder: (_, pro, _) => Card(
            child: ListTile(
              leading: Icon(
                pro ? Icons.verified_rounded : Icons.workspace_premium_rounded,
                color: pro ? Pal.ok(context) : theme.colorScheme.primary,
              ),
              title: Text(pro ? s.t('set_pro_on') : s.t('set_pro_go')),
              trailing: pro ? null : const Icon(Icons.chevron_right),
              onTap: pro || !Money.available
                  ? null
                  : () => showPaywallWithDiscount(context, store, s),
            ),
          ),
        ),
        if (Money.available)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton(
              onPressed: () async {
                final ok = await Money.restore(store);
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(s.t(ok ? 'pro_restored' : 'pro_none')),
                  ),
                );
              },
              child: Text(s.t('pro_restore')),
            ),
          ),
        _h('language'),
        Wrap(
          spacing: 8,
          children: [
            for (final l in kLocales)
              ChoiceChip(
                label: Text(localeNames[l]!),
                selected: store.locale == l,
                onSelected: (_) async {
                  await store.setLocale(l);
                  widget.onChanged();
                },
              ),
          ],
        ),
        _h('set_reminder'),
        _ReminderTile(store: store, s: s),
        _h('set_appearance'),
        // Wrap chips, not a SegmentedButton: the Arabic 'system' label is
        // two words and broke across lines inside a fixed third-width
        // segment (worse at large text sizes). Chips size to their label
        // and wrap, like the language picker above.
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            for (final m in const ['system', 'light', 'dark'])
              ChoiceChip(
                label: Text(s.t('theme_$m')),
                selected: store.themeMode == m,
                onSelected: (_) async {
                  await store.setThemeMode(m);
                  widget.onChanged();
                },
              ),
          ],
        ),
        const SizedBox(height: 12),
        Text(s.t('text_size')),
        Row(
          children: [
            const Text('A', style: TextStyle(fontSize: 13)),
            Expanded(
              child: Slider(
                value: store.textScale,
                min: 0.85,
                max: 1.4,
                divisions: 11,
                onChanged: (v) async {
                  await store.setTextScale(v);
                  widget.onChanged();
                },
              ),
            ),
            const Text('A', style: TextStyle(fontSize: 24)),
          ],
        ),
        _h('set_audio'),
        Text(s.t('speech_speed')),
        Row(
          children: [
            Text(s.t('speech_slow'), style: theme.textTheme.bodySmall),
            Expanded(
              child: Slider(
                value: store.speechRate,
                min: 0.2,
                max: 0.7,
                divisions: 10,
                onChanged: (v) async {
                  Tts.rate = v;
                  await store.setSpeechRate(v);
                  setState(() {});
                },
              ),
            ),
            Text(s.t('speech_fast'), style: theme.textTheme.bodySmall),
          ],
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(s.t('speech_auto')),
          value: store.autoSpeak,
          onChanged: (v) async {
            await store.setAutoSpeak(v);
            setState(() {});
          },
        ),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: OutlinedButton.icon(
            onPressed: () {
              Tts.rate = store.speechRate;
              Tts.speak('Merhaba! Türkçe öğreniyorum.');
            },
            icon: const Icon(Icons.volume_up_rounded),
            label: Text(s.t('speech_test')),
          ),
        ),
        _h('set_study'),
        Text(s.t('goal_q')),
        const SizedBox(height: 6),
        Wrap(
          spacing: 8,
          children: [
            for (final g in const [5, 10, 20, 30])
              ChoiceChip(
                label: Text('$g'),
                selected: store.dailyGoal == g,
                onSelected: (_) async {
                  await store.setDailyGoal(g);
                  widget.onChanged();
                },
              ),
          ],
        ),
        const SizedBox(height: 14),
        Text(s.t('roundn')),
        const SizedBox(height: 6),
        Wrap(
          spacing: 8,
          children: [
            for (final n in const [5, 10, 15, 20, 30])
              ChoiceChip(
                label: Text('$n'),
                selected: store.d('roundn', 10).toInt() == n,
                onSelected: (_) async {
                  await store.setD('roundn', n.toDouble());
                  setState(() {});
                },
              ),
          ],
        ),
        const SizedBox(height: 8),
        Text(s.t('defaults_note'), style: theme.textTheme.bodySmall),
        _h('set_data'),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: OutlinedButton.icon(
            onPressed: _reset,
            icon: const Icon(Icons.delete_outline_rounded),
            label: Text(s.t('set_reset')),
          ),
        ),
        _h('set_help'),
        _tile(Icons.star_rate_rounded, 'rate_app', _rate),
        _tile(Icons.feedback_outlined, 'feedback', _feedback),
        _tile(Icons.share_rounded, 'share_app', _share),
        _tile(
          Icons.apps_rounded,
          'our_apps',
          () => _open(std.AppConfig.ourAppsUrl),
        ),
        _tile(
          Icons.campaign_rounded,
          'our_channel',
          () => _open(std.AppConfig.whatsappChannelUrl),
        ),
        _h('set_contact'),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  std.AppConfig.developerName,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(s.t('contact_sub'), style: theme.textTheme.bodySmall),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  children: [
                    FilledButton.icon(
                      onPressed: () =>
                          _open(std.AppConfig.getWhatsappUrl(store.locale)),
                      icon: const Icon(Icons.chat_rounded),
                      label: Text(s.t('whatsapp')),
                    ),
                    OutlinedButton.icon(
                      onPressed: () => _open(std.AppConfig.roidnetUrl),
                      icon: const Icon(Icons.language_rounded),
                      label: Text(s.t('website')),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        _h('privacy'),
        Text(s.t('privacy_note')),
        LegalLinks(s: s),
        _h('set_about'),
        Text(s.t('disclaimer'), style: theme.textTheme.bodySmall),
        const SizedBox(height: 8),
        GestureDetector(
          onLongPress: _adsDiagnostics,
          child: Text(
            s.f('version', {'v': _version}),
            style: theme.textTheme.bodySmall,
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}

class _ReminderTile extends StatefulWidget {
  const _ReminderTile({required this.store, required this.s});
  final Store store;
  final S s;
  @override
  State<_ReminderTile> createState() => _ReminderTileState();
}

class _ReminderTileState extends State<_ReminderTile> {
  SharedPreferences get _p => widget.store.prefs;

  Future<void> _toggle(bool on) async {
    final s = widget.s;
    if (on) {
      final ok = await Reminders.enable(
        _p,
        Reminders.minutes(_p),
        title: s.t('rem_title'),
        body: s.t('rem_body'),
      );
      if (!ok && mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(s.t('rem_denied'))));
      }
    } else {
      await Reminders.disable(_p);
    }
    if (mounted) setState(() {});
  }

  Future<void> _pick() async {
    final m = Reminders.minutes(_p);
    final t = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: m ~/ 60, minute: m % 60),
    );
    if (t == null) return;
    final mins = t.hour * 60 + t.minute;
    await _p.setInt('reminder_minutes', mins);
    if (Reminders.isOn(_p)) {
      await Reminders.enable(
        _p,
        mins,
        title: widget.s.t('rem_title'),
        body: widget.s.t('rem_body'),
      );
    }
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final on = Reminders.isOn(_p);
    final m = Reminders.minutes(_p);
    final time = TimeOfDay(hour: m ~/ 60, minute: m % 60).format(context);
    return Card(
      child: Column(
        children: [
          SwitchListTile(
            secondary: const Icon(Icons.notifications_active_outlined),
            title: Text(widget.s.t('rem_daily')),
            value: on,
            onChanged: _toggle,
          ),
          ListTile(
            leading: const Icon(Icons.schedule_rounded),
            title: Text(widget.s.t('rem_time')),
            trailing: Text(time, textDirection: TextDirection.ltr),
            onTap: _pick,
          ),
        ],
      ),
    );
  }
}
