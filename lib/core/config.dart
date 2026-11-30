import 'package:material_ui/material_ui.dart';

class SettingDef {
  const SettingDef(
    this.key,
    this.label,
    this.def,
    this.max, {
    this.min = 0,
    this.dec = 1,
  });
  final String key, label;
  final double def, min, max;
  final int dec;
}

/// Single source for app-wide values.
class AppConfig {
  static const packageName = 'com.roidnet.turkishforarabic';
  static const seed = Color(0xFF1F5F9E);
  static const defaultLocale = 'en';

  /// Questions per practice round. Editable.
  static const settings = [
    SettingDef('roundn', 'roundn', 10, 50, min: 5, dec: 0),
  ];
}
