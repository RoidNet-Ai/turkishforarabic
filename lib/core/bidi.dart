/// Keeps each script readable inside a line written in the other one.
///
/// Turkish is Latin and left-to-right, Arabic is right-to-left. A line that
/// mixes them (a Turkish example inside an Arabic explanation, or an Arabic
/// translation inside the English interface) needs the minority script
/// isolated, otherwise numbers, punctuation and word order jump around.
library;

/// True when [text] contains Arabic script. Used to keep Arabic out of the
/// English interface: a tip written only for an Arabic speaker is dropped in
/// English mode instead of appearing half-translated.
bool hasArabicScript(String text) =>
    RegExp('[\u0600-\u06FF\u0750-\u077F\uFB50-\uFDFF\uFE70-\uFEFF]')
        .hasMatch(text);

/// Left-to-right isolate.
const _lri = '\u2066';
const _pdi = '\u2069';

/// Right-to-left embedding (for Arabic inside a Latin paragraph).
const _rle = '\u202B';
const _pdf = '\u202C';

const _tr = r'ÇĞİÖŞÜçğıöşüÂÎÛâîû';
const _latin = '[A-Za-z$_tr]';
const _word = '$_latin[A-Za-z0-9$_tr]*(?:[\'’\\-][A-Za-z0-9$_tr]+)*';

/// A run of Latin words, with the spaces between them, or one already
/// isolated run (so a second pass changes nothing).
final _latinRun = RegExp('$_lri[^$_pdi]*$_pdi|$_word(?: +$_word)*');

/// A run of Arabic words, with the spaces between them, or one already
/// embedded run (so a second pass changes nothing).
final _arabicRun = RegExp(
  '$_rle[^$_pdf]*$_pdf|'
  '[\u0600-\u06FF\u0750-\u077F\uFB50-\uFDFF\uFE70-\uFEFF]'
  '(?:[ \u0600-\u06FF\u0750-\u077F\uFB50-\uFDFF\uFE70-\uFEFF]*'
  '[\u0600-\u06FF\u0750-\u077F\uFB50-\uFDFF\uFE70-\uFEFF])?',
);

final _arabic = RegExp('[\u0600-\u06FF]');
final _latinChar = RegExp(_latin);

bool hasArabic(String s) => _arabic.hasMatch(s);
bool hasLatin(String s) => _latinChar.hasMatch(s);

/// True when the line should be laid out right-to-left: it holds Arabic and
/// more Arabic letters than Latin ones.
bool arabicFirst(String s) {
  if (!hasArabic(s)) return false;
  var ar = 0, la = 0;
  for (final r in s.runes) {
    if (r >= 0x0600 && r <= 0x06FF) ar++;
    if ((r >= 0x41 && r <= 0x5A) || (r >= 0x61 && r <= 0x7A)) la++;
  }
  return ar >= la;
}

/// A Turkish form as it appears inside an Arabic sentence. A suffix list
/// writes each form with a leading hyphen (-um, -sun), so the hyphen belongs to
/// the item, not to the Arabic text around it.
final _latinItem = RegExp('-?$_word');

/// A list of Turkish forms separated by Arabic or Latin commas. Isolating each
/// item on its own is not enough: every isolate is neutral to the surrounding
/// right-to-left paragraph, so the items are placed right to left and the list
/// reads backwards. The whole list has to be one left-to-right run.
final _latinList = RegExp(
  '(?:$_latinItem|\u2014)'
  '(?:[ \u00A0]*[\u060C,][ \u00A0]*(?:$_latinItem|\u2014))+',
);

/// Wraps each run of Latin words in a left-to-right isolate. Runs that are
/// already isolated are left alone, so the call is idempotent. A list of forms
/// joined by commas is isolated as one run, so it keeps the order it was
/// written in.
String isolate(String text) {
  if (!hasArabic(text)) return text;
  // Strip the markers this function adds before adding them again, so a second
  // pass over the same line produces the same line.
  final listed = text
      .replaceAll(_lri, '')
      .replaceAll(_pdi, '')
      .replaceAllMapped(_latinList, (m) => '$_lri${m[0]}$_pdi');
  return listed.replaceAllMapped(_latinRun, (m) {
    final g = m[0]!;
    return g.startsWith(_lri) ? g : '$_lri$g$_pdi';
  });
}

/// Wraps each run of Arabic words in a right-to-left embedding, for Arabic
/// shown inside a left-to-right line.
String arEmbed(String text) => !hasArabic(text)
    ? text
    : text.replaceAllMapped(_arabicRun, (m) {
        final g = m[0]!;
        return g.startsWith(_rle) ? g : '$_rle$g$_pdf';
      });

/// The text with the minority script isolated, chosen by which script leads.
String bidi(String text) {
  if (!hasArabic(text) || !hasLatin(text)) return text;
  return arabicFirst(text) ? isolate(text) : arEmbed(text);
}
