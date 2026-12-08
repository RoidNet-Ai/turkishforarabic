import 'package:material_ui/material_ui.dart';

import '../core/money.dart';
import '../core/store.dart';
import '../core/strings.dart';
import '../core/verbs.dart';
import 'paywall_page.dart';
import 'widgets.dart';

/// Conjugation tables: pick a verb and a tense, hear every form.
class VerbPage extends StatefulWidget {
  const VerbPage({super.key, required this.store, required this.s});
  final Store store;
  final S s;
  @override
  State<VerbPage> createState() => _VerbPageState();
}

class _VerbPageState extends State<VerbPage> {
  int vi = 0, tense = 0;
  S get s => widget.s;

  static const _arPron = ['أنا', 'أنت', 'هو / هي', 'نحن', 'أنتم', 'هم'];
  static const _enPron = ['I', 'you', 'he / she', 'we', 'you (pl.)', 'they'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final v = verbs[vi];
    final forms = switch (tense) {
      0 => present(v),
      1 => past(v),
      2 => future(v),
      _ => aorist(v),
    };
    return Directionality(
      textDirection: s.rtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(title: Text(s.t('vt_title'))),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(s.t('vt_sub'), style: theme.textTheme.bodyMedium),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                for (var i = 0; i < verbs.length; i++)
                  ChoiceChip(
                    avatar: (!Money.unlocked && i >= freeVerbs)
                        ? const Icon(Icons.lock_outline, size: 16)
                        : null,
                    label: Text(verbs[i].inf, textDirection: TextDirection.ltr),
                    selected: vi == i,
                    onSelected: (_) {
                      if (!Money.unlocked && i >= freeVerbs) {
                        showPaywallWithDiscount(context, widget.store, s);
                      } else {
                        setState(() => vi = i);
                      }
                    },
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Card(
              child: ListTile(
                title: Tr(
                  v.inf,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                subtitle: Text(s.a(s.rtl ? v.ar : v.en)),
                trailing: SpeakButton(v.inf),
              ),
            ),
            const SizedBox(height: 8),
            SegmentedButton<int>(
              showSelectedIcon: false,
              segments: [
                for (var t = 0; t < 4; t++)
                  ButtonSegment(
                    value: t,
                    label: FittedBox(child: Text(s.t('vt_t$t'))),
                  ),
              ],
              selected: {tense},
              onSelectionChanged: (x) => setState(() => tense = x.first),
            ),
            const SizedBox(height: 8),
            Text(s.t('vt_rule$tense'), style: theme.textTheme.bodySmall),
            const SizedBox(height: 8),
            for (var p = 0; p < 6; p++)
              Card(
                child: ListTile(
                  leading: SizedBox(
                    width: 72,
                    child: Text(
                      s.a(s.rtl ? _arPron[p] : _enPron[p]),
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                  title: Align(
                    alignment: Alignment.centerLeft,
                    child: Tr(
                      '${persons[p]} ${forms[p]}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  trailing: SpeakButton('${persons[p]} ${forms[p]}'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
