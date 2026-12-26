import 'package:intl/intl.dart';
import 'format.dart';

/// One place that formats numbers for the reader's language.
///
/// Display numbers are grouped and separated the way the UI language writes
/// them: Turkish writes 1.234,50, English and Arabic write 1,234.50. A number
/// that goes into a text field stays machine-shaped (no grouping, '.' decimal,
/// no trailing zeros) so it parses back without a locale guess.

/// [v] rounded to [d] decimals and grouped for [lang].
String fmtNum(double v, int d, String lang) {
  // Arabic groups and separates numbers exactly as English does. Its own
  // numbering system would also swap in Arabic-Indic digits, and this app
  // keeps Latin digits in every language, so Arabic reads the English pattern.
  // The locale is still chosen here, and the module formats with it: the app's
  // rule is that Arabic reads the English pattern, which is what _digitsFor says.
  return formatDecimalDigits(v, lang == 'ar' ? 'en' : lang, decimals: d);
}

/// A store price: the store's currency code as the store gives it, then the
/// amount grouped for [lang]. The code is never translated or reordered.
String fmtPrice(String currencyCode, double v, String lang) =>
    '$currencyCode ${fmtNum(v, 2, lang)}';

/// A number for a text field: no grouping, '.' decimal, no trailing zeros.
String plainNum(double v, [int d = 2]) {
  final s = v.toStringAsFixed(d);
  return s.contains('.') ? s.replaceFirst(RegExp(r'\.?0+$'), '') : s;
}
