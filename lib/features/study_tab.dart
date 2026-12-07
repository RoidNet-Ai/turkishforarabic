import 'package:material_ui/material_ui.dart';

import '../core/data.dart';
import '../core/money.dart';
import '../core/store.dart';
import '../core/strings.dart';
import 'paywall_page.dart';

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
  S get s => widget.s;
  bool get ar => s.rtl;
  Pack get pack =>
      packs[widget.store.d('pack', 0).toInt().clamp(0, packs.length - 1)];

  Widget exTile(ThemeData theme, List<String> e) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          e[0],
          style: theme.textTheme.titleMedium,
          textDirection: TextDirection.ltr,
        ),
        Text(ar ? e[1] : e[2], style: theme.textTheme.bodyMedium),
      ],
    ),
  );

  static const _secIcons = [
    Icons.record_voice_over_rounded,
    Icons.menu_book_rounded,
    Icons.forum_rounded,
    Icons.translate_rounded,
  ];
  static const _secColors = [
    Color(0xFFAD1457),
    Color(0xFF2E7D6B),
    Color(0xFF3F6FD1),
    Color(0xFFB7791F),
  ];

  Widget _sectionTile(BuildContext context, int i) {
    final sel = section == i;
    final c = _secColors[i];
    return Material(
      color: sel ? c.withValues(alpha: 0.16) : Colors.white,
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
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
          child: Column(
            children: [
              Icon(_secIcons[i], color: c),
              const SizedBox(height: 6),
              Text(
                s.t('sec$i'),
                textAlign: TextAlign.center,
                maxLines: 1,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 12.5,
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
      _hero(context, p),
      const SizedBox(height: 12),
      Row(
        children: [
          for (var i = 0; i < 4; i++) ...[
            if (i > 0) const SizedBox(width: 8),
            Expanded(child: _sectionTile(context, i)),
          ],
        ],
      ),
      const SizedBox(height: 8),
    ];
    if (section == 0) {
      children.add(
        Text(s.t('sounds_intro'), style: theme.textTheme.bodyMedium),
      );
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
                      '${ar ? l.ar : l.en}\n${ar ? l.exAr : l.exEn}',
                    ),
                    isThreeLine: true,
                  )
                : ListTile(
                    leading: Text(
                      '${l.up}${l.lo}',
                      style: theme.textTheme.headlineSmall,
                      textDirection: TextDirection.ltr,
                    ),
                    title: Text(ar ? l.ar : l.en),
                    subtitle: Text(
                      '${l.ex} · ${ar ? l.exAr : l.exEn}',
                      textDirection: TextDirection.ltr,
                    ),
                    isThreeLine: true,
                  ),
          ),
        );
      }
    } else if (section == 1) {
      for (var i = 0; i < p.lessons.length; i++) {
        final l = p.lessons[i];
        if (!Money.unlocked && i >= Money.freeLessons) {
          children.add(
            Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: theme.colorScheme.onSurface.withValues(
                    alpha: 0.08,
                  ),
                  child: const Icon(Icons.lock_outline),
                ),
                title: Text('${i + 1}. ${ar ? l.titleAr : l.titleEn}'),
                subtitle: Text(s.t('pro_locked')),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => PaywallPage(store: widget.store, s: s),
                  ),
                ),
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
                    ? Colors.green.withValues(alpha: 0.16)
                    : theme.colorScheme.primary.withValues(alpha: 0.12),
                foregroundColor: widget.store.d('seen_${p.id}_$i', 0) > 0
                    ? Colors.green.shade800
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
                  if (mounted) setState(() {});
                }
              },
              title: Text(
                ar ? l.titleAr : l.titleEn,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              expandedCrossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final t in (ar ? l.ar : l.en))
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Text(t),
                  ),
                const Divider(),
                for (final e in l.ex) exTile(theme, e),
              ],
            ),
          ),
        );
      }
    } else if (section == 2) {
      for (final d in p.dialogues) {
        children.add(
          Card(
            child: ExpansionTile(
              title: Text(ar ? d.titleAr : d.titleEn),
              childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              expandedCrossAxisAlignment: CrossAxisAlignment.start,
              children: [for (final e in d.lines) exTile(theme, e)],
            ),
          ),
        );
      }
    } else {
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
              title: Text(w.t, textDirection: TextDirection.ltr),
              subtitle: Text(ar ? w.ar : w.en),
              trailing: Text(
                ar ? w.en : w.ar,
                style: theme.textTheme.bodySmall,
              ),
            ),
          ),
        );
      }
    }
    children.add(const SizedBox(height: 8));
    children.add(Text(s.t('own_note'), style: theme.textTheme.bodySmall));
    return ListView(padding: const EdgeInsets.all(16), children: children);
  }
}
