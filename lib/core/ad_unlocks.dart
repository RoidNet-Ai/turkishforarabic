import 'package:shared_preferences/shared_preferences.dart';

/// Opt-in rewarded unlocks, per section, for the rest of the day.
///
/// One completed video is worth [perItem] item in a lesson, dialogue or
/// phrase-topic section, and [perQuestions] questions in a quiz, and videos
/// stack. Each section keeps its own counter, so a video watched on a locked
/// lesson can never open a quiz question, and a quiz video can never open a
/// lesson.
class AdUnlocks {
  AdUnlocks._();

  /// One content item (lesson, dialogue, phrase topic) per video.
  static const perItem = 1;

  /// Ten questions per video in a question bank.
  static const perQuestions = 10;

  static const _dayKey = 'tfa_ad_unlock_day';

  static String _today() {
    final n = DateTime.now();
    return '${n.year}-${n.month}-${n.day}';
  }

  static String _key(String unit) => 'tfa_ad_unlock_n_$unit';

  /// Today's counts for [units]; empty after midnight.
  static Future<Map<String, int>> load(Iterable<String> units) async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getString(_dayKey) != _today()) return <String, int>{};
    return {for (final u in units) u: prefs.getInt(_key(u)) ?? 0};
  }

  static Future<int> of(String unit) async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getString(_dayKey) != _today()) return 0;
    return prefs.getInt(_key(unit)) ?? 0;
  }

  /// Adds one video's worth to [unit], never past [cap]; returns what it added.
  static Future<int> grant(String unit, int cap, {int per = perItem}) async {
    final prefs = await SharedPreferences.getInstance();
    final cur = prefs.getString(_dayKey) == _today()
        ? (prefs.getInt(_key(unit)) ?? 0)
        : 0;
    final add = (cap - cur).clamp(0, per);
    if (add > 0) {
      await prefs.setString(_dayKey, _today());
      await prefs.setInt(_key(unit), cur + add);
    }
    return add;
  }
}
