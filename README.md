# Turkish for Arabic Speakers (com.roidnet.turkishforarabic)

Engine for "learn language X from Arabic" apps. First pack: Turkish. Arabic UI explains grammar, sounds and contrasts; EN UI too. 29 letters with closest Arabic sound, 10 graded lessons (vowel harmony, greetings, to-be suffixes, plurals and no articles, mi questions, -yor, -de/-den, possession, object ending, var/yok and negation), 6 dialogues, 126 words in 11 topics, 24 grammar questions. Practice: word to meaning, meaning to word, typed (accents ignored), grammar quiz; Leitner spaced repetition (0/1/3/7/21 days), progress per mode. Pack data is one `Pack` object in lib/core/data.dart, so French, German, Italian, Russian, Korean, Japanese, Chinese packs are added as more `Pack`s. Offline, nothing leaves the device. Arabic unreviewed by a native speaker. Independent app.

CONTENT: original, written from the author's own knowledge. NOT checked against a fetched reference (TDK or a published grammar) in this version: spot-check before release.

Not yet built (thin): audio, more lessons beyond A1, past and future tenses, cases beyond locative/ablative/accusative, reading texts, further packs.

Local checks: flutter analyze, flutter test (9 tests incl. quiz rules: 4 unique options, even answer slots, longest-answer share). Screenshots: STORE_SHOTS=1 flutter test test/store_screenshots_test.dart.

## RevenueCat keys
Public RevenueCat SDK keys (not secrets) are in `revenuecat.dart_defines.json`. Build with `flutter build ... --dart-define-from-file=revenuecat.dart_defines.json`; the code reads `RC_IOS_KEY` / `RC_ANDROID_KEY` via `String.fromEnvironment`. For CI, pass the same two values as dart-defines.
