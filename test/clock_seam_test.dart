import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// A page that reads DateTime.now() directly cannot be frozen by a test, so any
/// capture of it asserts the day it was run: a countdown moves a day per day, a
/// date column slides, and the frame goes red with no commit to blame. Every
/// read of the wall clock goes through `clock.now()` instead, which is the real
/// time in production and a fixed instant under `withClock` in a test.
///
/// This is the guard that keeps it a rule rather than a convention: a new call
/// site fails here instead of turning up as a frame nobody can explain.
void main() {
  test('lib/ reads the clock through the clock package, never DateTime.now()',
      () {
    final offenders = <String>[];
    for (final entity in Directory('lib').listSync(recursive: true)) {
      if (entity is! File || !entity.path.endsWith('.dart')) continue;
      if (entity.readAsStringSync().contains('DateTime.now()')) {
        offenders.add(entity.path);
      }
    }
    expect(offenders, isEmpty,
        reason: 'these files read the wall clock directly: '
            '${offenders.join(', ')}. Use clock.now() and import '
            'package:clock/clock.dart.');
  });

  // The same argument, for randomness. A screen that shuffles draws different
  // questions every run, so its capture is evidence of nothing: two runs of one
  // commit gave a lesson list and a quiz question in the same frame. The app
  // draws from rng() in core/rng.dart, which a capture can pin; a bare
  // Random() anywhere else puts that back. An explicitly seeded Random(n) is
  // deterministic by construction and is allowed.
  test('lib/ draws randomness through rng(), never a bare Random()', () {
    final bare = RegExp(r'Random\(\s*\)');
    final offenders = <String>[];
    for (final entity in Directory('lib').listSync(recursive: true)) {
      if (entity is! File || !entity.path.endsWith('.dart')) continue;
      if (entity.path.endsWith('core/rng.dart')) continue;
      for (final line in entity.readAsLinesSync()) {
        if (line.trimLeft().startsWith('//')) continue;
        if (bare.hasMatch(line)) {
          offenders.add('${entity.path}: ${line.trim()}');
        }
      }
    }
    expect(offenders, isEmpty,
        reason: 'these files draw an unseeded Random: ${offenders.join('; ')}. '
            'Use rng() from core/rng.dart so a capture can pin the seed.');
  });
}
