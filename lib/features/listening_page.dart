import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../core/data.dart';
import '../core/store.dart';
import '../core/strings.dart';
import '../core/theme.dart';
import '../core/tts.dart';
import 'widgets.dart';

/// Listening practice: a Turkish sentence is read aloud and the learner picks
/// the meaning. The sentence stays off the screen until an answer is picked,
/// so the ear does the work.
class ListeningPage extends StatefulWidget {
  const ListeningPage({super.key, required this.store, required this.s});
  final Store store;
  final S s;

  @override
  State<ListeningPage> createState() => _ListeningPageState();
}

class _ListeningPageState extends State<ListeningPage> {
  int i = 0;
  int right = 0;
  int? picked;

  S get s => widget.s;
  int get total => drills.length;
  bool get done => i >= total;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _play());
  }

  void _play() {
    if (!done && widget.store.autoSpeak) Tts.speak(drills[i].tr);
  }

  /// Three meanings to choose from: the right one and two from other
  /// sentences. Arabic options come with the data; on an English screen the
  /// meanings are built from the same list, so the choice stays fair.
  List<String> _options(int at) {
    final d = drills[at];
    if (s.rtl) return d.opts;
    final rnd = Random(at + 7);
    final others = <String>[
      for (var k = 0; k < drills.length; k++)
        if (k != at) drills[k].en,
    ]..shuffle(rnd);
    return <String>[d.en, others[0], others[1]]..shuffle(rnd);
  }

  void _answer(int at, List<String> opts) {
    if (picked != null) return;
    final d = drills[i];
    final correct = s.rtl ? d.opts[d.ok] : d.en;
    setState(() {
      picked = at;
      if (opts[at] == correct) right++;
    });
    Tts.speak(d.tr);
  }

  void _next() {
    setState(() {
      i++;
      picked = null;
    });
    _play();
  }

  void _restart() {
    setState(() {
      i = 0;
      right = 0;
      picked = null;
    });
    _play();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (done) {
      return Scaffold(
        appBar: AppBar(title: Text(s.t('sec3'))),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.f('score', {'r': '$right', 'n': '$total'}),
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(s.t('listening_done')),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            FilledButton.icon(
              onPressed: _restart,
              icon: const Icon(Icons.replay_rounded),
              label: Text(s.t('listening_again')),
            ),
          ],
        ),
      );
    }
    final d = drills[i];
    final opts = _options(i);
    final correct = s.rtl ? d.opts[d.ok] : d.en;
    final ok = picked != null && opts[picked!] == correct;
    return Scaffold(
      appBar: AppBar(title: Text(s.t('sec3'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            s.f('progress', {'i': '${i + 1}', 'n': '$total'}),
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(value: (i + 1) / total, minHeight: 6),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 16),
              child: Column(
                children: [
                  Text(
                    s.t('listening_prompt'),
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 14),
                  InkResponse(
                    onTap: () => Tts.speak(d.tr),
                    radius: 56,
                    child: Container(
                      width: 92,
                      height: 92,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: AppTheme.heroGradient,
                      ),
                      child: const Icon(
                        Icons.volume_up_rounded,
                        size: 44,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () => Tts.speak(d.tr, slow: true),
                    icon: const Icon(Icons.slow_motion_video_rounded),
                    label: Text(s.t('listening_slow')),
                  ),
                  if (picked != null) ...[
                    const SizedBox(height: 4),
                    Tr(
                      d.tr,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          for (var o = 0; o < opts.length; o++)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: OutlinedButton(
                onPressed: picked == null ? () => _answer(o, opts) : null,
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(56),
                  backgroundColor: picked == null
                      ? null
                      : opts[o] == correct
                      ? Pal.ok(context).withValues(alpha: 0.14)
                      : o == picked
                      ? Pal.bad(context).withValues(alpha: 0.14)
                      : null,
                  side: BorderSide(
                    color: picked == null
                        ? theme.colorScheme.outlineVariant
                        : opts[o] == correct
                        ? Pal.ok(context)
                        : o == picked
                        ? Pal.bad(context)
                        : theme.colorScheme.outlineVariant,
                    width: picked != null && (opts[o] == correct || o == picked)
                        ? 2
                        : 1,
                  ),
                ),
                child: Text(s.a(opts[o]), textAlign: TextAlign.center),
              ),
            ),
          if (picked != null) ...[
            Text(
              ok ? s.t('right') : s.f('wrong', {'a': correct}),
              style: theme.textTheme.titleMedium?.copyWith(
                color: ok ? Pal.ok(context) : Pal.bad(context),
              ),
            ),
            const SizedBox(height: 8),
            FilledButton(
              onPressed: _next,
              child: Text(i + 1 >= total ? s.t('finish') : s.t('next')),
            ),
          ],
        ],
      ),
    );
  }
}
