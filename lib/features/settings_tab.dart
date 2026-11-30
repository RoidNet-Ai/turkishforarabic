import 'package:material_ui/material_ui.dart';

import '../core/calc.dart';
import '../core/config.dart';
import '../core/store.dart';
import '../core/strings.dart';

class SettingsTab extends StatefulWidget {
  const SettingsTab({
    super.key,
    required this.store,
    required this.s,
    required this.onChanged,
  });
  final Store store;
  final S s;
  final VoidCallback onChanged;
  @override
  State<SettingsTab> createState() => _SettingsTabState();
}

class _SettingsTabState extends State<SettingsTab> {
  late final ctrls = {
    for (final d in AppConfig.settings)
      d.key: TextEditingController(
        text: fmt(widget.store.d(d.key, d.def), d.dec),
      ),
  };

  @override
  void dispose() {
    for (final c in ctrls.values) {
      c.dispose();
    }
    super.dispose();
  }

  S get s => widget.s;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final store = widget.store;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(s.t('language'), style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            for (final l in kLocales)
              ChoiceChip(
                label: Text(localeNames[l]!),
                selected: store.locale == l,
                onSelected: (_) async {
                  await store.setLocale(l);
                  widget.onChanged();
                },
              ),
          ],
        ),
        const Divider(height: 32),
        for (final d in AppConfig.settings)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: TextField(
              controller: ctrls[d.key],
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                labelText: s.t(d.label),
                border: const OutlineInputBorder(),
              ),
              onChanged: (t) async {
                final v = num_(t);
                if (v != null && v >= d.min && v <= d.max) {
                  await store.setD(d.key, v);
                  widget.onChanged();
                }
              },
            ),
          ),
        Text(s.t('defaults_note'), style: theme.textTheme.bodySmall),
        const Divider(height: 32),
        const Divider(height: 32),
        Text(s.t('disclaimer')),
        if (s.code == 'ar') ...[
          const SizedBox(height: 6),
          Text(s.t('ar_note'), style: theme.textTheme.bodySmall),
        ],
        const Divider(height: 32),
        Text(s.t('privacy'), style: theme.textTheme.titleMedium),
        const SizedBox(height: 6),
        Text(s.t('privacy_note')),
      ],
    );
  }
}
