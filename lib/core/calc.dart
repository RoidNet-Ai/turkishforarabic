/// A typed number as the app stores it: a comma decimal separator is what an
/// Arabic or Turkish keyboard offers, so both are accepted.
double? num_(String t) => double.tryParse(t.trim().replaceAll(',', '.'));
