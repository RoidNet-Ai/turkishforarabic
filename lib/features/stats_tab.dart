import 'package:material_ui/material_ui.dart';

import '../core/data.dart';
import '../core/logic.dart';
import '../core/store.dart';
import '../core/strings.dart';

class StatsTab extends StatelessWidget {
  const StatsTab({super.key, required this.store, required this.s});
  final Store store;
  final S s;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final day = today(DateTime.now());
    final p = packs[store.d('pack', 0).toInt().clamp(0, packs.length - 1)];
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(s.t('stats_h'), style: theme.textTheme.titleLarge),
        const SizedBox(height: 8),
        for (var k = 0; k < skillCount; k++)
          Builder(
            builder: (_) {
              var seenN = 0, due = 0, mastered = 0;
              final n = itemCount(p, k);
              for (var i = 0; i < n; i++) {
                if (seen(store, p.id, i, k)) {
                  seenN++;
                  if (isDue(store, p.id, i, k, day)) due++;
                  if (boxOf(store, p.id, i, k) >= 4) mastered++;
                }
              }
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s.t('mode$k'), style: theme.textTheme.titleMedium),
                      Text(
                        s.f('stat_row', {
                          's': '$seenN',
                          't': '$n',
                          'd': '$due',
                          'm': '$mastered',
                        }),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
      ],
    );
  }
}
