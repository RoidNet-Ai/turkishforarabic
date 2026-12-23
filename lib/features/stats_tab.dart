import 'package:clock/clock.dart';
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
    final day = today(clock.now());
    final p = packs[store.d('pack', 0).toInt().clamp(0, packs.length - 1)];
    final rows = <List<int>>[];
    var tSeen = 0, tTotal = 0;
    for (var k = 0; k < skillCount; k++) {
      var seenN = 0, due = 0, mastered = 0;
      final n = itemCount(p, k);
      for (var i = 0; i < n; i++) {
        if (seen(store, p.id, i, k)) {
          seenN++;
          if (isDue(store, p.id, i, k, day)) due++;
          if (boxOf(store, p.id, i, k) >= 4) mastered++;
        }
      }
      rows.add([seenN, n, due, mastered]);
      tSeen += seenN;
      tTotal += n;
    }
    final frac = tTotal == 0 ? 0.0 : tSeen / tTotal;
    const colors = [
      Color(0xFFAD1457),
      Color(0xFF00838F),
      Color(0xFFEF6C00),
      Color(0xFF5E35B1),
    ];
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF6B0F37), Color(0xFFAD1457), Color(0xFFD0457F)],
            ),
          ),
          child: Row(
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
                      '${tSeen > 0 ? (frac * 100).ceil().clamp(1, 100) : 0}%',
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.t('stats_h'),
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '\u2066$tSeen / $tTotal\u2069',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        for (var k = 0; k < skillCount; k++)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    s.t('mode$k'),
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: rows[k][1] == 0 ? 0 : rows[k][0] / rows[k][1],
                      minHeight: 8,
                      color: colors[k % colors.length],
                      backgroundColor: colors[k % colors.length].withValues(
                        alpha: 0.15,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    s.f('stat_row', {
                      's': '${rows[k][0]}',
                      't': '${rows[k][1]}',
                      'd': '${rows[k][2]}',
                      'm': '${rows[k][3]}',
                    }),
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
