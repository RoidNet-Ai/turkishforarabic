import 'dart:math';

import 'package:clock/clock.dart';
import 'package:material_ui/material_ui.dart';

import '../core/ad_unlocks.dart';
import '../core/back.dart';
import '../core/data.dart';
import '../core/logic.dart';
import '../core/ads/fullscreen_ads.dart';
import '../core/money.dart';
import '../core/store.dart';
import '../core/strings.dart';
import '../core/tts.dart';
import 'flashcard_page.dart';
import 'listening_page.dart';
import 'paywall_page.dart';
import 'reading_page.dart';
import 'widgets.dart';
import '../core/rng.dart';

class _Q {
  _Q(this.item, this.skill, this.opts);
  final int item, skill;
  final List<int> opts;
}

const _modeIcons = [
  Icons.translate_rounded,
  Icons.swap_horiz_rounded,
  Icons.keyboard_rounded,
  Icons.spellcheck_rounded,
  Icons.style_rounded,
  Icons.assignment_turned_in_rounded,
  Icons.article_rounded,
  Icons.headphones_rounded,
];
const _modeColors = [
  Color(0xFFAD1457),
  Color(0xFF00838F),
  Color(0xFFEF6C00),
  Color(0xFF5E35B1),
  Color(0xFF2E7D6B),
  Color(0xFF1565C0),
  Color(0xFF3F6FD1),
  Color(0xFFB7791F),
];

/// Modes 2 (typing) and 3 (grammar quiz) are Pro.
bool _modeLocked(int k) => !Money.unlocked && (k == 2 || k == 3 || k == 5);

class PracticeTab extends StatefulWidget {
  const PracticeTab({super.key, required this.store, required this.s});
  final Store store;
  final S s;
  @override
  State<PracticeTab> createState() => _PracticeTabState();
}

class _PracticeTabState extends State<PracticeTab> {
  Store get st => widget.store;
  S get s => widget.s;
  bool get ar => s.rtl;
  Pack get pack => packs[st.d('pack', 0).toInt().clamp(0, packs.length - 1)];
  final rnd = rng();
  final typed = TextEditingController();

  /// Questions opened today by opt-in rewarded videos. One video is worth
  /// [AdUnlocks.perQuestions] questions, and videos stack.
  int _extra = 0;

  String get _questionsUnit => '${pack.id}:questions';

  String? topic;
  int skill = 0;
  List<_Q> qs = [];
  int qi = 0, right = 0;
  bool answered = false, lastOk = false;
  String? picked;
  bool mock = false;
  final wrongQs = <_Q>[];

  @override
  void initState() {
    super.initState();
    BackGuard.add(_onBack);
    AdUnlocks.of(_questionsUnit).then((n) {
      if (mounted) setState(() => _extra = n);
    });
  }

  /// Back inside a round (or its result) returns to the mode list.
  bool _onBack() {
    if (qs.isEmpty) return false;
    FullScreenAds.inQuiz = false;
    setState(() {
      qs = [];
      qi = 0;
      answered = false;
      picked = null;
      mock = false;
      wrongQs.clear();
    });
    return true;
  }

  @override
  void dispose() {
    BackGuard.remove(_onBack);
    typed.dispose();
    super.dispose();
  }

  String mean(Word w) => ar ? w.ar : w.en;
  String tr(Word w) => w.t;

  void startMock() {
    FullScreenAds.inQuiz = true;
    final p = pack;
    List<int> sample(int n, int len) =>
        ([for (var i = 0; i < len; i++) i]..shuffle(rnd)).take(n).toList();
    wrongQs.clear();
    final list = <_Q>[
      for (final i in sample(12, p.words.length))
        _Q(i, 0, options(p, i, mean, rnd)),
      for (final i in sample(8, p.words.length))
        _Q(i, 1, options(p, i, tr, rnd)),
      for (final i in sample(10, p.quiz.length)) _Q(i, 3, const []),
    ]..shuffle(rnd);
    qs = list;
    mock = true;
    skill = 0;
    qi = 0;
    right = 0;
    answered = false;
    picked = null;
    typed.clear();
    setState(() {});
    _speakPrompt();
  }

  String get _roundKey => 'rounds_${today(clock.now())}';

  void startRetry() {
    if (!Money.unlocked) {
      showPaywallWithDiscount(context, st, s);
      return;
    }
    qs = [for (final q in wrongQs) _Q(q.item, q.skill, q.opts)];
    wrongQs.clear();
    qi = 0;
    right = 0;
    answered = false;
    picked = null;
    typed.clear();
    setState(() {});
    _speakPrompt();
  }

  /// The same opt-in rewarded video as the lock row: it adds
  /// [AdUnlocks.perVideo] more questions for today and every video stacks, so a
  /// video means the same thing whether it is watched here or on a locked row.
  Future<void> _offerQuizUnlock(int sk) async {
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
      showPaywallWithDiscount(context, st, s);
      return;
    }
    final qCap = pack.words.length + pack.quiz.length;
    if (await AdUnlocks.grantsLeft(_questionsUnit) <= 0 ||
        AdUnlocks.roomFor(qCap, await AdUnlocks.of(_questionsUnit)) <= 0) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(s.t('ad_bonus_used'))),
      );
      return;
    }
    var earned = false;
    final shown = await FullScreenAds.showRewarded(
      onEarned: () => earned = true,
    );
    if (!mounted) return;
    if (!shown || !earned) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(s.t('ad_not_ready'))),
      );
      return;
    }
    final granted = await AdUnlocks.grant(
      _questionsUnit,
      pack.words.length + pack.quiz.length,
      per: AdUnlocks.perQuestions,
    );
    final now = await AdUnlocks.of(_questionsUnit);
    if (!mounted) return;
    setState(() => _extra = now);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          granted > 0
              ? s.f('ad_unlocked_q', {'n': granted})
              : s.t('ad_unlocked_all'),
        ),
      ),
    );
    start(sk);
  }

  void start(int sk) {
    final perRound = st.d('roundn', 10).toInt().clamp(1, 50);
    final allowedRounds = Money.freeRoundsPerDay +
        (_extra <= 0 ? 0 : (_extra + perRound - 1) ~/ perRound);
    if (!Money.unlocked && st.d(_roundKey, 0) >= allowedRounds) {
      _offerQuizUnlock(sk);
      return;
    }
    FullScreenAds.inQuiz = true;
    if (!Money.unlocked) st.setD(_roundKey, st.d(_roundKey, 0) + 1);
    wrongQs.clear();
    mock = false;
    final p = pack;
    final n = st.d('roundn', 10).toInt();
    final pool = sk == 3
        ? [for (var i = 0; i < p.quiz.length; i++) i]
        : [
            for (var i = 0; i < p.words.length; i++)
              if (topic == null || p.words[i].topic == topic) i,
          ];
    final ids = pickSession(st, p, sk, pool, n, today(clock.now()), rnd);
    qs = [
      for (final i in ids)
        _Q(
          i,
          sk,
          sk == 0
              ? options(p, i, mean, rnd)
              : sk == 1
              ? options(p, i, tr, rnd)
              : const [],
        ),
    ];
    skill = sk;
    qi = 0;
    right = 0;
    answered = false;
    picked = null;
    typed.clear();
    setState(() {});
    _speakPrompt();
  }

  void _speakPrompt() {
    if (!st.autoSpeak || qs.isEmpty || qi >= qs.length) return;
    final q = qs[qi];
    if (q.skill == 0) Tts.speak(pack.words[q.item].t);
  }

  Future<void> finish(bool ok, String shownAnswer) async {
    final q = qs[qi];
    final day = today(clock.now());
    await record(st, pack.id, q.item, q.skill, ok, day);
    await st.addActivity(day);
    if (ok) {
      right++;
    } else {
      wrongQs.add(q);
    }
    if (q.skill == 1 || q.skill == 2) Tts.speak(pack.words[q.item].t);
    answered = true;
    lastOk = ok;
    picked = shownAnswer;
    setState(() {});
  }

  void next() {
    qi++;
    answered = false;
    picked = null;
    typed.clear();
    setState(() {});
    _speakPrompt();
    if (qi >= qs.length) {
      // Natural break: the round just finished and the score card is up, so
      // this is a screen change like any other navigation.
      FullScreenAds.inQuiz = false;
      FullScreenAds.onNavigated();
    }
  }

  Widget choiceButton(
    String label,
    VoidCallback? on, {
    bool ltrText = false,
    String? correct,
  }) {
    final isRight = answered && correct != null && label == correct;
    final isWrong = answered && label == picked && label != correct;
    final color = isRight
        ? Pal.ok(context)
        : isWrong
        ? Pal.bad(context)
        : null;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: OutlinedButton(
        onPressed: on,
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(56),
          backgroundColor: color?.withValues(alpha: 0.12),
          side: BorderSide(
            color: color ?? Theme.of(context).colorScheme.outlineVariant,
            width: color == null ? 1 : 2,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          disabledForegroundColor:
              color ??
              Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.75),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          textDirection: ltrText ? TextDirection.ltr : null,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final p = pack;
    if (qs.isEmpty || qi >= qs.length) {
      final done = qs.isNotEmpty && qi >= qs.length;
      final topics = <String>[];
      for (final w in p.words) {
        if (!topics.contains(w.topic)) topics.add(w.topic);
      }
      return ListView(
        key: const ValueKey('menu'),
        padding: const EdgeInsets.all(16),
        children: [
          TtsNotice(s: s),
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
                      await st.setD('pack', i.toDouble());
                      topic = null;
                      setState(() {});
                    },
                  ),
              ],
            ),
          if (done)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: mock
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${(right * 100 / qs.length).round()}%',
                            style: theme.textTheme.displaySmall?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            s.f('score', {'r': '$right', 'n': '${qs.length}'}),
                            style: theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            s.t(
                              right * 100 / qs.length >= 85
                                  ? 'mock_v3'
                                  : right * 100 / qs.length >= 65
                                  ? 'mock_v2'
                                  : right * 100 / qs.length >= 40
                                  ? 'mock_v1'
                                  : 'mock_v0',
                            ),
                          ),
                        ],
                      )
                    : Text(
                        s.f('score', {'r': '$right', 'n': '${qs.length}'}),
                        style: theme.textTheme.headlineSmall,
                      ),
              ),
            ),
          if (done && wrongQs.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: OutlinedButton.icon(
                onPressed: startRetry,
                icon: Icon(
                  Money.unlocked ? Icons.replay_rounded : Icons.lock_outline,
                ),
                label: Text(s.f('retry_wrong', {'n': '${wrongQs.length}'})),
              ),
            ),
          Text(s.t('topic'), style: theme.textTheme.titleMedium),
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
          const SizedBox(height: 16),
          Text(s.t('mode'), style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          for (var k = 0; k < skillCount + 4; k++)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                margin: EdgeInsets.zero,
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () {
                    if (_modeLocked(k)) {
                      showPaywallWithDiscount(context, st, s);
                    } else if (k == 5) {
                      startMock();
                    } else if (k == 4) {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              FlashcardPage(store: st, s: s, topic: topic),
                        ),
                      );
                    } else if (k == 6) {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => PassagesPage(store: st, s: s),
                        ),
                      );
                    } else if (k == 7) {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => ListeningPage(store: st, s: s),
                        ),
                      );
                    } else {
                      start(k);
                    }
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Container(
                          width: 46,
                          height: 46,
                          decoration: BoxDecoration(
                            color: _modeColors[k].withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(_modeIcons[k], color: _modeColors[k]),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Text(
                            s.t('mode$k'),
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Icon(
                          _modeLocked(k)
                              ? Icons.lock_outline
                              : Icons.chevron_right,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          const SizedBox(height: 4),
          Text(s.t('sr_note'), style: theme.textTheme.bodySmall),
        ],
      );
    }
    final q = qs[qi];
    final w = q.skill == 3 ? null : p.words[q.item];
    final g = q.skill == 3 ? p.quiz[q.item] : null;
    final prompt = switch (q.skill) {
      0 => w!.t,
      1 || 2 => mean(w!),
      _ => ar ? g!.stemAr : g!.stemEn,
    };
    final correct = switch (q.skill) {
      0 => mean(w!),
      1 || 2 => w!.t,
      _ => g!.opts[g.ok],
    };
    return ListView(
      key: ValueKey('round$qi'),
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          s.f('progress', {'i': '${qi + 1}', 'n': '${qs.length}'}),
          style: theme.textTheme.bodySmall,
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: (qi + 1) / qs.length,
            minHeight: 6,
          ),
        ),
        const SizedBox(height: 14),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF6B0F37), Color(0xFFAD1457), Color(0xFFD0457F)],
            ),
          ),
          child: Column(
            children: [
              Text(
                s.t('q$skill'),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.white70,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                q.skill == 3 ? s.a(prompt) : prompt,
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
                textAlign: TextAlign.center,
                textDirection: q.skill == 0 ? TextDirection.ltr : null,
              ),
              if (q.skill == 0)
                SpeakButton(w!.t, size: 36, color: Colors.white),
            ],
          ),
        ),
        const SizedBox(height: 16),
        if (q.skill == 0 || q.skill == 1)
          for (final o in q.opts)
            choiceButton(
              q.skill == 0 ? mean(p.words[o]) : p.words[o].t,
              answered
                  ? null
                  : () => finish(
                      o == q.item,
                      q.skill == 0 ? mean(p.words[o]) : p.words[o].t,
                    ),
              ltrText: q.skill == 1,
              correct: correct,
            ),
        if (q.skill == 3)
          for (var o = 0; o < g!.opts.length; o++)
            choiceButton(
              g.opts[o],
              answered ? null : () => finish(o == g.ok, g.opts[o]),
              ltrText: true,
              correct: correct,
            ),
        if (q.skill == 2) ...[
          TextField(
            controller: typed,
            enabled: !answered,
            textDirection: TextDirection.ltr,
            decoration: InputDecoration(
              labelText: s.t('type_word'),
              border: const OutlineInputBorder(),
            ),
            onSubmitted: (v) => answered ? null : finish(typedOk(v, w!.t), v),
          ),
          const SizedBox(height: 8),
          FilledButton(
            onPressed: answered
                ? null
                : () => finish(typedOk(typed.text, w!.t), typed.text),
            child: Text(s.t('check')),
          ),
        ],
        if (answered) ...[
          const SizedBox(height: 12),
          Text(
            lastOk ? s.t('right') : s.f('wrong', {'a': correct}),
            style: theme.textTheme.titleMedium?.copyWith(
              color: lastOk ? Pal.ok(context) : Pal.bad(context),
            ),
            textDirection: lastOk || ar ? null : TextDirection.ltr,
          ),
          if (g != null) ...[
            const SizedBox(height: 4),
            Directionality(textDirection: TextDirection.ltr, child: Text(s.a(ar ? g.explAr : g.explEn))),
          ],
          const SizedBox(height: 8),
          FilledButton(
            onPressed: next,
            child: Text(qi + 1 >= qs.length ? s.t('finish') : s.t('next')),
          ),
        ],
      ],
    );
  }
}
