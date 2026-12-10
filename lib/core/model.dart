/// Content model for the courses, plus a small line format that keeps the
/// content files readable and short.
///
/// Every content block is plain text: one record per line, fields separated by
/// `|`. [parseLessons], [parseDialogs], [parseWords], [parseQuiz],
/// [parsePhrases], [parseDrills] and [parsePassages] turn a block into typed
/// objects once, at startup. An unknown line makes the parse fail loudly in
/// tests instead of shipping a blank screen.
library;

/// One letter of the Turkish alphabet with the closest Arabic sound.
class Letter {
  const Letter(
    this.up,
    this.lo,
    this.en,
    this.ar,
    this.ex,
    this.exAr,
    this.exEn,
  );

  /// Uppercase letter; a `|` splits a variant pair (İ|i, I|ı).
  final String up;

  /// Lowercase letter, empty for the letters that have no case.
  final String lo;
  final String en, ar;

  /// Example word that uses the letter, and its meaning.
  final String ex, exAr, exEn;
}

/// One lesson: an explanation in Arabic and English, an optional rule table,
/// example sentences, and the mistake Arabic speakers usually make.
class Lesson {
  const Lesson({
    required this.titleEn,
    required this.titleAr,
    required this.unit,
    required this.unitEn,
    required this.unitAr,
    this.en = const [],
    this.ar = const [],
    this.table = const [],
    this.ex = const [],
    this.tipEn = '',
    this.tipAr = '',
  });
  final String titleEn, titleAr;
  final int unit;
  final String unitEn, unitAr;
  final List<String> en, ar;

  /// Rows of a rule table; each row is 2 or 3 cells.
  final List<List<String>> table;

  /// [Turkish, Arabic, English].
  final List<List<String>> ex;
  final String tipEn, tipAr;
}

class Dialog {
  const Dialog(
    this.titleEn,
    this.titleAr,
    this.lines, {
    this.noteEn = '',
    this.noteAr = '',
  });
  final String titleEn, titleAr;

  /// [Turkish, Arabic, English].
  final List<List<String>> lines;
  final String noteEn, noteAr;
}

/// A word with an example sentence that shows it in use.
class Word {
  const Word(this.t, this.ar, this.en, this.topic, [this.ex = '', this.exAr = '']);
  final String t, ar, en, topic;
  final String ex, exAr;
}

/// A grammar question with four options and an explanation.
class Gq {
  const Gq(
    this.stemEn,
    this.stemAr,
    this.opts,
    this.ok,
    this.explEn,
    this.explAr,
  );
  final String stemEn, stemAr, explEn, explAr;
  final List<String> opts;
  final int ok;
}

/// A phrasebook line.
class Phrase {
  const Phrase(this.t, this.ar, this.en, this.topic);
  final String t, ar, en, topic;
}

/// A short reading text with sentence-level translation and questions.
class Passage {
  const Passage(
    this.titleEn,
    this.titleAr,
    this.level,
    this.lines,
    this.questions,
  );
  final String titleEn, titleAr;

  /// 1 = A1, 2 = A2, 3 = B1.
  final int level;

  /// [Turkish, Arabic, English].
  final List<List<String>> lines;
  final List<Gq> questions;
}

/// A listening drill: one Turkish sentence read aloud, three meanings.
class Drill {
  const Drill(this.tr, this.opts, this.ok, this.en);
  final String tr;
  final List<String> opts;
  final int ok;
  final String en;
}

class Pack {
  const Pack(
    this.id,
    this.nameEn,
    this.nameAr,
    this.nameTr,
    this.sourceNote,
    this.letters,
    this.lessons,
    this.dialogues,
    this.words,
    this.quiz,
  );
  final String id, nameEn, nameAr, nameTr, sourceNote;
  final List<Letter> letters;
  final List<Lesson> lessons;
  final List<Dialog> dialogues;
  final List<Word> words;
  final List<Gq> quiz;
}

// ---------------------------------------------------------------- parsing

List<String> _split(String line, int fields, String where) {
  final parts = line.split('|');
  if (parts.length != fields) {
    throw ArgumentError('$where: expected $fields fields, got ${parts.length}: $line');
  }
  for (final p in parts) {
    if (p.trim().isEmpty) throw ArgumentError('$where: empty field: $line');
  }
  return [for (final p in parts) p.trim()];
}

List<String> _opts(String raw) => [for (final o in raw.split('~')) o.trim()];

/// Parses `=== lesson` blocks.
List<Lesson> parseLessons(String raw) {
  final out = <Lesson>[];
  var titleEn = '', titleAr = '';
  var unit = 0, unitEn = '', unitAr = '';
  final en = <String>[], ar = <String>[], table = <List<String>>[], ex = <List<String>>[];
  var tipEn = '', tipAr = '';

  void flush() {
    if (titleEn.isEmpty) return;
    out.add(
      Lesson(
        titleEn: titleEn,
        titleAr: titleAr,
        unit: unit,
        unitEn: unitEn,
        unitAr: unitAr,
        en: List.of(en),
        ar: List.of(ar),
        table: List.of(table),
        ex: List.of(ex),
        tipEn: tipEn,
        tipAr: tipAr,
      ),
    );
    titleEn = '';
    titleAr = '';
    unit = 0;
    unitEn = '';
    unitAr = '';
    en.clear();
    ar.clear();
    table.clear();
    ex.clear();
    tipEn = '';
    tipAr = '';
  }

  for (final line in raw.trim().split('\n')) {
    final l = line.trim();
    if (l.isEmpty) continue;
    if (l == '=== lesson') {
      flush();
      continue;
    }
    final tag = l.contains('|') ? l.substring(0, l.indexOf('|')) : l;
    switch (tag) {
      case 'title':
        final f = _split(l, 3, 'lesson title');
        titleEn = f[1];
        titleAr = f[2];
      case 'unit':
        final f = _split(l, 4, 'lesson unit');
        unit = int.parse(f[1]);
        unitAr = f[2];
        unitEn = f[3];
      case 'en':
        en.add(l.substring(3).trim());
      case 'ar':
        ar.add(l.substring(3).trim());
      case 'tb':
        table.add([for (final c in l.substring(3).split('|')) c.trim()]);
      case 'ex':
        final f = _split(l, 4, 'lesson example');
        ex.add([f[1], f[2], f[3]]);
      case 'tip':
        final f = _split(l, 3, 'lesson tip');
        tipEn = f[1];
        tipAr = f[2];
      default:
        throw ArgumentError('lesson: unknown line: $l');
    }
  }
  flush();
  return out;
}

List<Dialog> parseDialogs(String raw) {
  final out = <Dialog>[];
  var titleEn = '', titleAr = '', noteEn = '', noteAr = '';
  final lines = <List<String>>[];
  void flush() {
    if (titleEn.isEmpty) return;
    out.add(
      Dialog(
        titleEn,
        titleAr,
        List.of(lines),
        noteEn: noteEn,
        noteAr: noteAr,
      ),
    );
    titleEn = '';
    titleAr = '';
    noteEn = '';
    noteAr = '';
    lines.clear();
  }

  for (final line in raw.trim().split('\n')) {
    final l = line.trim();
    if (l.isEmpty) continue;
    if (l == '=== dialog') {
      flush();
      continue;
    }
    final tag = l.contains('|') ? l.substring(0, l.indexOf('|')) : l;
    switch (tag) {
      case 'title':
        final f = _split(l, 3, 'dialog title');
        titleEn = f[1];
        titleAr = f[2];
      case 'note':
        final f = _split(l, 3, 'dialog note');
        noteEn = f[1];
        noteAr = f[2];
      case 'ln':
        final f = _split(l, 4, 'dialog line');
        lines.add([f[1], f[2], f[3]]);
      default:
        throw ArgumentError('dialog: unknown line: $l');
    }
  }
  flush();
  return out;
}

List<Word> parseWords(String raw, {String topic = ''}) => [
  for (final line in raw.trim().split('\n'))
    if (line.trim().isNotEmpty)
      _word(line.trim(), topic),
];

Word _word(String line, String topic) {
  final f = line.split('|');
  if (f.length < 4) throw ArgumentError('word: expected 4+ fields: $line');
  return Word(
    f[0].trim(),
    f[1].trim(),
    f[2].trim(),
    topic.isEmpty ? f[3].trim() : topic,
    f.length > 4 ? f[4].trim() : '',
    f.length > 5 ? f[5].trim() : '',
  );
}

List<Phrase> parsePhrases(String topic, String raw) => [
  for (final line in raw.trim().split('\n'))
    if (line.trim().isNotEmpty) _phrase(topic, line.trim()),
];

Phrase _phrase(String topic, String line) {
  final f = _split(line, 3, 'phrase');
  return Phrase(f[0], f[1], f[2], topic);
}

List<Gq> parseQuiz(String raw) {
  final out = <Gq>[];
  for (final line in raw.trim().split('\n')) {
    final l = line.trim();
    if (l.isEmpty) continue;
    final f = l.split('|');
    if (f.length != 7) throw ArgumentError('quiz: expected 7 fields: $l');
    final raw = _opts(f[3]);
    final at = int.parse(f[4]);
    if (at < 0 || at >= raw.length) {
      throw ArgumentError('quiz: answer $at outside ${raw.length} options: $l');
    }
    // Rotate the options so the answer is not always in the same slot. The
    // author writes the right answer first; the shift spreads it evenly.
    final shift = out.length % raw.length;
    final opts = <String>[...raw.sublist(shift), ...raw.sublist(0, shift)];
    final ok = (at - shift + opts.length) % opts.length;
    out.add(Gq(f[1].trim(), f[2].trim(), opts, ok, f[5].trim(), f[6].trim()));
  }
  return out;
}

List<Drill> parseDrills(String raw) {
  final out = <Drill>[];
  for (final line in raw.trim().split('\n')) {
    final l = line.trim();
    if (l.isEmpty) continue;
    final f = l.split('|');
    if (f.length != 4) throw ArgumentError('drill: expected 4 fields: $l');
    final opts = _opts(f[1]);
    final ok = int.parse(f[2]);
    if (ok < 0 || ok >= opts.length) {
      throw ArgumentError('drill: answer $ok outside ${opts.length} options: $l');
    }
    out.add(Drill(f[0].trim(), opts, ok, f[3].trim()));
  }
  return out;
}

List<Passage> parsePassages(String raw) {
  final out = <Passage>[];
  var titleEn = '', titleAr = '';
  var level = 1;
  final lines = <List<String>>[];
  final qs = <Gq>[];
  void flush() {
    if (titleEn.isEmpty) return;
    out.add(Passage(titleEn, titleAr, level, List.of(lines), List.of(qs)));
    titleEn = '';
    titleAr = '';
    level = 1;
    lines.clear();
    qs.clear();
  }

  for (final line in raw.trim().split('\n')) {
    final l = line.trim();
    if (l.isEmpty) continue;
    if (l == '=== passage') {
      flush();
      continue;
    }
    final tag = l.contains('|') ? l.substring(0, l.indexOf('|')) : l;
    switch (tag) {
      case 'title':
        final f = _split(l, 3, 'passage title');
        titleEn = f[1];
        titleAr = f[2];
      case 'level':
        level = int.parse(l.substring(6).trim());
      case 'ln':
        final f = _split(l, 4, 'passage line');
        lines.add([f[1], f[2], f[3]]);
      case 'q':
        final f = l.split('|');
        if (f.length != 7) throw ArgumentError('passage q: expected 7 fields: $l');
        qs.addAll(parseQuiz('q|${f.sublist(1).join('|')}'));
      default:
        throw ArgumentError('passage: unknown line: $l');
    }
  }
  flush();
  return out;
}
