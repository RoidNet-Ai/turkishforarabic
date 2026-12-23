import 'package:clock/clock.dart';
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
    final n = clock.now();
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

  /// Videos one unit may reward in one day. Without a ceiling a user could
  /// watch their way through a small unit and never need Pro.
  static const grantsPerUnitPerDay = 3;

  static String _videoKey(String unit) => 'tfa_ad_videos_$unit';

  /// Videos still available today for [unit]. The screen asks this before it
  /// offers an ad, so no ad ever plays for nothing.
  static Future<int> grantsLeft(String unit) async {
    final prefs = await SharedPreferences.getInstance();
    final used = prefs.getString(_dayKey) == _today()
        ? (prefs.getInt(_videoKey(unit)) ?? 0)
        : 0;
    final left = grantsPerUnitPerDay - used;
    return left > 0 ? left : 0;
  }

  /// Paid items a video can still open in a unit with [cap] paid items of which
  /// [unlocked] are already open today. Zero means an ad buys nothing.
  static int roomFor(int cap, int unlocked) {
    final limit = cap > 1 ? cap - 1 : 0;
    final room = limit - unlocked;
    return room > 0 ? room : 0;
  }

  /// Adds one video's worth to [unit]. One paid item always stays locked, so a
  /// unit is never fully open without Pro, and at most [grantsPerUnitPerDay]
  /// videos count in one unit in one day.
  static Future<int> grant(String unit, int cap, {int per = perItem}) async {
    final prefs = await SharedPreferences.getInstance();
    final fresh = prefs.getString(_dayKey) == _today();
    final cur = fresh ? (prefs.getInt(_key(unit)) ?? 0) : 0;
    final used = fresh ? (prefs.getInt(_videoKey(unit)) ?? 0) : 0;
    if (used >= grantsPerUnitPerDay) return 0;
    final limit = cap > 1 ? cap - 1 : 0;
    final add = (limit - cur).clamp(0, per);
    if (add > 0) {
      await prefs.setString(_dayKey, _today());
      await prefs.setInt(_key(unit), cur + add);
      await prefs.setInt(_videoKey(unit), used + 1);
    }
    return add;
  }
}
