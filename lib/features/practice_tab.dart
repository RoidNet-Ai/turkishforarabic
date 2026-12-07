import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../core/data.dart';
import '../core/logic.dart';
import '../core/store.dart';
import '../core/strings.dart';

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
];
const _modeColors = [
  Color(0xFFAD1457),
  Color(0xFF00838F),
  Color(0xFFEF6C00),
  Color(0xFF5E35B1),
];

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
  final rnd = Random();
  final typed = TextEditingController();

  String? topic;
  int skill = 0;
  List<_Q> qs = [];
  int qi = 0, right = 0;
  bool answered = false, lastOk = false;
  String? picked;

  @override
  void dispose() {
    typed.dispose();
    super.dispose();
  }

  String mean(Word w) => ar ? w.ar : w.en;
  String tr(Word w) => w.t;

  void start(int sk) {
    final p = pack;
    final n = st.d('roundn', 10).toInt();
    final pool = sk == 3
        ? [for (var i = 0; i < p.quiz.length; i++) i]
        : [
            for (var i = 0; i < p.words.length; i++)
              if (topic == null || p.words[i].topic == topic) i,
          ];
    final ids = pickSession(st, p, sk, pool, n, today(DateTime.now()), rnd);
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
  }

  Future<void> finish(bool ok, String shownAnswer) async {
    final q = qs[qi];
    await record(st, pack.id, q.item, q.skill, ok, today(DateTime.now()));
    if (ok) right++;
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
        ? const Color(0xFF1B7340)
        : isWrong
        ? const Color(0xFFB3261E)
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
          disabledForegroundColor: color,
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
        padding: const EdgeInsets.all(16),
        children: [
          if (done)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  s.f('score', {'r': '$right', 'n': '${qs.length}'}),
                  style: theme.textTheme.headlineSmall,
                ),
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
          for (var k = 0; k < skillCount; k++)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                margin: EdgeInsets.zero,
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => start(k),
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
                        const Icon(Icons.chevron_right),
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
                prompt,
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
                textAlign: TextAlign.center,
                textDirection: q.skill == 0 ? TextDirection.ltr : null,
              ),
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
              color: lastOk ? Colors.green.shade700 : theme.colorScheme.error,
            ),
            textDirection: lastOk || ar ? null : TextDirection.ltr,
          ),
          if (g != null) ...[
            const SizedBox(height: 4),
            Text(ar ? g.explAr : g.explEn),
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
