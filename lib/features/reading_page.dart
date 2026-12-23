import 'package:material_ui/material_ui.dart';

import '../core/data.dart';
import '../core/store.dart';
import '../core/strings.dart';
import '../core/tts.dart';
import 'widgets.dart';

/// The list of graded texts. Each one opens in [PassagePage].
class PassagesPage extends StatelessWidget {
  const PassagesPage({super.key, required this.store, required this.s});
  final Store store;
  final S s;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(s.t('sec2'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(s.t('reading_intro'), style: theme.textTheme.bodyMedium),
          const SizedBox(height: 10),
          for (final p in passages)
            Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: theme.colorScheme.primary.withValues(
                    alpha: 0.12,
                  ),
                  foregroundColor: theme.colorScheme.primary,
                  child: Text(
                    'A${p.level}',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                title: Text(s.a(s.rtl ? p.titleAr : p.titleEn)),
                subtitle: Text(
                  s.f('reading_meta', {
                    'n': '${p.lines.length}',
                    'q': '${p.questions.length}',
                  }),
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => PassagePage(passage: p, store: store, s: s),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// One text: every sentence in Turkish with its meaning one tap away, then
/// questions that check what the learner understood.
class PassagePage extends StatefulWidget {
  const PassagePage({
    super.key,
    required this.passage,
    required this.store,
    required this.s,
  });
  final Passage passage;
  final Store store;
  final S s;

  @override
  State<PassagePage> createState() => _PassagePageState();
}

class _PassagePageState extends State<PassagePage> {
  final shown = <int>{};
  final picked = <int, int>{};
  bool all = false;

  S get s => widget.s;
  Passage get p => widget.passage;

  int get right {
    var n = 0;
    for (var i = 0; i < p.questions.length; i++) {
      if (picked[i] == p.questions[i].ok) n++;
    }
    return n;
  }

  void _toggleAll() => setState(() {
    all = !all;
    shown.clear();
    if (all) {
      for (var i = 0; i < p.lines.length; i++) {
        shown.add(i);
      }
    }
  });

  Widget _question(ThemeData theme, int i) {
    final q = p.questions[i];
    final chosen = picked[i];
    final answered = chosen != null;
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Directionality(textDirection: TextDirection.ltr, child: Text(
            s.a(s.rtl ? q.stemAr : q.stemEn),
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          )),
          const SizedBox(height: 8),
          for (var o = 0; o < q.opts.length; o++)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: OutlinedButton(
                onPressed: answered ? null : () => setState(() => picked[i] = o),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                  alignment: AlignmentDirectional.centerStart,
                  backgroundColor: !answered
                      ? null
                      : o == q.ok
                      ? Pal.ok(context).withValues(alpha: 0.14)
                      : o == chosen
                      ? Pal.bad(context).withValues(alpha: 0.14)
                      : null,
                  side: BorderSide(
                    color: !answered
                        ? theme.colorScheme.outlineVariant
                        : o == q.ok
                        ? Pal.ok(context)
                        : o == chosen
                        ? Pal.bad(context)
                        : theme.colorScheme.outlineVariant,
                    width: answered && (o == q.ok || o == chosen) ? 2 : 1,
                  ),
                ),
                child: Directionality(textDirection: TextDirection.ltr, child: Text(
                  s.a(q.opts[o]),
                  textAlign: TextAlign.start,
                )),
              ),
            ),
          if (answered)
            Directionality(textDirection: TextDirection.ltr, child: Text(
              s.a(s.rtl ? q.explAr : q.explEn),
              style: theme.textTheme.bodySmall,
            )),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(s.a(s.rtl ? p.titleAr : p.titleEn)),
        actions: [
          IconButton(
            tooltip: s.t(all ? 'hide_translation' : 'show_translation'),
            onPressed: _toggleAll,
            icon: Icon(
              all ? Icons.translate_rounded : Icons.translate_outlined,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (var i = 0; i < p.lines.length; i++)
            Card(
              child: InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () => setState(() {
                  if (!shown.remove(i)) shown.add(i);
                }),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(14, 12, 8, 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Tr(
                              p.lines[i][0],
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            if (shown.contains(i))
                              Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text(
                                  s.a(s.rtl ? p.lines[i][1] : p.lines[i][2]),
                                  style: theme.textTheme.bodyMedium,
                                ),
                              ),
                          ],
                        ),
                      ),
                      SpeakButton(p.lines[i][0]),
                    ],
                  ),
                ),
              ),
            ),
          const SizedBox(height: 8),
          Text(
            s.t('reading_questions'),
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          for (var i = 0; i < p.questions.length; i++) _question(theme, i),
          if (picked.length == p.questions.length)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(
                s.f('score', {'r': '$right', 'n': '${p.questions.length}'}),
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: right == p.questions.length
                      ? Pal.ok(context)
                      : theme.colorScheme.primary,
                ),
              ),
            ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

/// Reads a Turkish sentence aloud at the learner's chosen speed.
void speakLine(String line) => Tts.speak(line);
