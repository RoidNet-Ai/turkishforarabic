import 'dart:math' as math;

String fmt(double v, int d) {
  final p = math.pow(10, d).toDouble();
  final s = ((v * p).round() / p).toStringAsFixed(d);
  final neg = s.startsWith('-');
  final parts = (neg ? s.substring(1) : s).split('.');
  final ip = parts[0];
  final b = StringBuffer();
  for (var i = 0; i < ip.length; i++) {
    if (i > 0 && (ip.length - i) % 3 == 0) b.write(',');
    b.write(ip[i]);
  }
  return '${neg ? '-' : ''}$b${parts.length > 1 ? '.${parts[1]}' : ''}';
}

double? num_(String t) => double.tryParse(t.trim().replaceAll(',', '.'));
