import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'strings.dart';

/// The device language when the app has a table for it, otherwise [fallback].
String deviceDefaultLocale(String fallback, {List<Locale>? device}) {
  for (final l in device ?? WidgetsBinding.instance.platformDispatcher.locales) {
    if (kLocales.contains(l.languageCode)) return l.languageCode;
  }
  return fallback;
}

/// On-device settings and progress. Nothing leaves the phone.
class Store extends ChangeNotifier {
  Store(this._p);
  final SharedPreferences _p;
  SharedPreferences get prefs => _p;
  static Future<Store> open() async =>
      Store(await SharedPreferences.getInstance());

  /// The saved choice, or the device language before the user has picked one:
  /// the app ships an Arabic UI, so an Arabic phone must open in Arabic
  /// instead of falling back to English.
  /// The audience is Arabic speakers, so when the device language is not one
  /// the app ships the Arabic UI is the right default, not English.
  String get locale => _p.getString('locale') ?? deviceDefaultLocale('ar');
  Future<void> setLocale(String v) async {
    await _p.setString('locale', v);
    notifyListeners();
  }

  /// 'system', 'light' or 'dark'.
  String get themeMode => _p.getString('theme_mode') ?? 'system';
  Future<void> setThemeMode(String v) async {
    await _p.setString('theme_mode', v);
    notifyListeners();
  }

  double get textScale => d('text_scale', 1.0).clamp(0.85, 1.4);
  Future<void> setTextScale(double v) async {
    await setD('text_scale', v);
    notifyListeners();
  }

  /// Speech speed for Turkish audio, 0.2 (slow) to 0.7 (fast).
  double get speechRate => d('tts_rate', 0.45).clamp(0.2, 0.7);
  Future<void> setSpeechRate(double v) => setD('tts_rate', v);

  bool get autoSpeak => _p.getBool('auto_speak') ?? true;
  Future<void> setAutoSpeak(bool v) => setFlag('auto_speak', v);

  bool get onboarded => flag('onboarded');
  Future<void> setOnboarded() => setFlag('onboarded', true);

  /// Words or questions practised per day to reach the daily goal.
  int get dailyGoal => d('daily_goal', 10).toInt();
  Future<void> setDailyGoal(int v) => setD('daily_goal', v.toDouble());

  /// Learner level chosen in the introduction: 0 beginner, 1 some Turkish.
  int get level => d('level', 0).toInt();

  /// Editable numeric setting. [def] is only a typical starting value.
  double d(String key, double def) => _p.getDouble(key) ?? def;
  Future<void> setD(String key, double v) => _p.setDouble(key, v);

  bool flag(String key) => _p.getBool(key) ?? false;
  Future<void> setFlag(String key, bool v) => _p.setBool(key, v);

  /// Items answered on [day] (days since epoch).
  int activity(int day) => d('act_$day', 0).toInt();
  Future<void> addActivity(int day, [int n = 1]) async {
    await setD('act_$day', (activity(day) + n).toDouble());
    notifyListeners();
  }

  /// Consecutive days with activity, ending today (or yesterday if today has
  /// none yet, so the streak does not read as lost before the day is over).
  int streak(int day) {
    var n = 0;
    var x = activity(day) > 0 ? day : day - 1;
    while (activity(x) > 0) {
      n++;
      x--;
    }
    return n;
  }

  /// Erases progress and activity but keeps settings and the Pro flag.
  Future<void> resetProgress() async {
    for (final k in _p.getKeys().toList()) {
      if (RegExp(r'^(b_|d_|seen_|act_|fc_|ph_|fav_)').hasMatch(k)) {
        await _p.remove(k);
      }
    }
    notifyListeners();
  }
}
