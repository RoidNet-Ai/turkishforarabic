import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Back handling. A tab with inner state (a practice round, a study section)
/// registers a handler that returns true when it consumed the press.
class BackGuard {
  static final List<bool Function()> _handlers = [];
  static void add(bool Function() h) => _handlers.add(h);
  static void remove(bool Function() h) => _handlers.remove(h);

  /// Gives the innermost handler the chance to consume a back press.
  static bool handle() {
    for (final h in _handlers.reversed.toList()) {
      if (h()) return true;
    }
    return false;
  }
}

/// "Press back again to exit": the second press within [window] exits.
class DoubleBackExit {
  static const window = Duration(seconds: 2);

  /// Replaced in tests.
  static void Function() exit = SystemNavigator.pop;

  bool _armed = false;
  Timer? _t;

  void press(BuildContext context, String message) {
    if (_armed) {
      _t?.cancel();
      _armed = false;
      exit();
      return;
    }
    _armed = true;
    _t = Timer(window, () => _armed = false);
    final m = ScaffoldMessenger.maybeOf(context);
    m?.hideCurrentSnackBar();
    m?.showSnackBar(SnackBar(content: Text(message), duration: window));
  }

  void dispose() => _t?.cancel();
}
