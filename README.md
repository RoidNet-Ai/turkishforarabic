# Turkish for Arabic Speakers (com.roidnet.turkishforarabic)

Engine for "learn language X from Arabic" apps. First pack: Turkish, in two courses (A1 and A2-B1), counted from lib/core/data.dart: 16 lessons (10 + 6), 11 dialogues (6 + 5), 213 words (126 + 87), 48 grammar questions (24 + 24), 29 A1 letters plus 6 extra sound entries in A2-B1. Arabic UI explains grammar, sounds and contrasts; EN UI too. Practice: word to meaning, meaning to word, typed (accents ignored), grammar quiz; Leitner spaced repetition (0/1/3/7/21 days), progress per mode. Pack data is one `Pack` object in lib/core/data.dart, so French, German, Italian, Russian, Korean, Japanese, Chinese packs are added as more `Pack`s. Offline, nothing leaves the device. Independent app.

CONTENT: original, written from the author's own knowledge. NOT checked against a fetched reference (TDK or a published grammar) in this version: spot-check before release.

Not yet built (thin): audio, more lessons beyond A1, past and future tenses, cases beyond locative/ablative/accusative, reading texts, further packs.

Local checks: flutter analyze, flutter test (9 tests incl. quiz rules: 4 unique options, even answer slots, longest-answer share). Screenshots: STORE_SHOTS=1 flutter test test/store_screenshots_test.dart.

## RevenueCat keys
Public RevenueCat SDK keys (not secrets) are in `revenuecat.dart_defines.json`. Build with `flutter build ... --dart-define-from-file=revenuecat.dart_defines.json`; the code reads `RC_IOS_KEY` / `RC_ANDROID_KEY` via `String.fromEnvironment`. For CI, pass the same two values as dart-defines.

## Unexplained cancellations (2026-12-10)

Two screenshot runs were cancelled seconds after dispatch, with zero steps run:
48550258083 (dispatched 12:53Z, cancelled 13:08Z) and 48562871613 (dispatched
14:01Z, cancelled 14:16Z). Every other run in this repo is dispatched by the
same account, so this is an explicit cancel from something holding that token.

Checked, so nobody has to check again: no `concurrency:` block exists in any
workflow in this repo, at HEAD or on any commit a run was dispatched from, and
`cancel-in-progress` appears in this repo's history only in
`android_release.yml`, on its own group. A second dispatch does not kill the
first: 48566469378 and a probe dispatched 39 seconds later both stayed alive.

It remains unexplained. If a run is cancelled again with zero steps, note the id
here before re-dispatching, and check whether the token has been shared with
anything new.
