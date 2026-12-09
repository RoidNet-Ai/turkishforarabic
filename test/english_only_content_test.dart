import 'package:flutter_test/flutter_test.dart';
import 'package:turkishforarabic/core/data.dart';

/// The app ships two UI languages. In English mode every text the learner
/// reads must be English: no Arabic script may reach an English slot, because
/// an English reader cannot use it and it renders as broken mixed-direction
/// text. This walks the whole content set, not just the letters screen.
final _arabic = RegExp(
  r'[\u0600-\u06FF\u0750-\u077F\uFB50-\uFDFF\uFE70-\uFEFF]',
);

void main() {
  test('no Arabic script in any English content slot', () {
    final leaks = <String>[];

    void check(String where, String text) {
      if (text.isNotEmpty && _arabic.hasMatch(text)) {
        leaks.add('$where -> $text');
      }
    }

    for (final p in packs) {
      for (final l in p.letters) {
        check('${p.id} letter ${l.up}.en', l.en);
        check('${p.id} letter ${l.up}.exEn', l.exEn);
      }
      for (final l in p.lessons) {
        check('${p.id} lesson "${l.titleEn}".titleEn', l.titleEn);
        check('${p.id} lesson "${l.titleEn}".unitEn', l.unitEn);
        for (final t in l.en) {
          check('${p.id} lesson "${l.titleEn}".en', t);
        }
        check('${p.id} lesson "${l.titleEn}".tipEn', l.tipEn);
        for (final e in l.ex) {
          if (e.length > 2) check('${p.id} lesson "${l.titleEn}".exEn', e[2]);
        }
      }
      for (final d in p.dialogues) {
        check('${p.id} dialog "${d.titleEn}".titleEn', d.titleEn);
        check('${p.id} dialog "${d.titleEn}".noteEn', d.noteEn);
        for (final line in d.lines) {
          if (line.length > 2) {
            check('${p.id} dialog "${d.titleEn}".lineEn', line[2]);
          }
        }
      }
      for (final w in p.words) {
        check('${p.id} word ${w.t}.en', w.en);
      }
      for (final g in p.quiz) {
        check('${p.id} quiz "${g.stemEn}".stemEn', g.stemEn);
        check('${p.id} quiz "${g.stemEn}".explEn', g.explEn);
      }
    }

    for (final p in passages) {
      check('passage "${p.titleEn}".titleEn', p.titleEn);
      for (final line in p.lines) {
        if (line.length > 2) check('passage "${p.titleEn}".lineEn', line[2]);
      }
      for (final q in p.questions) {
        check('passage "${p.titleEn}" quiz.stemEn', q.stemEn);
        check('passage "${p.titleEn}" quiz.explEn', q.explEn);
      }
    }

    for (final d in drills) {
      check('drill ${d.tr}.en', d.en);
    }

    expect(leaks, isEmpty, reason: leaks.join('\n'));
  });
}
