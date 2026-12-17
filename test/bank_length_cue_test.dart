import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:turkishforarabic/core/data.dart';
import 'package:turkishforarabic/core/logic.dart';

/// Guards the length cue in the options the app actually draws.
///
/// This app has no authored bank of four options: practice and mock call
/// options() at runtime, which picks distractors from the same pack and
/// shuffles them. So a cue cannot be measured once from a file; it is measured
/// the way the app makes it, one draw per word per shown language, and every
/// draw is held to the fleet band.
///
/// Chance is (rows where one option is strictly the longest / rows) / options.
/// A draw set is red when the key is the unique longest more often than
/// max(1.5 x chance, chance + 3 standard errors), or, when ties are rare, less
/// often than min(0.5 x chance, chance - 3 standard errors), the inverted cue.
/// Every row prints, so a knife-edge is visible rather than inferred.
String judgeLengthCue(String label, List<List<String>> sets, List<int> keys) {
  final n = sets.length;
  if (n == 0) return 'NO-CUE $label: no draws';
  // options() returns fewer than four entries when a topic is too small to fill
  // the distractors. Judge the draws that share the common width and say how
  // many were set aside, so a bank of two-option draws cannot pass silently.
  final widths = <int, int>{};
  for (final s in sets) {
    widths[s.length] = (widths[s.length] ?? 0) + 1;
  }
  final slots = widths.entries.reduce((a, b) => a.value >= b.value ? a : b).key;
  var skipped = 0;
  var uniq = 0;
  var longest = 0;
  for (var i = 0; i < n; i++) {
    if (sets[i].length != slots) {
      skipped++;
      continue;
    }
    final lens = [for (final o in sets[i]) o.length];
    final mx = lens.reduce((a, b) => a > b ? a : b);
    if (lens.where((l) => l == mx).length != 1) continue;
    uniq++;
    if (lens[keys[i]] == mx) longest++;
  }
  final judged = n - skipped;
  if (uniq == 0) {
    return 'NO-CUE $label: every row ties for longest, so there is no cue to '
        'measure (draws=$n slots=$slots)';
  }
  final u = uniq / judged;
  final chance = u / slots;
  final sd = math.sqrt(chance * (1 - chance) / judged);
  final ceiling = math.max(1.5 * chance, chance + 3 * sd);
  final floor = math.min(0.5 * chance, chance - 3 * sd);
  final obs = longest / judged;
  final mult = obs / chance;
  final line =
      '$label draws=$judged skipped=$skipped slots=$slots '
      'uniq=$uniq chance=${(chance * 100).toStringAsFixed(1)}% '
      'ceiling=${(ceiling * 100).toStringAsFixed(1)}% '
      'floor=${(floor * 100).toStringAsFixed(1)}% '
      'observed=${(obs * 100).toStringAsFixed(1)}% '
      '= ${mult.toStringAsFixed(2)}x chance';
  if (uniq < 30) return 'SMALL $line: too few unique-maximum rows to judge';
  if (obs > ceiling) return 'RED $line';
  if (u >= 0.5 && obs < floor) return 'RED-FLOOR $line';
  return 'PASS $line';
}

void main() {
  final shownText = <String, String Function(Word)>{
    'ar': (w) => w.ar,
    'en': (w) => w.en,
    'tr': (w) => w.t,
  };

  test('no pack carries a length cue in its drawn word options', () {
    final reds = <String>[];
    for (final p in packs) {
      for (final e in shownText.entries) {
        final rnd = math.Random(7);
        final sets = <List<String>>[];
        final keys = <int>[];
        for (var i = 0; i < p.words.length; i++) {
          final opts = options(p, i, e.value, rnd);
          sets.add([for (final o in opts) e.value(p.words[o])]);
          keys.add(opts.indexOf(i));
        }
        final line = judgeLengthCue('${p.id}/${e.key}', sets, keys);
        // ignore: avoid_print
        print(line);
        if (line.startsWith('RED')) reds.add(line);
      }
    }
    expect(reds, isEmpty, reason: reds.join('\n'));
  });

  test('no grammar quiz carries a length cue', () {
    final reds = <String>[];
    for (final p in packs) {
      if (p.quiz.isEmpty) continue;
      final line = judgeLengthCue(
        '${p.id}/quiz',
        [for (final q in p.quiz) q.opts],
        [for (final q in p.quiz) q.ok],
      );
      // ignore: avoid_print
      print(line);
      if (line.startsWith('RED')) reds.add(line);
    }
    expect(reds, isEmpty, reason: reds.join('\n'));
  });

  // The proof here is a planted set through the same judge, not a planted bank:
  // the draws come from the app's own course text, which another lane owns, and
  // editing it to prove a guard would cost more than the certainty it adds. The
  // real packs go through options() above, so the path is exercised either way.
  test('the band bites in both directions', () {
    final hot = [
      for (var i = 0; i < 60; i++) ['a', 'b', 'c', 'dddddddd'],
    ];
    expect(
      judgeLengthCue('planted-longest', hot, List<int>.filled(60, 3)),
      startsWith('RED '),
    );
    final cold = [
      for (var i = 0; i < 60; i++) ['dddddddd', 'b', 'c', 'd'],
    ];
    expect(
      judgeLengthCue('planted-shortest', cold, List<int>.filled(60, 3)),
      startsWith('RED-FLOOR '),
    );
  });
}
