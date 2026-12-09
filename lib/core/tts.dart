import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';

/// Turkish pronunciation through the phone's own speech engine (offline when
/// the Turkish voice is installed). Never throws: failures set [missing].
class Tts {
  Tts._();
  static bool disabled = false; // tests
  static final ValueNotifier<bool> missing = ValueNotifier(false);
  static FlutterTts? _t;
  static bool _ready = false;
  static double rate = 0.45;

  static Future<void> _init() async {
    if (_ready) return;
    final t = _t = FlutterTts();
    try {
      final ok = await t.isLanguageAvailable('tr-TR');
      missing.value = ok == false || ok == 0;
      await t.setLanguage('tr-TR');
      await t.setPitch(1.0);
      await t.awaitSpeakCompletion(false);
    } catch (e) {
      debugPrint('TTS init: $e');
      missing.value = true;
    }
    _ready = true;
  }

  /// [slow] repeats a sentence at two thirds of the chosen speed, for the
  /// first listen of a new sentence.
  static Future<void> speak(String text, {bool slow = false}) async {
    if (disabled || text.trim().isEmpty) return;
    try {
      await _init();
      final t = _t!;
      await t.stop();
      await t.setSpeechRate(slow ? rate * 0.65 : rate);
      await t.speak(text);
    } catch (e) {
      debugPrint('TTS speak: $e');
      missing.value = true;
    }
  }

  static Future<void> stop() async {
    if (disabled || _t == null) return;
    try {
      await _t!.stop();
    } catch (_) {}
  }
}
