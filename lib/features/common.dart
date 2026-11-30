import 'package:material_ui/material_ui.dart';

import '../core/calc.dart';
import '../core/store.dart';
import '../core/strings.dart';

Widget field(
  TextEditingController c,
  String label,
  VoidCallback onChange, {
  String? hint,
}) => Padding(
  padding: const EdgeInsets.only(bottom: 12),
  child: TextField(
    controller: c,
    onChanged: (_) => onChange(),
    keyboardType: const TextInputType.numberWithOptions(decimal: true),
    decoration: InputDecoration(
      labelText: label,
      hintText: hint,
      border: const OutlineInputBorder(),
    ),
  ),
);

Widget resultRow(ThemeData theme, String k, String v) => Padding(
  padding: const EdgeInsets.symmetric(vertical: 4),
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Expanded(child: Text(k, style: theme.textTheme.bodyLarge)),
      const SizedBox(width: 8),
      Flexible(
        child: Text(
          v,
          textAlign: TextAlign.end,
          style: theme.textTheme.titleLarge,
        ),
      ),
    ],
  ),
);

/// Keeps a number in reading order inside right-to-left text.
String ltr(S s, String v) => s.rtl ? '\u2066$v\u2069' : v;

/// Inputs persist on the device so the tabs share them.
TextEditingController ctrl(Store st, String k) {
  final v = st.d(k, 0);
  return TextEditingController(
    text: v > 0
        ? fmt(v, 2).replaceAll(',', '').replaceFirst(RegExp(r'\.?0+$'), '')
        : '',
  );
}

void save(Store st, String k, TextEditingController c) {
  final v = num_(c.text);
  st.setD(k, v != null && v > 0 ? v : 0);
}
