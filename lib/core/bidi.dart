/// Keeps Latin (Turkish) words readable inside right-to-left Arabic text.
/// Wraps each run of Latin words in a left-to-right isolate, and leaves any
/// run that is already isolated untouched.
final _run = RegExp(
  '\u2066[^\u2069]*\u2069|'
  r"[A-Za-zÇĞİÖŞÜçğıöşüÂÎÛâîû][A-Za-zÇĞİÖŞÜçğıöşüÂÎÛâîû0-9]*(?:['’\-][A-Za-zÇĞİÖŞÜçğıöşüÂÎÛâîû0-9]+)*"
  r"(?: +[A-Za-zÇĞİÖŞÜçğıöşüÂÎÛâîû][A-Za-zÇĞİÖŞÜçğıöşüÂÎÛâîû0-9]*(?:['’\-][A-Za-zÇĞİÖŞÜçğıöşüÂÎÛâîû0-9]+)*)*",
);

final _arabic = RegExp('[\u0600-\u06FF]');

String isolate(String text) => !_arabic.hasMatch(text)
    ? text
    : text.replaceAllMapped(_run, (m) {
        final g = m[0]!;
        return g.startsWith('\u2066') ? g : '\u2066$g\u2069';
      });
