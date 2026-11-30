import 'dart:math';

import 'data.dart';
import 'store.dart';

/// Skills: 0 word -> Arabic (choice), 1 Arabic -> word (choice),
/// 2 Arabic -> word (typed), 3 grammar quiz (items are quiz indexes).
const skillCount = 4;
const intervals = [0, 1, 3, 7, 21]; // Leitner box -> days until next review

int today(DateTime d) =>
    DateTime.utc(d.year, d.month, d.day).millisecondsSinceEpoch ~/ 86400000;

String bk(String p, int i, int sk) => 'b_${p}_${i}_$sk';
String dk(String p, int i, int sk) => 'd_${p}_${i}_$sk';

int boxOf(Store st, String p, int i, int sk) => st.d(bk(p, i, sk), -1).toInt();
bool seen(Store st, String p, int i, int sk) => boxOf(st, p, i, sk) >= 0;
bool isDue(Store st, String p, int i, int sk, int day) =>
    seen(st, p, i, sk) && st.d(dk(p, i, sk), 0) <= day;

int itemCount(Pack p, int sk) => sk == 3 ? p.quiz.length : p.words.length;

Future<void> record(Store st, String p, int i, int sk, bool ok, int day) async {
  final b = boxOf(st, p, i, sk);
  final nb = ok ? min(4, (b < 0 ? 0 : b) + 1) : 0;
  await st.setD(bk(p, i, sk), nb.toDouble());
  await st.setD(dk(p, i, sk), (day + intervals[nb]).toDouble());
}

/// Picks [n] items for [sk]: due first, then new, then the rest.
List<int> pickSession(
  Store st,
  Pack p,
  int sk,
  List<int> pool,
  int n,
  int day,
  Random rnd,
) {
  final due = [
    for (final i in pool)
      if (isDue(st, p.id, i, sk, day)) i,
  ]..shuffle(rnd);
  final fresh = [
    for (final i in pool)
      if (!seen(st, p.id, i, sk)) i,
  ]..shuffle(rnd);
  final rest = [
    for (final i in pool)
      if (seen(st, p.id, i, sk) && !isDue(st, p.id, i, sk, day)) i,
  ]..shuffle(rnd);
  return [...due, ...fresh, ...rest].take(n).toList();
}

/// Four word indexes including [answer], distinct by the shown text.
/// Prefers words of the same topic as distractors.
List<int> options(Pack p, int answer, String Function(Word) text, Random rnd) {
  final a = p.words[answer];
  final same = [
    for (var i = 0; i < p.words.length; i++)
      if (i != answer && p.words[i].topic == a.topic) i,
  ]..shuffle(rnd);
  final other = [
    for (var i = 0; i < p.words.length; i++)
      if (i != answer && p.words[i].topic != a.topic) i,
  ]..shuffle(rnd);
  final out = <int>[answer];
  final texts = {text(a)};
  for (final i in [...same, ...other]) {
    if (out.length == 4) break;
    if (texts.add(text(p.words[i]))) out.add(i);
  }
  out.shuffle(rnd);
  return out;
}

const _fold = {
  'ç': 'c',
  'ş': 's',
  'ğ': 'g',
  'ö': 'o',
  'ü': 'u',
  'ı': 'i',
  'â': 'a',
  'î': 'i',
  'û': 'u',
  'é': 'e',
  'á': 'a',
  'í': 'i',
  'ó': 'o',
  'ú': 'u',
};

/// Lenient match for typed answers: ignores case, spaces, punctuation, Arabic
/// marks and Turkish diacritics (so "cay" matches "çay").
String norm(String s) {
  final b = StringBuffer();
  for (final r in s.toLowerCase().runes) {
    if (r >= 0x064B && r <= 0x065F) continue;
    var c = String.fromCharCode(r);
    c = _fold[c] ?? c;
    if ('أإآ'.contains(c)) c = 'ا';
    if (c == 'ى') c = 'ي';
    if (c == 'ة') c = 'ه';
    final u = c.codeUnitAt(0);
    final ok =
        (u >= 0x30 && u <= 0x39) ||
        (u >= 0x61 && u <= 0x7a) ||
        (u >= 0x0600 && u <= 0x06FF);
    if (ok) b.write(c);
  }
  return b.toString();
}

bool typedOk(String input, String answer) =>
    norm(input).isNotEmpty && norm(input) == norm(answer);
