import 'package:shared_preferences/shared_preferences.dart';

/// Opt-in rewarded unlocks: each completed video opens [perVideo] more items of
/// one pack for the rest of the day, and they stack. The same count is what the
/// practice screen adds to its daily allowance, so a video means one thing
/// whether it is watched from a lock row or from inside a round.
class AdUnlocks {
  AdUnlocks._();

  static const perVideo = 10;
  static const _dayKey = 'tfa_ad_unlock_day';

  static String _today() {
    final n = DateTime.now();
    return '${n.year}-${n.month}-${n.day}';
  }

  static String _key(String packId) => 'tfa_ad_unlock_n_$packId';

  /// Today's counts for [packIds]; empty after midnight.
  static Future<Map<String, int>> load(Iterable<String> packIds) async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getString(_dayKey) != _today()) return <String, int>{};
    return {for (final id in packIds) id: prefs.getInt(_key(id)) ?? 0};
  }

  static Future<int> of(String packId) async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getString(_dayKey) != _today()) return 0;
    return prefs.getInt(_key(packId)) ?? 0;
  }

  /// Adds one video's worth for today, never past [cap]; returns what it added.
  static Future<int> grant(String packId, int cap) async {
    final prefs = await SharedPreferences.getInstance();
    final cur = prefs.getString(_dayKey) == _today()
        ? (prefs.getInt(_key(packId)) ?? 0)
        : 0;
    final add = (cap - cur).clamp(0, perVideo);
    if (add > 0) {
      await prefs.setString(_dayKey, _today());
      await prefs.setInt(_key(packId), cur + add);
    }
    return add;
  }
}
