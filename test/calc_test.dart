import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:turkishforarabic/core/store.dart';
import 'package:turkishforarabic/core/data.dart';
import 'package:turkishforarabic/core/logic.dart';

void main() {
  final p = turkish;
  test('data sane', () {
    expect(p.letters.length, 29);
    expect(p.words.map((w) => w.t).toSet().length, p.words.length);
    expect(p.words.map((w) => w.ar).toSet().length, p.words.length);
    expect(p.words.map((w) => w.en).toSet().length, p.words.length);
    expect(p.lessons.length, greaterThanOrEqualTo(10));
    for (final l in p.lessons) {
      expect(l.en.length, l.ar.length);
      expect(
        l.ex.every((e) => e.length == 3 && e.every((x) => x.isNotEmpty)),
        true,
      );
    }
    for (final d in p.dialogues) {
      expect(d.lines.every((e) => e.length == 3), true);
    }
  });
  test('grammar quiz rules: 4 unique options, even slots, longest share', () {
    for (final p in packs) {
      final slots = List.filled(4, 0);
      var longest = 0;
      final stems = <String>{};
      for (final g in p.quiz) {
        expect(g.opts.length, 4);
        expect(g.opts.toSet().length, 4);
        expect(stems.add(g.stemEn), true);
        slots[g.ok]++;
        final len = g.opts.map((o) => o.length).toList();
        final m = len.reduce(max);
        if (len[g.ok] == m && len.where((x) => x == m).length == 1) longest++;
      }
      final avg = p.quiz.length / 4;
      expect(slots.every((c) => (c - avg).abs() <= 1), true, reason: '$slots');
      expect(longest / p.quiz.length <= 0.45, true);
    }
  });

  test('options distinct and contain answer', () {
    final r = Random(1);
    for (var i = 0; i < p.words.length; i++) {
      for (final f in <String Function(Word)>[(w) => w.ar, (w) => w.t]) {
        final o = options(p, i, f, r);
        expect(o.length, 4);
        expect(o.contains(i), true);
        expect(o.map((x) => f(p.words[x])).toSet().length, 4);
      }
    }
  });
  test('typed normalisation', () {
    expect(typedOk(' cay ', 'çay'), true);
    expect(typedOk('Gunaydin', 'günaydın'), true);
    expect(typedOk('', 'su'), false);
    expect(typedOk('su', 'sut'), false);
  });
  test('spaced repetition', () async {
    SharedPreferences.setMockInitialValues({});
    final st = await Store.open();
    final day = today(DateTime.utc(2027, 1, 1));
    expect(seen(st, 'tr', 0, 0), false);
    await record(st, 'tr', 0, 0, true, day);
    expect(boxOf(st, 'tr', 0, 0), 1);
    await record(st, 'tr', 0, 0, true, day);
    expect(boxOf(st, 'tr', 0, 0), 2);
    expect(isDue(st, 'tr', 0, 0, day + 2), false);
    expect(isDue(st, 'tr', 0, 0, day + 3), true);
    await record(st, 'tr', 0, 0, false, day + 1);
    expect(boxOf(st, 'tr', 0, 0), 0);
    // packs do not share progress
    expect(seen(st, 'xx', 0, 0), false);
  });
}
