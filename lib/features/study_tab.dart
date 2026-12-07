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
      Wrap(
        spacing: 8,
        runSpacing: 4,
        children: [
          for (var i = 0; i < 4; i++)
            ChoiceChip(
              label: Text(s.t('sec$i')),
              selected: section == i,
              onSelected: (_) => setState(() => section = i),
            ),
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
                leading: const Icon(Icons.lock),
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
              title: Text('${i + 1}. ${ar ? l.titleAr : l.titleEn}'),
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
