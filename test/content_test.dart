import 'package:flutter_test/flutter_test.dart';
import 'package:turkishforarabic/core/data.dart';

/// Guards the depth of the course: every lesson explains, shows a table of
/// the rule where it helps, gives examples and names the mistake Arabic
/// speakers make. Reading and listening have their own material.
void main() {
  test('three courses with the expected depth', () {
    expect(packs.length, 3);
    expect(a1.letters.length, 29);
    expect(a1.lessons.length, 24);
    expect(a2.lessons.length, 18);
    expect(everyday.lessons.length, 10);
    expect(a1.words.length, greaterThanOrEqualTo(290));
    expect(a2.words.length, greaterThanOrEqualTo(170));
    expect(a1.quiz.length, greaterThanOrEqualTo(70));
    expect(a1.dialogues.length, greaterThanOrEqualTo(10));
  });

  test('every lesson explains in both languages and names the mistake', () {
    for (final p in packs) {
      for (final l in p.lessons) {
        final where = '${p.id}/${l.titleEn}';
        expect(l.ar.length, l.en.length, reason: where);
        expect(l.ar.length, greaterThanOrEqualTo(3), reason: where);
        expect(l.ex, isNotEmpty, reason: where);
        expect(l.tipAr.isNotEmpty && l.tipEn.isNotEmpty, true, reason: where);
        for (final row in l.table) {
          expect(row.length, inInclusiveRange(2, 4), reason: where);
        }
        for (final e in l.ex) {
          expect(e.length, 3, reason: where);
          expect(e.every((x) => x.isNotEmpty), true, reason: where);
        }
      }
    }
  });

  test('units are numbered in order and every unit has a name', () {
    for (final p in packs) {
      var last = 0;
      final units = <int>{};
      for (final l in p.lessons) {
        expect(l.unit, greaterThanOrEqualTo(last));
        last = l.unit;
        units.add(l.unit);
        expect(l.unitAr.isNotEmpty && l.unitEn.isNotEmpty, true);
      }
      expect(units.length, greaterThanOrEqualTo(3));
    }
  });

  test('reading and listening material', () {
    expect(passages.length, greaterThanOrEqualTo(6));
    for (final p in passages) {
      expect(p.lines.length, greaterThanOrEqualTo(5));
      expect(p.questions.length, greaterThanOrEqualTo(2));
      for (final q in p.questions) {
        expect(q.opts.length, 3);
        expect(q.opts.toSet().length, 3);
        expect(q.ok, inInclusiveRange(0, 2));
        expect(q.explAr.isNotEmpty && q.explEn.isNotEmpty, true);
      }
      expect(p.level, inInclusiveRange(1, 3));
    }
    expect(drills.length, greaterThanOrEqualTo(50));
    for (final d in drills) {
      expect(d.opts.length, 3);
      expect(d.opts.toSet().length, 3);
      expect(d.ok, inInclusiveRange(0, 2));
      expect(d.en.isNotEmpty && d.tr.isNotEmpty, true);
    }
  });

  test('the phrasebook covers every topic with real phrases', () {
    expect(phraseTopics.length, greaterThanOrEqualTo(7));
    for (final t in phraseTopics) {
      final list = [
        for (final ph in phrases)
          if (ph.topic == t) ph,
      ];
      expect(list.length, greaterThanOrEqualTo(8), reason: t);
    }
    expect(phrases.length, greaterThanOrEqualTo(90));
  });

  test('no word is missing a meaning or a topic', () {
    for (final p in packs) {
      for (final w in p.words) {
        expect(w.t.trim().isNotEmpty, true);
        expect(w.ar.trim().isNotEmpty, true);
        expect(w.en.trim().isNotEmpty, true);
        expect(w.topic.trim().isNotEmpty, true);
      }
    }
  });
}
