import 'package:material_ui/material_ui.dart';

import '../core/strings.dart';

const infoCount = 3;

class InfoTab extends StatelessWidget {
  const InfoTab({super.key, required this.s});
  final S s;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(s.t('info_title'), style: theme.textTheme.titleLarge),
        const SizedBox(height: 12),
        for (var i = 1; i <= infoCount; i++)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(s.t('i${i}_t'), style: theme.textTheme.titleMedium),
                  const SizedBox(height: 6),
                  Text(s.t('i${i}_b')),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
