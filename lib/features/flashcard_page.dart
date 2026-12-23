import 'dart:math';

import 'package:clock/clock.dart';
import 'package:material_ui/material_ui.dart';

import '../core/data.dart';
import '../core/logic.dart';
import '../core/store.dart';
import '../core/strings.dart';
import '../core/tts.dart';
import 'widgets.dart';
import '../core/rng.dart';

/// Flip-and-listen cards with spaced repetition (skill 4).
class FlashcardPage extends StatefulWidget {
  const FlashcardPage({
    super.key,
    required this.store,
    required this.s,
    this.topic,
  });
  final Store store;
  final S s;
  final String? topic;
  @override
  State<FlashcardPage> createState() => _FlashcardPageState();
}

class _FlashcardPageState extends State<FlashcardPage> {
  Store get st => widget.store;
  S get s => widget.s;
  Pack get pack => packs[st.d('pack', 0).toInt().clamp(0, packs.length - 1)];
  late List<int> ids;
  int i = 0, known = 0, again = 0;
  bool flipped = false;

  @override
  void initState() {
    super.initState();
    final p = pack;
    final pool = [
      for (var k = 0; k < p.words.length; k++)
        if (widget.topic == null || p.words[k].topic == widget.topic) k,
    ];
    ids = pickSession(
      st,
      p,
      4,
      pool,
      max(10, st.d('roundn', 10).toInt()),
      today(clock.now()),
      rng(),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) => _auto());
  }

  void _auto() {
    if (st.autoSpeak && i < ids.length) Tts.speak(pack.words[ids[i]].t);
  }

  Future<void> _answer(bool ok) async {
    final day = today(clock.now());
    await record(st, pack.id, ids[i], 4, ok, day);
    await st.addActivity(day);
    if (ok) {
      known++;
    } else {
      again++;
    }
    setState(() {
      i++;
      flipped = false;
    });
    _auto();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final done = i >= ids.length;
    return Directionality(
      textDirection: s.rtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(title: Text(s.t('flash_title'))),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: done
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.emoji_events_rounded,
                        size: 72,
                        color: Color(0xFFFFC857),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        s.f('flash_done', {'k': '$known', 'a': '$again'}),
                        textAlign: TextAlign.center,
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 20),
                      FilledButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: Text(s.t('flash_back')),
                      ),
                    ],
                  )
                : _card(theme),
          ),
        ),
      ),
    );
  }

  Widget _card(ThemeData theme) {
    final w = pack.words[ids[i]];
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: (i + 1) / ids.length,
            minHeight: 6,
          ),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: GestureDetector(
            onTap: () => setState(() => flipped = !flipped),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 220),
              child: Container(
                key: ValueKey('$i$flipped'),
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: flipped
                        ? const [Color(0xFF0B5E55), Color(0xFF2E7D6B)]
                        : const [
                            Color(0xFF6B0F37),
                            Color(0xFFAD1457),
                            Color(0xFFD0457F),
                          ],
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (!flipped) ...[
                      Tr(
                        w.t,
                        align: TextAlign.center,
                        style: theme.textTheme.displaySmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 12),
                      SpeakButton(w.t, size: 44, color: Colors.white),
                      const SizedBox(height: 12),
                      Text(
                        s.t('flash_tap'),
                        style: const TextStyle(color: Colors.white70),
                        textAlign: TextAlign.center,
                      ),
                    ] else ...[
                      Text(
                        s.a(s.rtl ? w.ar : w.en),
                        textAlign: TextAlign.center,
                        style: theme.textTheme.headlineMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        s.a(s.rtl ? w.en : w.ar),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Tr(w.t, style: const TextStyle(color: Colors.white70)),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: flipped ? () => _answer(false) : null,
                icon: const Icon(Icons.replay_rounded),
                label: Text(s.t('flash_again')),
                style: OutlinedButton.styleFrom(minimumSize: const Size(0, 54)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton.icon(
                onPressed: flipped ? () => _answer(true) : null,
                icon: const Icon(Icons.check_rounded),
                label: Text(s.t('flash_know')),
                style: FilledButton.styleFrom(minimumSize: const Size(0, 54)),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
