import '../core/ads/fullscreen_ads.dart';
import 'package:clock/clock.dart';
import 'package:material_ui/material_ui.dart';

import '../core/back.dart';
import '../core/bidi.dart';
import '../core/data.dart';
import '../core/logic.dart';
import '../core/ad_unlocks.dart';
import '../core/money.dart';
import '../core/store.dart';
import '../core/strings.dart';
import '../core/theme.dart';
import '../core/tts.dart';
import 'listening_page.dart';
import 'paywall_page.dart';
import 'reading_page.dart';
import 'verb_page.dart';
import 'widgets.dart';

/// The learning side of the app: the alphabet, the lessons of the chosen
/// course, reading, listening, dialogues, phrases and the word list.
class StudyTab extends StatefulWidget {
  const StudyTab({super.key, required this.store, required this.s});
  final Store store;
  final S s;
  @override
  State<StudyTab> createState() => _StudyTabState();
}

class _StudyTabState extends State<StudyTab> {
  int section = 0;
  String? topic;
  String? phraseTopic;
  /// Items opened today by opt-in rewarded videos, keyed per section: one
  /// video opens one lesson, dialogue or phrase topic, and they stack.
  Map<String, int> _adUnlocked = <String, int>{};

  static const _sections = 7;

  static const _phrasesUnit = 'phrases';
  static String _lessonsUnit(Pack p) => '${p.id}:lessons';
  static String _dialoguesUnit(Pack p) => '${p.id}:dialogues';

  int _extra(String unit) => _adUnlocked[unit] ?? 0;

  int get _phraseTopicCount =>
      <String>{for (final ph in phrases) ph.topic}.length;

  /// Lessons free in [p] right now: 35% of the pack, capped at 100, plus the
  /// lessons opened today by videos.
  int _freeLessons(Pack p) =>
      (Money.freeFor(p.lessons.length) + _extra(_lessonsUnit(p)))
          .clamp(0, p.lessons.length);

  /// Dialogues free in [p]: the same rule plus the dialogues opened today.
  int _freeDialogues(Pack p) =>
      (Money.freeFor(p.dialogues.length) + _extra(_dialoguesUnit(p)))
          .clamp(0, p.dialogues.length);

  /// Phrase topics free: the same rule plus the topics opened today.
  int get _freePhraseTopics =>
      (Money.freeFor(_phraseTopicCount) + _extra(_phrasesUnit))
          .clamp(0, _phraseTopicCount);

  @override
  void initState() {
    super.initState();
    BackGuard.add(_onBack);
    AdUnlocks.load(<String>[
      for (final p in packs) ...[_lessonsUnit(p), _dialoguesUnit(p)],
      _phrasesUnit,
    ]).then((u) {
      if (mounted) setState(() => _adUnlocked = u);
    });
  }

  Future<void> _reloadUnlocks() async {
    final u = await AdUnlocks.load(<String>[
      for (final p in packs) ...[_lessonsUnit(p), _dialoguesUnit(p)],
      _phrasesUnit,
    ]);
    if (mounted) setState(() => _adUnlocked = u);
  }

  /// Opt-in rewarded unlock: one video opens one more item of [unit] for the
  /// rest of the day, and every video stacks.
  Future<void> _offerAdUnlock(String unit, int cap, String noun) async {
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
    // No ad when the day's three videos are used or only the last paid item is
    // left: the user would watch an ad and get nothing.
    if (await AdUnlocks.grantsLeft(unit) <= 0 ||
        AdUnlocks.roomFor(cap, await AdUnlocks.of(unit)) <= 0) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(s.t('ad_bonus_used'))),
      );
      return;
    }
    // Reward granted only on the SDK reward callback, never on show.
    var earned = false;
    final shown = await FullScreenAds.showRewarded(
      onEarned: () {
        earned = true;
      },
    );
    if (!mounted) return;
    if (!shown || !earned) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(s.t('ad_not_ready'))),
      );
      return;
    }
    final granted = await AdUnlocks.grant(unit, cap);
    await _reloadUnlocks();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(granted > 0
          ? s.f('ad_unlocked_item', {'n': granted})
          : s.t('ad_unlocked_section')),
    ));
  }

  /// Back from a section or topic returns to the first section.
  bool _onBack() {
    if (section == 0 && topic == null && phraseTopic == null) return false;
    setState(() {
      section = 0;
      topic = null;
      phraseTopic = null;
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

  void _paywall() => showPaywallWithDiscount(context, widget.store, s);

  void _open(Widget page) => Navigator.of(
    context,
  ).push(MaterialPageRoute<void>(builder: (_) => page));

  /// A Turkish line with its meaning under it, and the speaker.
  Widget exTile(ThemeData theme, List<String> e) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Tr(
                e[0],
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              Text(s.a(ar ? e[1] : e[2]), style: theme.textTheme.bodyMedium),
            ],
          ),
        ),
        SpeakButton(e[0]),
      ],
    ),
  );

  Widget _lockedCard(
    ThemeData theme,
    String title,
    String sub, {
    VoidCallback? watch,
    String? watchLabel,
  }) => Card(
    child: ListTile(
      leading: CircleAvatar(
        backgroundColor: theme.colorScheme.onSurface.withValues(alpha: 0.08),
        child: const Icon(Icons.lock_outline),
      ),
      title: Text(title),
      subtitle: Text(sub),
      trailing: watch == null
          ? null
          : TextButton.icon(
              onPressed: watch,
              icon: const Icon(Icons.play_circle_outline_rounded, size: 18),
              label: Text(watchLabel ?? '+${AdUnlocks.perItem}'),
            ),
      onTap: _paywall,
    ),
  );

  static const _secIcons = [
    Icons.record_voice_over_rounded,
    Icons.menu_book_rounded,
    Icons.article_rounded,
    Icons.headphones_rounded,
    Icons.forum_rounded,
    Icons.chat_bubble_rounded,
    Icons.translate_rounded,
  ];
  static const _secColors = [
    Color(0xFFAD1457),
    Color(0xFF2E7D6B),
    Color(0xFF3F6FD1),
    Color(0xFFB7791F),
    Color(0xFF7B4FB8),
    Color(0xFF00838F),
    Color(0xFF5E35B1),
  ];

  Widget _sectionTile(int i) {
    final sel = section == i;
    final c = _secColors[i];
    final theme = Theme.of(context);
    return Material(
      color: sel
          ? c.withValues(alpha: 0.16)
          : theme.colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(
          color: c.withValues(alpha: sel ? 0.9 : 0.22),
          width: sel ? 2 : 1,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () {
          setState(() => section = i);
          // A section swap is a screen change, so it counts towards the
          // interstitial cadence like a route push or a tab switch.
          FullScreenAds.onNavigated();
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 2),
          child: Column(
            children: [
              Icon(_secIcons[i], color: c, size: 22),
              const SizedBox(height: 5),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  s.t('sec$i'),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 11.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionGrid() => Column(
    children: [
      for (var r = 0; r < 2; r++) ...[
        if (r > 0) const SizedBox(height: 8),
        Row(
          children: [
            for (var c = 0; c < 4; c++) ...[
              if (c > 0) const SizedBox(width: 7),
              Expanded(
                child: r * 4 + c < _sections
                    ? _sectionTile(r * 4 + c)
                    : const SizedBox(height: 0),
              ),
            ],
          ],
        ),
      ],
    ],
  );

  Widget _hero(Pack p) {
    final total = p.lessons.length;
    var done = 0;
    for (var i = 0; i < total; i++) {
      if (widget.store.d('seen_${p.id}_$i', 0) > 0) done++;
    }
    final frac = total == 0 ? 0.0 : done / total;
    final t = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: AppTheme.heroGradient,
      ),
      child: Column(
        children: [
          Row(
            children: [
              SizedBox(
                width: 84,
                height: 84,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox.expand(
                      child: CircularProgressIndicator(
                        value: frac,
                        strokeWidth: 9,
                        strokeCap: StrokeCap.round,
                        backgroundColor: Colors.white24,
                        color: AppTheme.gold,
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.f('hero_lessons', {'done': '$done', 'total': '$total'}),
                      style: t.titleMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      s.t('hero_sub'),
                      style: t.bodySmall?.copyWith(color: Colors.white70),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 50,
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

  Widget _sub(ThemeData theme, String k) => Padding(
    padding: const EdgeInsets.fromLTRB(2, 14, 2, 6),
    child: Text(
      s.t(k),
      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
    ),
  );

  /// A rule table: Turkish forms on the left, what they mean on the right.
  Widget _ruleTable(ThemeData theme, List<List<String>> rows) => Container(
    margin: const EdgeInsets.only(top: 10, bottom: 4),
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    decoration: BoxDecoration(
      color: theme.colorScheme.primary.withValues(alpha: 0.07),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final row in rows)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Wrap(
              spacing: 12,
              runSpacing: 2,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                for (var i = 0; i < row.length; i++)
                  Text(
                    s.a(row[i]),
                    textDirection: i == 0 || row.length > 3
                        ? TextDirection.ltr
                        : null,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: i == 0 || row.length > 3
                          ? FontWeight.w700
                          : FontWeight.w400,
                    ),
                  ),
              ],
            ),
          ),
      ],
    ),
  );

  Widget _tip(ThemeData theme, String text) => Container(
    margin: const EdgeInsets.only(top: 10),
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: AppTheme.gold.withValues(alpha: 0.18),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.lightbulb_outline_rounded, size: 20),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                s.t('watch_out'),
                style: theme.textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(s.a(text), style: theme.textTheme.bodyMedium),
            ],
          ),
        ),
      ],
    ),
  );

  List<Widget> _sounds(ThemeData theme, Pack p) {
    final out = <Widget>[
      Text(s.t('sounds_intro'), style: theme.textTheme.bodyMedium),
      _sub(theme, 'alphabet'),
    ];
    for (final l in p.letters) {
      final letter = l.lo.isEmpty ? l.up : '${l.up} ${l.lo}';
      out.add(
        Card(
          child: ListTile(
            leading: SizedBox(
              width: 44,
              child: Tr(
                letter,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            title: Text(s.a(ar ? l.ar : l.en)),
            subtitle: Text(s.a('${l.ex} · ${ar ? l.exAr : l.exEn}')),
            trailing: SpeakButton(l.ex),
            onTap: () => Tts.speak(l.ex),
          ),
        ),
      );
    }
    return out;
  }

  List<Widget> _lessons(ThemeData theme, Pack p) {
    final out = <Widget>[
      Card(
        child: ListTile(
          leading: const CircleAvatar(child: Icon(Icons.table_chart_rounded)),
          title: Text(s.t('vt_open')),
          subtitle: Text(s.t('vt_open_sub')),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => _open(VerbPage(store: widget.store, s: s)),
        ),
      ),
      Text(s.t('lessons_intro'), style: theme.textTheme.bodyMedium),
      if (!Money.unlocked)
        Padding(
          padding: const EdgeInsets.only(top: 4, bottom: 2),
          child: Row(
            children: [
              Icon(Icons.lock_outline, size: 16, color: theme.colorScheme.primary),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  s.f('free_line', {
                    'n': _freeLessons(p),
                    'm': p.lessons.length - _freeLessons(p),
                  }),
                  style: theme.textTheme.bodySmall,
                ),
              ),
              TextButton.icon(
                onPressed: () =>
                    _offerAdUnlock(_lessonsUnit(p), p.lessons.length, 'ders'),
                icon: const Icon(Icons.play_circle_outline_rounded, size: 18),
                label: Text(s.f('add_items', {'n': AdUnlocks.perItem})),
              ),
            ],
          ),
        ),
    ];
    var unit = -1;
    for (var i = 0; i < p.lessons.length; i++) {
      final l = p.lessons[i];
      if (l.unit != unit) {
        unit = l.unit;
        final inUnit = p.lessons.where((x) => x.unit == unit).length;
        out.add(
          Padding(
            padding: EdgeInsets.only(top: i == 0 ? 10 : 18, bottom: 4),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    s.f('unit_n', {'n': '$unit'}),
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 12,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    s.a(ar ? l.unitAr : l.unitEn),
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                Text(
                  s.f('n_lessons', {'n': '$inUnit'}),
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
        );
      }
      final locked = !Money.unlocked && i >= _freeLessons(p);
      if (locked) {
        out.add(
          Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: theme.colorScheme.onSurface.withValues(
                  alpha: 0.08,
                ),
                child: const Icon(Icons.lock_outline),
              ),
              title: Text(s.a('${i + 1}. ${ar ? l.titleAr : l.titleEn}')),
              subtitle: Text(
                s.f('pro_locked', {'n': _freeLessons(p) + 1}),
              ),
              trailing: TextButton.icon(
                onPressed: () =>
                    _offerAdUnlock(_lessonsUnit(p), p.lessons.length, 'ders'),
                icon: const Icon(Icons.play_circle_outline_rounded, size: 18),
                label: Text(s.f('add_items', {'n': AdUnlocks.perItem})),
              ),
              onTap: () =>
                  _offerAdUnlock(_lessonsUnit(p), p.lessons.length, 'ders'),
            ),
          ),
        );
        continue;
      }
      final seen = widget.store.d('seen_${p.id}_$i', 0) > 0;
      out.add(
        Card(
          child: ExpansionTile(
            shape: const Border(),
            collapsedShape: const Border(),
            tilePadding: const EdgeInsets.symmetric(horizontal: 14),
            leading: CircleAvatar(
              backgroundColor: seen
                  ? Pal.ok(context).withValues(alpha: 0.18)
                  : theme.colorScheme.primary.withValues(alpha: 0.12),
              foregroundColor: seen
                  ? Pal.ok(context)
                  : theme.colorScheme.primary,
              child: seen
                  ? const Icon(Icons.check_rounded)
                  : Text(
                      '${i + 1}',
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
            ),
            onExpansionChanged: (open) async {
              if (open && widget.store.d('seen_${p.id}_$i', 0) == 0) {
                await widget.store.setD('seen_${p.id}_$i', 1);
                await widget.store.addActivity(today(clock.now()), 2);
                if (mounted) setState(() {});
              }
            },
            title: Text(
              s.a(ar ? l.titleAr : l.titleEn),
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
            expandedCrossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // English mode shows English only: an item written for an
              // Arabic speaker is left out rather than shown half-translated.
              for (final t in (ar ? l.ar : l.en))
                if (ar || !hasArabicScript(t))
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(s.a(t), style: theme.textTheme.bodyMedium),
                  ),
              if (l.table.isNotEmpty) _ruleTable(theme, l.table),
              if (l.ex.isNotEmpty) ...[
                const SizedBox(height: 6),
                for (final e in l.ex) exTile(theme, e),
              ],
              if ((ar ? l.tipAr : l.tipEn).isNotEmpty &&
                  (ar || !hasArabicScript(l.tipEn)))
                _tip(theme, ar ? l.tipAr : l.tipEn),
            ],
          ),
        ),
      );
    }
    return out;
  }

  List<Widget> _reading(ThemeData theme) => [
    Text(s.t('reading_intro'), style: theme.textTheme.bodyMedium),
    _sub(theme, 'reading_texts'),
    for (final p in passages)
      Card(
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.12),
            foregroundColor: theme.colorScheme.primary,
            child: Text(
              'A${p.level}',
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
            ),
          ),
          title: Text(s.a(ar ? p.titleAr : p.titleEn)),
          subtitle: Text(
            s.f('reading_meta', {
              'n': '${p.lines.length}',
              'q': '${p.questions.length}',
            }),
          ),
          trailing: const Icon(Icons.chevron_right),
          onTap: () =>
              _open(PassagePage(passage: p, store: widget.store, s: s)),
        ),
      ),
  ];

  List<Widget> _listening(ThemeData theme) => [
    Text(s.t('listening_intro'), style: theme.textTheme.bodyMedium),
    _sub(theme, 'listening_title'),
    Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.12),
          foregroundColor: theme.colorScheme.primary,
          child: const Icon(Icons.headphones_rounded),
        ),
        title: Text(s.t('listening_start')),
        subtitle: Text(s.f('n_sentences', {'n': '${drills.length}'})),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => _open(ListeningPage(store: widget.store, s: s)),
      ),
    ),
  ];

  List<Widget> _dialogues(ThemeData theme, Pack p) {
    final out = <Widget>[
      Text(s.t('dialogues_intro'), style: theme.textTheme.bodyMedium),
    ];
    for (var di = 0; di < p.dialogues.length; di++) {
      final d = p.dialogues[di];
      if (!Money.unlocked && di >= _freeDialogues(p)) {
        out.add(
          _lockedCard(
            theme,
            s.a(ar ? d.titleAr : d.titleEn),
            s.t('pro_dlg_locked'),
            watch: () =>
                _offerAdUnlock(_dialoguesUnit(p), p.dialogues.length, 'diyalog'),
            watchLabel: s.f('add_items', {'n': AdUnlocks.perItem}),
          ),
        );
        continue;
      }
      out.add(
        Card(
          child: ExpansionTile(
            shape: const Border(),
            collapsedShape: const Border(),
            leading: const Icon(Icons.forum_rounded),
            title: Text(s.a(ar ? d.titleAr : d.titleEn)),
            childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            expandedCrossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if ((ar ? d.noteAr : d.noteEn).isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Text(
                    s.a(ar ? d.noteAr : d.noteEn),
                    style: theme.textTheme.bodySmall,
                  ),
                ),
              for (final e in d.lines) exTile(theme, e),
            ],
          ),
        ),
      );
    }
    return out;
  }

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
              avatar: (!Money.unlocked && i >= _freePhraseTopics)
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
      if (!Money.unlocked && ti >= _freePhraseTopics) {
        out.add(_lockedCard(
          theme,
          s.t(tp),
          s.t('pro_phr_locked'),
          watch: () =>
              _offerAdUnlock(_phrasesUnit, _phraseTopicCount, 'konu'),
          watchLabel: s.f('add_items', {'n': AdUnlocks.perItem}),
        ));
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

  List<Widget> _words(ThemeData theme, Pack p) {
    final topics = <String>[];
    for (final w in p.words) {
      if (!topics.contains(w.topic)) topics.add(w.topic);
    }
    final list = [
      for (final w in p.words)
        if (topic == null || w.topic == topic) w,
    ];
    return [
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
      const SizedBox(height: 6),
      Text(
        s.f('n_words', {'n': '${list.length}'}),
        style: theme.textTheme.bodySmall,
      ),
      for (final w in list)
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
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(s.a(ar ? w.ar : w.en)),
                if (w.ex.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 3),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Tr(
                          w.ex,
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        if (ar && w.exAr.isNotEmpty)
                          Text(
                            s.a(w.exAr),
                            style: theme.textTheme.bodySmall,
                          ),
                      ],
                    ),
                  ),
              ],
            ),
            trailing: SpeakButton(w.ex.isEmpty ? w.t : w.ex),
            onTap: () => Tts.speak(w.ex.isEmpty ? w.t : w.ex),
          ),
        ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final p = pack;
    final body = switch (section) {
      0 => _sounds(theme, p),
      1 => _lessons(theme, p),
      2 => _reading(theme),
      3 => _listening(theme),
      4 => _dialogues(theme, p),
      5 => _phraseWidgets(theme),
      _ => _words(theme, p),
    };
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (packs.length > 1)
          Wrap(
            spacing: 8,
            children: [
              for (var i = 0; i < packs.length; i++)
                ChoiceChip(
                  label: Text(ar
                        ? packs[i].nameAr
                        : s.code == 'tr'
                            ? packs[i].nameTr
                            : packs[i].nameEn),
                  selected: packs[i].id == p.id,
                  onSelected: (_) async {
                    await widget.store.setD('pack', i.toDouble());
                    setState(() {
                      topic = null;
                      phraseTopic = null;
                    });
                  },
                ),
            ],
          ),
        TtsNotice(s: s),
        _hero(p),
        GoalCard(store: widget.store, s: s, day: today(clock.now())),
        const SizedBox(height: 12),
        _sectionGrid(),
        const SizedBox(height: 10),
        ...body,
        const SizedBox(height: 8),
        Text(s.t('own_note'), style: theme.textTheme.bodySmall),
      ],
    );
  }
}
