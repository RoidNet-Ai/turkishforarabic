import 'package:material_ui/material_ui.dart';

import 'config.dart';

/// The app's visual identity: a deep rose and warm cream palette, rounded
/// cards, and one type family (Cairo) for both Arabic and Turkish so mixed
/// lines keep one baseline and one size.
class AppTheme {
  AppTheme._();

  static const page = Color(0xFFFBF3F6);
  static const heroStart = Color(0xFF5E0B2F);
  static const heroMid = Color(0xFFAD1457);
  static const heroEnd = Color(0xFFD0457F);
  static const gold = Color(0xFFFFC857);

  static const heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [heroStart, heroMid, heroEnd],
  );

  /// Arabic sits lower and taller than Latin in the same size, so every style
  /// carries a line height that fits Arabic diacritics without clipping.
  static const _font = 'Cairo';

  static TextTheme _text(Brightness b) {
    final on = b == Brightness.dark ? Colors.white : const Color(0xFF23141A);
    // The family is set on every style, not only on ThemeData.fontFamily:
    // styles handed to a component theme (the app bar title, for one) do not
    // inherit ThemeData.fontFamily and would fall back to the platform font.
    TextStyle st(double size, FontWeight w, {double h = 1.55}) => TextStyle(
      fontFamily: _font,
      fontSize: size,
      fontWeight: w,
      height: h,
      color: on,
    );
    return TextTheme(
      displaySmall: st(30, FontWeight.w800, h: 1.3),
      headlineMedium: st(26, FontWeight.w800, h: 1.35),
      headlineSmall: st(22, FontWeight.w800, h: 1.4),
      titleLarge: st(20, FontWeight.w800, h: 1.45),
      titleMedium: st(17, FontWeight.w600, h: 1.5),
      titleSmall: st(15, FontWeight.w600, h: 1.5),
      bodyLarge: st(16, FontWeight.w400, h: 1.65),
      bodyMedium: st(15, FontWeight.w400, h: 1.65),
      bodySmall: st(13, FontWeight.w400, h: 1.5),
      labelLarge: st(15, FontWeight.w600, h: 1.4),
      labelMedium: st(13, FontWeight.w600, h: 1.35),
      labelSmall: st(11.5, FontWeight.w600, h: 1.3),
    );
  }

  static ThemeData of(Brightness b) {
    final dark = b == Brightness.dark;
    final scheme = ColorScheme.fromSeed(
      seedColor: AppConfig.seed,
      brightness: b,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: dark ? null : page,
      fontFamily: _font,
      textTheme: _text(b),
      appBarTheme: AppBarTheme(
        centerTitle: true,
        backgroundColor: dark ? scheme.surface : page,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: _text(b).titleLarge?.copyWith(
          color: scheme.primary,
          fontWeight: FontWeight.w800,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: dark ? scheme.surfaceContainer : Colors.white,
        margin: const EdgeInsets.symmetric(vertical: 4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: AppConfig.seed.withValues(alpha: 0.12)),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: scheme.outlineVariant.withValues(alpha: 0.6),
        space: 1,
        thickness: 1,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, 50),
          textStyle: const TextStyle(
            fontFamily: _font,
            fontSize: 15.5,
            fontWeight: FontWeight.w600,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 48),
          textStyle: const TextStyle(
            fontFamily: _font,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 66,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        labelTextStyle: WidgetStatePropertyAll(
          const TextStyle(
            fontFamily: _font,
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: dark ? scheme.surfaceContainer : Colors.white,
      ),
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
