import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:turkishforarabic/core/bidi.dart';
import 'package:turkishforarabic/core/strings.dart';

/// Visual x of the first character of [token] in [text], laid out the way the
/// app lays an Arabic screen out. Only relative positions are used, so the
/// answer does not depend on which font the test engine picks.
double _x(String text, String token) {
  final painter = TextPainter(
    text: TextSpan(text: text, style: const TextStyle(fontSize: 16)),
    textDirection: TextDirection.rtl,
  )..layout(maxWidth: 4000);
  final at = text.indexOf(token);
  expect(at, isNot(-1), reason: 'the token has to be in the line at all');
  final boxes = painter.getBoxesForSelection(
    TextSelection(baseOffset: at, extentOffset: at + 1),
  );
  return boxes.first.left;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // The line as the A1 course writes it (lib/core/course_a1.dart, the present
  // continuous lesson). A learner reads the endings in the order given.
  const endings = 'اللواحق: -um، -sun، -uz، -sunuz، -lar.';

  test('a list of Turkish endings keeps its order inside an Arabic line', () {
    final shown = S('ar').a(endings);
    expect(
      _x(shown, '-um') < _x(shown, '-lar'),
      isTrue,
      reason: 'the first ending listed has to be the first one read: -um '
          'starts the list and -lar ends it',
    );
  });

  test('the list with the dash placeholder also keeps its order', () {
    const withDash = 'اللواحق: -um، -sun، —، -uz، -sunuz، -lar.';
    final shown = S('ar').a(withDash);
    expect(_x(shown, '-um') < _x(shown, '-lar'), isTrue);
  });

  test('a Turkish example word inside an Arabic sentence stays whole', () {
    const line = 'قل cam أي زجاج.';
    final shown = S('ar').a(line);
    expect(shown.contains('\u2066cam\u2069'), isTrue);
    expect(_x(shown, 'cam') < _x(shown, 'قل'), isTrue,
        reason: 'an isolated Latin word sits in its own left-to-right run');
  });

  test('isolating twice changes nothing', () {
    for (final line in [endings, 'قل cam أي زجاج.', 'ben (أنا)، sen (أنت)']) {
      expect(isolate(isolate(line)), isolate(line));
    }
  });

  test('every content surface prints content text through the accessor', () {
    final surfaces = Directory('lib/features')
        .listSync()
        .whereType<File>()
        .where((f) => f.path.endsWith('.dart'));
    final content = RegExp(
      r'\b(w\.(t|ar|en|exAr|exEn)|l\.(ar|en|exAr|exEn|titleAr|titleEn)'
      r'|d\.(lines|noteAr|noteEn)|p\.lines|q\.(stemAr|stemEn|explAr|explEn)'
      r'|opts\[|\.inf)\b',
    );
    final offenders = <String>[];
    for (final f in surfaces) {
      final lines = f.readAsLinesSync();
      for (var i = 0; i < lines.length; i++) {
        if (!content.hasMatch(lines[i])) continue;
        final window = lines.sublist(i, (i + 3).clamp(0, lines.length)).join(' ');
        if (!RegExp(r's\.(a|t|f|b)\(').hasMatch(window)) {
          offenders.add('${f.path}:${i + 1}: ${lines[i].trim()}');
        }
      }
    }
    expect(offenders, isEmpty,
        reason: 'content text reaches the screen only through S.a/S.t/S.f, '
            'which isolate the minority script');
  });
}
