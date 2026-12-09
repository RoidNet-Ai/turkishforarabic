import '../core/ads/fullscreen_ads.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:material_ui/material_ui.dart';

import '../core/back.dart';
import '../core/data.dart';
import '../core/data_plus.dart';
import '../core/logic.dart';
import '../core/money.dart';
import '../core/store.dart';
import '../core/strings.dart';
import '../core/tts.dart';
import 'paywall_page.dart';
import 'verb_page.dart';
import 'widgets.dart';

class StudyTab extends StatefulWidget {
  const StudyTab({super.key, required this.store, required this.s});
  final Store store;
  final S s;
  @override
  State<StudyTab> createState() => _StudyTabState();
}

class _StudyTabState extends State<StudyTab> {
  int section = 0; // 0 sounds, 1 lessons, 2 dialogues, 3 words
  String? topic;
  Set<String> _adUnlocked = <String>{};

  static const _unlockDayKey = 'tfa_ad_unlock_day';
  static const _unlockKey = 'tfa_ad_unlock_lessons';

  String _today() {
    final n = DateTime.now();
    return '${n.year}-${n.month}-${n.day}';
  }

  Future<Set<String>> _loadAdUnlocked() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getString(_unlockDayKey) != _today()) return <String>{};
    return (prefs.getStringList(_unlockKey) ?? <String>[]).toSet();
  }

  Future<void> _saveAdUnlock(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final set = prefs.getString(_unlockDayKey) == _today()
        ? (prefs.getStringList(_unlockKey) ?? <String>[]).toSet()
        : <String>{};
    set.add(id);
    await prefs.setString(_unlockDayKey, _today());
    await prefs.setStringList(_unlockKey, set.toList());
  }

  @override
  void initState() {
    super.initState();
    BackGuard.add(_onBack);
    _loadAdUnlocked().then((u) {
      if (mounted) setState(() => _adUnlocked = u);
    });
  }

  /// Opt-in rewarded unlock of one locked lesson for the rest of the day.
  Future<void> _offerLessonUnlock(String lessonId) async {
    final s = widget.s;
    final choice = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(s.t('ad_unlock_title')),
        content: Text(s.t('ad_unlock_body')),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop('later'),
            child: Text(s.t('ad_later')),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop('pro'),
            child: Text(s.t('pro')),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop('ad'),
            child: Text(s.t('ad_watch')),
          ),
        ],
      ),
    );
    if (!mounted || choice == null || choice == 'later') return;
    if (choice == 'pro') {
      _paywall();
      return;
    }
    // Reward granted only on the SDK reward callback, never on show.
    var earned = false;
    final shown = await FullScreenAds.showRewarded(
      onEarned: () {
        earned = true;
        _saveAdUnlock(lessonId);
      },
    );
    if (!mounted) return;
    if (!shown || !earned) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(s.t('ad_not_ready'))),
      );
      return;
    }
    final u = await _loadAdUnlocked();
    if (mounted) setState(() => _adUnlocked = u);
  }

  /// Back from a section or topic returns to the first section.
  bool _onBack() {
    if (section == 0 && topic == null) return false;
    setState(() {
      section = 0;
      topic = null;
    });
    return true;
  }

  @override
  void dispose() {
    BackGuard.remove(_onBack);
    super.dispose();
  }

  S get s => widget.s;
  bool get ar => s.rtl;
  Pack get pack =>
      packs[widget.store.d('pack', 0).toInt().clamp(0, packs.length - 1)];

  Widget exTile(ThemeData theme, List<String> e) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Tr(e[0], style: theme.textTheme.titleMedium),
              ),
              Text(s.a(ar ? e[1] : e[2]), style: theme.textTheme.bodyMedium),
            ],
          ),
        ),
        SpeakButton(e[0]),
      ],
    ),
  );

  void _paywall() => showPaywallWithDiscount(context, widget.store, s);

  Widget _lockedCard(ThemeData theme, String title, String sub) => Card(
    child: ListTile(
      leading: CircleAvatar(
        backgroundColor: theme.colorScheme.onSurface.withValues(alpha: 0.08),
        child: const Icon(Icons.lock_outline),
      ),
      title: Text(title),
      subtitle: Text(sub),
      onTap: _paywall,
    ),
  );

  static const _secIcons = [
    Icons.record_voice_over_rounded,
    Icons.menu_book_rounded,
    Icons.forum_rounded,
    Icons.translate_rounded,
    Icons.chat_bubble_rounded,
  ];
  static const _secColors = [
    Color(0xFFAD1457),
    Color(0xFF2E7D6B),
    Color(0xFF3F6FD1),
    Color(0xFFB7791F),
    Color(0xFF7B4FB8),
  ];

  Widget _sectionTile(BuildContext context, int i) {
    final sel = section == i;
    final c = _secColors[i];
    return Material(
      color: sel
          ? c.withValues(alpha: 0.16)
          : Theme.of(context).colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(
          color: c.withValues(alpha: sel ? 0.9 : 0.2),
          width: sel ? 2 : 1,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () => setState(() => section = i),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 2),
          child: Column(
            children: [
              Icon(_secIcons[i], color: c),
              const SizedBox(height: 6),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  s.t('sec$i'),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 12.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _hero(BuildContext context, Pack p) {
    final total = p.lessons.length;
    var done = 0;
    int? next;
    for (var i = 0; i < total; i++) {
      if (widget.store.d('seen_${p.id}_$i', 0) > 0) {
        done++;
      } else {
        next ??= i;
      }
    }
    final frac = total == 0 ? 0.0 : done / total;
    final t = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF6B0F37), Color(0xFFAD1457), Color(0xFFD0457F)],
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              SizedBox(
                width: 88,
                height: 88,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox.expand(
                      child: CircularProgressIndicator(
                        value: frac,
                        strokeWidth: 9,
                        strokeCap: StrokeCap.round,
                        backgroundColor: Colors.white24,
                        color: const Color(0xFFFFC857),
                      ),
                    ),
                    Text(
                      '${(frac * 100).round()}%',
                      style: t.titleLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: Text(
                  s.f('hero_lessons', {'done': '$done', 'total': '$total'}),
                  style: t.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF8E1049),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              icon: const Icon(Icons.play_arrow_rounded, size: 26),
              label: Text(
                s.t('hero_continue'),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
              onPressed: () => setState(() => section = 1),
            ),
          ),
        ],
      ),
    );
  }

  String? phraseTopic;

  List<Widget> _phraseWidgets(ThemeData theme) {
    final out = <Widget>[
      Text(s.t('phrases_intro'), style: theme.textTheme.bodyMedium),
      const SizedBox(height: 8),
      Wrap(
        spacing: 8,
        runSpacing: 4,
        children: [
          for (var i = 0; i < phraseTopics.length; i++)
            ChoiceChip(
              avatar: (!Money.unlocked && i >= freePhraseTopics)
                  ? const Icon(Icons.lock_outline, size: 16)
                  : null,
              label: Text(s.t(phraseTopics[i])),
              selected: phraseTopic == phraseTopics[i],
              onSelected: (_) => setState(
                () => phraseTopic = phraseTopic == phraseTopics[i]
                    ? null
                    : phraseTopics[i],
              ),
            ),
        ],
      ),
      const SizedBox(height: 8),
    ];
    for (var ti = 0; ti < phraseTopics.length; ti++) {
      final tp = phraseTopics[ti];
      if (phraseTopic != null && phraseTopic != tp) continue;
      final list = [
        for (final ph in phrases)
          if (ph.topic == tp) ph,
      ];
      out.add(
        Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 4),
          child: Text(
            '${s.t(tp)} · ${s.f('n_phrases', {'n': '${list.length}'})}',
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      );
      if (!Money.unlocked && ti >= freePhraseTopics) {
        out.add(_lockedCard(theme, s.t(tp), s.t('pro_phr_locked')));
        continue;
      }
      for (final ph in list) {
        out.add(
          Card(
            child: ListTile(
              title: Align(
                alignment: Alignment.centerLeft,
                child: Tr(
                  ph.t,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
              ),
              subtitle: Text(s.a(ar ? ph.ar : ph.en)),
              trailing: SpeakButton(ph.t),
              onTap: () => Tts.speak(ph.t),
            ),
          ),
        );
      }
    }
    return out;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final p = pack;
    final children = <Widget>[
      if (packs.length > 1)
        Wrap(
          spacing: 8,
          children: [
            for (var i = 0; i < packs.length; i++)
              ChoiceChip(
                label: Text(ar ? packs[i].nameAr : packs[i].nameEn),
                selected: packs[i].id == p.id,
                onSelected: (_) async {
                  await widget.store.setD('pack', i.toDouble());
                  setState(() {});
                },
              ),
          ],
        ),
      TtsNotice(s: s),
      _hero(context, p),
      GoalCard(store: widget.store, s: s, day: today(DateTime.now())),
      const SizedBox(height: 12),
      Row(
        children: [
          for (var i = 0; i < 5; i++) ...[
            if (i > 0) const SizedBox(width: 6),
            Expanded(child: _sectionTile(context, i)),
          ],
        ],
      ),
      const SizedBox(height: 8),
    ];
    if (section == 0) {
      if (p.letters.isNotEmpty) {
        children.add(
          Text(s.t('sounds_intro'), style: theme.textTheme.bodyMedium),
        );
      } else {
        children.add(
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Text(
              s.t('sounds_intro'),
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
          ),
        );
      }
      for (final l in p.letters) {
        children.add(
          Card(
            child: l.lo.isEmpty
                ? ListTile(
                    title: Text(
                      ar && l.up.contains('|')
                          ? l.up.split('|')[1]
                          : l.up.split('|')[0],
                      style: theme.textTheme.titleMedium,
                    ),
                    subtitle: Text(
                      s.a('${ar ? l.ar : l.en}\n${ar ? l.exAr : l.exEn}'),
                    ),
                    isThreeLine: true,
                  )
                : ListTile(
                    leading: Text(
                      '${l.up}${l.lo}',
                      style: theme.textTheme.headlineSmall,
                      textDirection: TextDirection.ltr,
                    ),
                    title: Text(s.a(ar ? l.ar : l.en)),
                    subtitle: Text(s.a('${l.ex} · ${ar ? l.exAr : l.exEn}')),
                    trailing: SpeakButton(l.ex),
                    isThreeLine: true,
                    onTap: () => Tts.speak(l.ex),
                  ),
          ),
        );
      }
    } else if (section == 1) {
      children.add(
        Card(
          child: ListTile(
            leading: const CircleAvatar(child: Icon(Icons.table_chart_rounded)),
            title: Text(s.t('vt_open')),
            subtitle: Text(s.t('vt_open_sub')),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => VerbPage(store: widget.store, s: s),
              ),
            ),
          ),
        ),
      );
      for (var i = 0; i < p.lessons.length; i++) {
        final l = p.lessons[i];
        if (!Money.unlocked &&
            i >= Money.freeLessonsFor(p.id) &&
            !_adUnlocked.contains('${p.id}_$i')) {
          children.add(
            Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: theme.colorScheme.onSurface.withValues(
                    alpha: 0.08,
                  ),
                  child: const Icon(Icons.lock_outline),
                ),
                title: Text(s.a('${i + 1}. ${ar ? l.titleAr : l.titleEn}')),
                subtitle: Text(s.f('pro_locked', {'n': Money.freeLessonsFor(p.id) + 1})),
                onTap: () => _offerLessonUnlock('${p.id}_$i'),
              ),
            ),
          );
          continue;
        }
        children.add(
          Card(
            child: ExpansionTile(
              shape: const Border(),
              collapsedShape: const Border(),
              leading: CircleAvatar(
                backgroundColor: widget.store.d('seen_${p.id}_$i', 0) > 0
                    ? Pal.ok(context).withValues(alpha: 0.18)
                    : theme.colorScheme.primary.withValues(alpha: 0.12),
                foregroundColor: widget.store.d('seen_${p.id}_$i', 0) > 0
                    ? Pal.ok(context)
                    : theme.colorScheme.primary,
                child: widget.store.d('seen_${p.id}_$i', 0) > 0
                    ? const Icon(Icons.check_rounded)
                    : Text(
                        '${i + 1}',
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
              ),
              onExpansionChanged: (open) async {
                if (open && widget.store.d('seen_${p.id}_$i', 0) == 0) {
                  await widget.store.setD('seen_${p.id}_$i', 1);
                  await widget.store.addActivity(today(DateTime.now()), 2);
                  if (mounted) setState(() {});
                }
              },
              title: Text(
                s.a(ar ? l.titleAr : l.titleEn),
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              expandedCrossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final t in (ar ? l.ar : l.en))
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Text(s.a(t)),
                  ),
                const Divider(),
                for (final e in l.ex) exTile(theme, e),
              ],
            ),
          ),
        );
      }
    } else if (section == 2) {
      for (var di = 0; di < p.dialogues.length; di++) {
        final d = p.dialogues[di];
        if (!Money.unlocked && di >= Money.freeDialoguesFor(p.id)) {
          children.add(
            _lockedCard(
              theme,
              s.a(ar ? d.titleAr : d.titleEn),
              s.t('pro_dlg_locked'),
            ),
          );
          continue;
        }
        children.add(
          Card(
            child: ExpansionTile(
              shape: const Border(),
              collapsedShape: const Border(),
              leading: const Icon(Icons.forum_rounded),
              title: Text(s.a(ar ? d.titleAr : d.titleEn)),
              childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              expandedCrossAxisAlignment: CrossAxisAlignment.start,
              children: [for (final e in d.lines) exTile(theme, e)],
            ),
          ),
        );
      }
    } else if (section == 3) {
      final topics = <String>[];
      for (final w in p.words) {
        if (!topics.contains(w.topic)) topics.add(w.topic);
      }
      children.add(
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            ChoiceChip(
              label: Text(s.t('all')),
              selected: topic == null,
              onSelected: (_) => setState(() => topic = null),
            ),
            for (final t in topics)
              ChoiceChip(
                label: Text(s.t('tp_$t')),
                selected: topic == t,
                onSelected: (_) => setState(() => topic = t),
              ),
          ],
        ),
      );
      final list = [
        for (final w in p.words)
          if (topic == null || w.topic == topic) w,
      ];
      children.add(
        Text(
          s.f('n_words', {'n': '${list.length}'}),
          style: theme.textTheme.bodySmall,
        ),
      );
      for (final w in list) {
        children.add(
          Card(
            child: ListTile(
              title: Align(
                alignment: Alignment.centerLeft,
                child: Tr(
                  w.t,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 17,
                  ),
                ),
              ),
              subtitle: Text(s.a(ar ? w.ar : w.en)),
              trailing: SpeakButton(w.t),
              onTap: () => Tts.speak(w.t),
            ),
          ),
        );
      }
    }
    if (section == 4) children.addAll(_phraseWidgets(theme));
    children.add(const SizedBox(height: 8));
    children.add(Text(s.t('own_note'), style: theme.textTheme.bodySmall));
    return ListView(padding: const EdgeInsets.all(16), children: children);
  }
}
