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
  static const seed = Color(0xFFAD1457);
  static const defaultLocale = 'en';

  /// The store's standard terms of use. The privacy policy the app opens
  /// lives in AppConfig.privacyUrl; the old company-wide URL was dead and is
  /// gone so nobody copies the wrong one.
  static const termsUrl =
      'https://www.apple.com/legal/internet-services/itunes/dev/stdeula/';

  /// Questions per practice round. Editable.
  static const settings = [
    SettingDef('roundn', 'roundn', 10, 50, min: 5, dec: 0),
  ];
}
