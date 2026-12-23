import 'dart:math';

/// The one place this app draws random numbers from.
///
/// The practice and flashcard screens shuffle questions and answer options, so a
/// capture of them draws whatever the generator produced that run: two runs of
/// the same commit gave a lesson list in one and a quiz question in the other,
/// which makes the frame evidence of nothing. `pinRng` fixes the seed for a
/// capture; production keeps the unseeded generator, so nothing a user sees
/// changes.
Random? _pinned;

/// The generator the app draws from.
Random rng() => _pinned ??= Random();

/// Fix the seed, for a capture that has to draw the same screens every time.
void pinRng(int seed) => _pinned = Random(seed);

/// Back to the real generator.
void unpinRng() => _pinned = null;
