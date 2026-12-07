import 'package:shared_preferences/shared_preferences.dart';

import 'config.dart';

/// On-device settings. Nothing leaves the phone.
class Store {
  Store(this._p);
  final SharedPreferences _p;
  static Future<Store> open() async =>
      Store(await SharedPreferences.getInstance());

  String get locale => _p.getString('locale') ?? AppConfig.defaultLocale;
  Future<void> setLocale(String v) => _p.setString('locale', v);

  /// Editable numeric setting. [def] is only a typical starting value.
  double d(String key, double def) => _p.getDouble(key) ?? def;
  Future<void> setD(String key, double v) => _p.setDouble(key, v);

  bool flag(String key) => _p.getBool(key) ?? false;
  Future<void> setFlag(String key, bool v) => _p.setBool(key, v);
}
