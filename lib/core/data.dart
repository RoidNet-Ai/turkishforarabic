/// Content entry point: the three courses, the graded reading texts, the
/// listening drills and the phrasebook.
///
/// Everything here is original content written for this app. It is parsed once
/// from the compact line format in [model.dart], so the content files stay
/// readable and a malformed line fails loudly in the tests.
library;

import 'course_a1.dart';
import 'course_a2.dart';
import 'course_everyday.dart';
import 'model.dart';

export 'course_a1.dart';
export 'course_a2.dart';
export 'course_everyday.dart';
export 'listening.dart';
export 'model.dart';
export 'reading.dart';

final packs = <Pack>[a1, a2, everyday];
