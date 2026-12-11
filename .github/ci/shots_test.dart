import 'dart:convert';
import 'dart:io';
import 'package:shared_preferences/shared_preferences.dart';
// The app builds its widgets from package:material_ui, a re-hosted copy of the
// material library with its own Scaffold, InkWell, NavigationBar and the rest. A
// walker importing flutter/material.dart gets classes the app never builds, so
// every byType below finds nothing and falls back to pixels: that is how the
// Arabic tab walk came to treat the leftmost target as home in every repo.
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:turkishforarabic/main.dart' as app;
import 'package:turkishforarabic/features/paywall_page.dart';

Future<void> pumpFor(WidgetTester t, int ms) async {
  for (var i = 0; i < ms ~/ 100; i++) {
    await t.pump(const Duration(milliseconds: 100));
  }
}

const _go = [
  'next', 'continue', 'start', 'get started', 'begin', 'done', "let's go", 'ok', 'got it', 'accept',
  'ileri', 'i\u0307leri', 'devam', 'ba\u015fla', 'basla', 'bitti', 'tamam', 'kabul',
  '\u0627\u0644\u062a\u0627\u0644\u064a', '\u0645\u062a\u0627\u0628\u0639\u0629', '\u0627\u0628\u062f\u0623', '\u062a\u0645', '\u0645\u0648\u0627\u0641\u0642',
];

// The shell's own tab bar, found by widget type: a card chevron sitting in the
// same bottom strip is never mistaken for a tab.
List<Offset> navTargets(WidgetTester t) {
  final res = <Offset>[];
  for (final bar in find.byType(NavigationBar).evaluate()) {
    for (final e in find.descendant(of: find.byElementPredicate((x) => x == bar), matching: find.byType(NavigationDestination)).evaluate()) {
      try { res.add(t.getCenter(find.byElementPredicate((x) => x == e))); } catch (_) {}
    }
  }
  // No geometry fallback and no re-sorting: the element order is the app's own
  // destination order, which is logical order and is already correct in Arabic.
  // A bar that cannot be read here returns empty, and requireNavTargets() is
  // what fails loudly at the point of use.
  return res;
}

// The tab bar, or a loud stop. A finder that cannot resolve is a broken harness,
// not a screen without tabs, and it must never fall back to geometry: the pixel
// fallback is what let the leftmost target be read as home in Arabic, in every
// repo, for weeks.
List<Offset> requireNavTargets(WidgetTester t, String where) {
  final found = navTargets(t);
  if (found.length >= 2) return found;
  final texts = find
      .byType(Text)
      .evaluate()
      .map((e) => ((e.widget as Text).data ?? '').trim())
      .where((s) => s.isNotEmpty)
      .take(10)
      .join(' | ');
  throw StateError('$where: the tab bar did not resolve - ${found.length} targets '
      'from ${find.byType(NavigationBar).evaluate().length} NavigationBar widgets; '
      'texts on screen: $texts');
}


Offset? goButton(WidgetTester t) {
  Offset? best;
  // Only text the user can actually touch counts. A shell keeps every tab's
  // body in the tree, so an offstage tab's row would otherwise answer for a
  // label and the tap would land on whatever is really on screen.
  for (final e in find.byType(Text).hitTestable().evaluate()) {
    final w = e.widget as Text;
    final s = (w.data ?? w.textSpan?.toPlainText() ?? '').trim().toLowerCase();
    if (s.isEmpty) continue;
    if (!(_go.contains(s) || _go.any((k) => k.length > 3 && s.startsWith(k)) || s.startsWith('start ') || s.startsWith('ba\u015fla') || s.startsWith('\u0627\u0628\u062f\u0623'))) continue;
    try {
      final c = t.getCenter(find.byElementPredicate((x) => x == e));
      if (best == null || c.dy > best.dy) best = c;
    } catch (_) {}
  }
  if (best != null) return best;
  final size = t.view.physicalSize / t.view.devicePixelRatio;
  for (final e in find.byType(Text).evaluate()) {
    final w = e.widget as Text;
    final s = (w.data ?? '').trim().toLowerCase();
    if (s.isEmpty || s == 'back' || s == 'skip' || s == 'geri' || s.startsWith('skip')) continue;
    try {
      final c = t.getCenter(find.byElementPredicate((x) => x == e));
      if (c.dy > size.height * 0.85 && c.dy < size.height - 4 && (best == null || c.dx > best.dx)) best = c;
    } catch (_) {}
  }
  return best;
}

Offset? closeIcon(WidgetTester t) {
  final size = t.view.physicalSize / t.view.devicePixelRatio;
  Offset? best;
  for (final e in find.byType(Icon).evaluate()) {
    final w = e.widget as Icon;
    if (w.icon != Icons.close && w.icon != Icons.cancel) continue;
    try {
      final c = t.getCenter(find.byElementPredicate((x) => x == e));
      if (c.dy < size.height * 0.25 && (best == null || c.dy < best.dy)) best = c;
    } catch (_) {}
  }
  return best;
}

String pageSig(WidgetTester t) {
  final parts = <String>[];
  for (final e in find.byType(Text).evaluate().take(40)) {
    final w = e.widget as Text;
    final s = (w.data ?? w.textSpan?.toPlainText() ?? '').trim();
    if (s.isNotEmpty) parts.add(s);
  }
  return parts.join('|');
}


Offset? midRow(WidgetTester t) {
  final size = t.view.physicalSize / t.view.devicePixelRatio;
  Offset? best;
  var bestD = 1e9;
  for (final e in find.byType(Text).evaluate()) {
    final w = e.widget as Text;
    final s = (w.data ?? '').trim();
    if (s.length < 4) continue;
    try {
      final c = t.getCenter(find.byElementPredicate((x) => x == e));
      if (c.dy < size.height * 0.22 || c.dy > size.height * 0.85) continue;
      final d = (c.dy - size.height * 0.5).abs();
      if (d < bestD) {
        bestD = d;
        best = c;
      }
    } catch (_) {}
  }
  return best;
}


const _cta = [
  'mock exam', 'exam simulator', 'full exam', 'practice test', 'deneme s\u0131nav\u0131',
  'quick', 'flashcards', 'quiz', 'study plan', '\u00e7al\u0131\u015fma plan\u0131',
];

Offset? ctaButton(WidgetTester t) {
  final size = t.view.physicalSize / t.view.devicePixelRatio;
  Offset? best;
  for (final e in find.byType(Text).evaluate()) {
    final w = e.widget as Text;
    final s = (w.data ?? '').trim().toLowerCase();
    if (s.isEmpty) continue;
    if (!_cta.any((k) => s.contains(k))) continue;
    try {
      final c = t.getCenter(find.byElementPredicate((x) => x == e));
      if (c.dy < size.height * 0.15 || c.dy > size.height * 0.9) continue;
      if (best == null || c.dy < best.dy) best = c;
    } catch (_) {}
  }
  return best;
}

// A section card on the Learn tab (Sounds, Lessons, ...). The label is the app's
// own string, so the walker matches the words the card shows in each language.
Offset? sectionCard(WidgetTester t, List<String> labels) {
  final size = t.view.physicalSize / t.view.devicePixelRatio;
  Offset? best;
  for (final e in find.byType(Text).evaluate()) {
    final w = e.widget as Text;
    final s = (w.data ?? w.textSpan?.toPlainText() ?? '').trim().toLowerCase();
    if (s.isEmpty || !labels.any((k) => s == k)) continue;
    try {
      final c = t.getCenter(find.byElementPredicate((x) => x == e));
      if (c.dy < size.height * 0.15 || c.dy > size.height * 0.85) continue;
      if (best == null || c.dy < best.dy) best = c;
    } catch (_) {}
  }
  return best;
}

// A tap target of the app's own list, found by its size rather than by a fraction
// of the screen: an option or a mode row is a tall row, and where it sits changes
// with the device and the question length. A fixed fraction missed every option
// on the phone pass.
Offset? firstTapTarget(WidgetTester t, {double minH = 44, double maxH = 170}) {
  final size = t.view.physicalSize / t.view.devicePixelRatio;
  Offset? best;
  for (final e in find.byType(InkWell).evaluate()) {
    try {
      final f = find.byElementPredicate((x) => x == e);
      final c = t.getCenter(f);
      final box = t.getSize(f);
      if (box.height < minH || box.height > maxH) continue;
      if (c.dy < size.height * 0.06 || c.dy > size.height * 0.96) continue;
      if (best == null || c.dy < best.dy) best = c;
    } catch (_) {}
  }
  return best;
}

// The first answer option of a practice round: the options are the tall tap
// targets on the page, so the size-based finder covers the whole page instead of
// guessing where the question card ends.
Offset? firstOption(WidgetTester t) => firstTapTarget(t, minH: 44, maxH: 200);

// A control of the app's own, found by the words it shows.
Offset? labelTap(WidgetTester t, List<String> labels) {
  final size = t.view.physicalSize / t.view.devicePixelRatio;
  for (final e in find.byType(Text).evaluate()) {
    final w = e.widget as Text;
    final s = (w.data ?? w.textSpan?.toPlainText() ?? '').trim().toLowerCase();
    if (s.isEmpty || !labels.any((k) => s.contains(k))) continue;
    try {
      final c = t.getCenter(find.byElementPredicate((x) => x == e));
      if (c.dy < size.height * 0.1 || c.dy > size.height * 0.92) continue;
      return c;
    } catch (_) {}
  }
  return null;
}

// Where the navigation stack stands: how many routes are stacked, and which one is
// on top. Both, because neither alone is arrival. Depth alone misses a replace, which
// keeps the depth and swaps the screen. canPop alone is wrong at depth two: standing
// on a pushed screen, every push is canPop-true before and after the tap, so a correct
// tap read as no navigation and the screen behind it became unphotographable.
class StackTop {
  const StackTop(this.depth, this.top);
  final int depth;
  final String top;
  @override
  String toString() => 'depth $depth, top $top';
}

// The pages-based navigator's stack, or null when this navigator does not use the
// pages API. Null is not "no navigation": it means this walker cannot judge arrival
// here, and the caller records a named gap instead of guessing from a boolean that
// means something else.
// A stack top, from whichever navigator this app uses.
//
// The pages API is the clean read where it exists, but it is empty on a Navigator
// 1.0 app even while routes are pushed, and null here means "unmeasured", which the
// tap steps record as a gap. That is how one capture lost cta and detail with the
// taps having worked: the walker could not see the stack, so it blamed the app.
//
// When pages is empty the stack is read from the routes themselves. A route is on
// the stack while it is active, and the one on top is the current one, so counting
// the active routes is the depth and naming the current route is the top.
StackTop? stackTop(WidgetTester t) {
  final f = find.byType(Navigator);
  if (f.evaluate().isEmpty) return null;
  try {
    final pages = t.state<NavigatorState>(f.first).widget.pages;
    if (pages.isNotEmpty) {
      final last = pages.last;
      final name = last.name == null ? '' : ':${last.name}';
      final key = last.key == null ? '' : '#${last.key}';
      return StackTop(pages.length, '${last.runtimeType}$name$key');
    }
  } catch (_) {
    // A navigator that cannot be read here is not the end of it: the routes below
    // may still be visible.
  }
  try {
    final active = <Route<dynamic>>{};
    Route<dynamic>? current;
    for (final e in t.allElements) {
      // ModalRoute.of registers the element as a dependent of that route, and a
      // deactivated element is not a descendant of it any more: asking about one is
      // what made the canary throw a framework assertion during the next rebuild.
      if (!e.mounted) continue;
      Route<dynamic>? r;
      try {
        r = ModalRoute.of(e);
      } catch (_) {
        r = null;
      }
      if (r == null || !r.isActive) continue;
      active.add(r);
      if (r.isCurrent) current = r;
    }
    if (active.isEmpty || current == null) return null;
    // The route's own identity, not only its type and name: two pushes of the same
    // route type with no name are two different screens, and comparing type and name
    // alone reads the second one as no navigation at all - which is the defect this
    // fallback exists to fix, one level down.
    final name = current.settings.name == null ? '' : ':${current.settings.name}';
    return StackTop(active.length, '${current.runtimeType}$name#${current.hashCode}');
  } catch (_) {
    return null;
  }
}

// Which arrival fact fired, or null when neither did. Pure, so the test suite can
// hold the cases: a push at depth one, a push from depth two, a replace that keeps
// the depth, and a tap that changed nothing.
String? arrivalReason(StackTop? before, StackTop? after) {
  if (before == null || after == null) return null;
  if (after.depth > before.depth) return 'depth ${before.depth} -> ${after.depth}';
  if (after.top != before.top) return 'the top of the stack changed to ${after.top}';
  return null;
}

/// Record a surface this walk did not photograph, with the reason the guard knows.
///
/// The reason is a parameter because not every gap is a tap that failed: a paywall we
/// deliberately do not ship is a choice, and a manifest that calls it no-arrival sends
/// the next reader looking for a bug in the tap.
void _gap(String dirPath, String id, String why, {String reason = 'no-arrival'}) {
  debugPrint('GAP $id: $why; no frame is named $id');
  File('$dirPath/manifest.txt')
      .writeAsStringSync('- $id#0 not-applicable:$reason\n', mode: FileMode.append);
}

void main() {
  final b = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('store shots', (t) async {
    const dirPath = String.fromEnvironment('SHOT_DIR', defaultValue: '/tmp/shots/x');
    // The language comes from the app's own setting, not the simulator locale,
    // so an Arabic pass really renders the Arabic UI.
    const shotLang = String.fromEnvironment('SHOT_LANG', defaultValue: 'en');
    Directory(dirPath).createSync(recursive: true);
    // flutter_test checks that the test left ErrorWidget.builder alone, and the
    // app sets it in main(). Save it here and put it back when the test ends.
    final savedErrorBuilder = ErrorWidget.builder;
    addTearDown(() => ErrorWidget.builder = savedErrorBuilder);
    // A retried run writes into the same directory; start from an empty manifest
    // so no screen id is recorded twice.
    File('$dirPath/manifest.txt').writeAsStringSync('');
    var n = 0;
    // Frames already captured in this pass, by their bytes. Two shots that
    // produce the same image are the same screen however the widget tree got
    // there, so the second is dropped instead of being written under a new id.
    final capturedBytes = <List<int>>[];
    var shotCalls = 0;
    bool sameAsEarlier(List<int> bytes) {
      for (final prev in capturedBytes) {
        if (prev.length != bytes.length) continue;
        var same = true;
        for (var i = 0; i < bytes.length; i++) {
          if (prev[i] != bytes[i]) { same = false; break; }
        }
        if (same) return true;
      }
      return false;
    }

    Future<bool> shot(String label) async {
      // A screenshot taken too early can return the previous surface, so an
      // image that repeats an earlier frame is retried before it is dropped.
      for (var attempt = 0; attempt < 3; attempt++) {
        await b.convertFlutterSurfaceToImage();
        await t.pump();
        final bytes = await b.takeScreenshot('s${shotCalls++}');
        if (sameAsEarlier(bytes)) {
          debugPrint('SKIP $label: identical to an earlier frame (try ${attempt + 1})');
          await pumpFor(t, 800);
          continue;
        }
        capturedBytes.add(bytes);
        final p = '$dirPath/${(++n).toString().padLeft(2, '0')}.png';
        File(p).writeAsBytesSync(bytes);
        // The guard reads this: which screen each file is.
        File('$dirPath/manifest.txt').writeAsStringSync('$p $label#$n' + '\n', mode: FileMode.append);
        debugPrint('SHOT $n $label');
        return true;
      }
      return false;
    }

    // Screens already photographed. A screen captured under one id is never
    // photographed again under another, so a tap that lands in a nested flow
    // cannot fill the set with the same screen under different names.
    // The screen's text signature is a hint, not the decision: a screen whose
    // texts repeat is still photographed, and the image comparison above drops
    // it only when the pixels really are the same. Deciding on the text alone
    // skipped real screens and missed repeats at the same time.
    final seen = <String>{};
    Future<bool> shotScreen(String label) async {
      if (!seen.add(pageSig(t))) {
        debugPrint('NOTE $label: same text signature as an earlier screen');
      }
      return shot(label);
    }
    final sp = await SharedPreferences.getInstance();
    // Fixture: a plausible used device, for screenshots only. Never runs in a real install.
    final _tn = DateTime.now();
    final _tday = DateTime.utc(_tn.year, _tn.month, _tn.day).millisecondsSinceEpoch ~/ 86400000;
    await sp.setBool('onboarded', true);
    // This app takes its language from a stored pref, not the device locale,
    // so a non-English run has to seed it here.
    // The app's own setting, so the Arabic pass renders the Arabic UI.
    await sp.setString('locale', shotLang == 'ar' ? 'ar' : 'en');
    await sp.setDouble('level', 1);
    await sp.setDouble('daily_goal', 10);
    for (var i = 0; i < 7; i++) {
      await sp.setDouble('seen_tr_$i', 1.0);
    }
    for (var i = 0; i < 98; i++) {
      await sp.setDouble('b_tr_${i}_0', (i % 5).toDouble());
      await sp.setDouble('d_tr_${i}_0', (_tday - 2 + (i % 4)).toDouble());
    }
    for (var i = 0; i < 54; i++) {
      await sp.setDouble('b_tr_${i}_1', (i % 4).toDouble());
      await sp.setDouble('d_tr_${i}_1', (_tday - 1 + (i % 3)).toDouble());
    }
    const _acts = [34, 28, 41, 22, 37, 26, 39];
    for (var k = 0; k < _acts.length; k++) {
      await sp.setDouble('act_${_tday - k}', _acts[k].toDouble());
    }
    await Future.any([app.main(), Future<void>.delayed(const Duration(seconds: 45))]);
    await pumpFor(t, 7000);

    for (var k = 0; k < 3; k++) {
      final c = closeIcon(t);
      if (c == null) break;
      debugPrint('STEP close');
      await t.tapAt(c);
      await pumpFor(t, 2000);
    }

    var steps = 0;
    while (steps < 12 && navTargets(t).length < 2) {
      final p = goButton(t);
      if (p == null) break;
      debugPrint('STEP go $steps');
      await t.tapAt(p);
      await pumpFor(t, 2500);
      steps++;
    }
    await shotScreen('main');
    final tabs = requireNavTargets(t, 'tabs');
    // The tab loop is only meaningful on the home screen. If onboarding never
    // finished, fail here instead of photographing the same screen four times.
    if (tabs.length < 2) {
      throw StateError('home screen not reached: ${tabs.length} tabs after onboarding');
    }
    debugPrint('STEP tabs ${tabs.length} lang=$shotLang');
    final home = tabs.first;
    var tabNo = 0;
    for (final p in tabs) {
      if (n >= 9) break;
      // Back to the home tab before every tab shot: a tap that lands in a nested
      // flow would otherwise leave the next tab shot photographing that flow.
      await t.tapAt(home);
      await pumpFor(t, 1500);
      await t.tapAt(p);
      await pumpFor(t, 2500);
      if (navTargets(t).length < 2) {
        // That tap opened a nested flow instead of switching tabs. Back out so
        // the next shot is not taken inside it.
        debugPrint('BACK tab${tabNo + 1}: left the shell');
        await t.binding.handlePopRoute();
        await pumpFor(t, 1500);
        continue;
      }
      if (await shotScreen('tab${tabNo + 1}')) tabNo++;
    }
    await t.tapAt(home);
    await pumpFor(t, 2000);
    final sc = find.byType(Scrollable);
    var extent = 0.0;
    var before = 0.0;
    if (sc.evaluate().isNotEmpty) {
      try {
        final st = t.state<ScrollableState>(sc.first);
        extent = st.position.maxScrollExtent;
        before = st.position.pixels;
      } catch (_) {
        extent = -1;
      }
    }
    debugPrint('SCROLL extent=$extent before=$before');
    if (extent == 0) {
      // The content genuinely fits on this device. That is the only honest
      // reason to have no scroll screen, and it is recorded rather than left
      // to look like a walker that stopped walking.
      debugPrint('NA scroll: no scroll extent on this device');
      File('$dirPath/manifest.txt')
          .writeAsStringSync('- scroll#0 not-applicable:no-scroll-extent\n', mode: FileMode.append);
    } else if (extent < 0) {
      throw StateError('the capture could not read the scroll position on this device, so it '
          'cannot say whether this screen scrolls');
    } else if (n < 9) {
      await t.drag(sc.first, const Offset(0, -420));
      await pumpFor(t, 1500);
      var after = before;
      try {
        after = t.state<ScrollableState>(find.byType(Scrollable).first).position.pixels;
      } catch (_) {}
      debugPrint('SCROLL extent=$extent before=$before after=$after');
      if (after == before) {
        throw StateError('the scroll drag did not move the scrollable: extent=$extent '
            'before=$before after=$after; the walker never scrolled, so this is a walker '
            'defect and not a screen this device cannot produce');
      }
      if (!await shotScreen('scroll')) {
        throw StateError('the scrollable moved from $before to $after but the frame is '
            'identical to one already taken; a pinned header or a stuck scrollable');
      }
    }
    if (n < 9) {
      final cta = ctaButton(t);
      if (cta != null) {
        debugPrint('STEP cta');
        final before = stackTop(t);
        await t.tapAt(cta);
        await pumpFor(t, 3000);
        final why = arrivalReason(before, stackTop(t));
        if (why != null) {
          debugPrint('ARRIVED $why');
          await shotScreen('cta');
        } else {
          _gap(dirPath, 'cta', 'the tap changed nothing on the navigation stack');
        }
      }
    }
    if (n < 9) {
      final row = midRow(t);
      if (row != null) {
        debugPrint('STEP row');
        final before = stackTop(t);
        await t.tapAt(row);
        await pumpFor(t, 2500);
        final why = arrivalReason(before, stackTop(t));
        if (why != null) {
          debugPrint('ARRIVED $why');
          await shotScreen('detail');
        } else {
          _gap(dirPath, 'detail', 'the tap changed nothing on the navigation stack');
        }
      }
    }

    // A lesson page. The Lessons section opens each lesson as an expansion with
    // its rule table and examples, which is real content and a different screen
    // from the Learn tab's own list. The Sounds section has no page of its own:
    // its rows only speak the letter, so there is nothing to open there.
    if (n < 9) {
      await t.tapAt(home);
      await pumpFor(t, 1500);
      // The scroll step above left the Learn tab part way down, which put the
      // section cards off the top of the screen on the phone.
      final top = find.byType(Scrollable);
      if (top.evaluate().isNotEmpty) {
        await t.drag(top.first, const Offset(0, 900));
        await pumpFor(t, 900);
      }
      debugPrint('DBG lesson cards=${find.byType(Card).evaluate().length} '
          'tiles=${find.byType(ExpansionTile).evaluate().length} '
          'lists=${find.byType(ListTile).evaluate().length}');
      final sec = sectionCard(t, const [
        'lessons',
        'dersler',
        '\u0627\u0644\u062f\u0631\u0648\u0633',
      ]);
      if (sec == null) {
        debugPrint('NOTE lesson: no Lessons card on the Learn tab');
        File('$dirPath/manifest.txt').writeAsStringSync(
            '- lesson#0 not-applicable:no-arrival\n', mode: FileMode.append);
      } else {
        debugPrint('STEP lesson');
        await t.tapAt(sec);
        await pumpFor(t, 2000);
        final tiles = find.byType(ExpansionTile);
        debugPrint('DBG lesson tiles=${tiles.evaluate().length} '
            'rows=${find.byType(ListTile).evaluate().length}');
        if (tiles.evaluate().isNotEmpty) {
          // The free tier opens the first lessons; the rest show a lock. Both are
          // what a free user actually sees, so the walk takes the first one.
          await t.tapAt(t.getCenter(tiles.first));
          await pumpFor(t, 2000);
          await shotScreen('lesson');
        } else {
          // No lesson expansion opened. Run 48720076234 photographed this branch and
          // the frame it took was the Learn home screen again, a second picture of the
          // screen already named main - so the branch was naming a duplicate as a
          // lesson. A gap is the honest record: this pack shows no lesson this walk
          // can open.
          debugPrint('GAP lesson: no lesson expansion opened on this pack');
          File('$dirPath/manifest.txt').writeAsStringSync(
              '- lesson#0 not-applicable:no-unlocked-lesson\n', mode: FileMode.append);
        }
      }
    }

    // An answered round: green on the right option, red on the one that was
    // picked, and the app's verdict under them. A question nobody answered is a
    // different screen, so tapping an option is part of this step.
    if (n < 9 && tabs.length >= 2) {
      await t.tapAt(tabs[1]);
      await pumpFor(t, 2500);
      debugPrint('DBG practice inkwells=${find.byType(InkWell).evaluate().length} '
          'cards=${find.byType(Card).evaluate().length} '
          'texts=${find.byType(Text).evaluate().length}');
      final mode = firstTapTarget(t, minH: 50, maxH: 170);
      if (mode != null) {
        debugPrint('STEP round');
        await t.tapAt(mode);
        await pumpFor(t, 3000);
        final opt = firstOption(t);
        if (opt != null) {
          debugPrint('STEP answer');
          await t.tapAt(opt);
          await pumpFor(t, 1500);
          await shotScreen('answer');
        } else {
          debugPrint('NOTE answer: the round showed no option to tap');
        }
      } else {
        debugPrint('NOTE answer: no mode row on the Practice tab');
      }
    }
    // The Pro screen, with the plans and prices a free user is offered. It is a
    // frame of its own: the listing should say what the purchase is.
    if (n < 9) {
      for (var i = 0; i < 3 && navTargets(t).length < 2; i++) {
        await t.binding.handlePopRoute();
        await pumpFor(t, 1200);
      }
      final nav = navTargets(t);
      if (nav.length >= 2) {
        await t.tapAt(nav.last);
        await pumpFor(t, 2000);
        var pro = labelTap(t, const [
          'see pro plans',
          'pro planlar',
          '\u0627\u0644\u062e\u0637\u0637',
        ]);
        if (pro == null) {
          // Run 48720076234 reported no Pro row on phone while its own Settings frame
          // showed "See Pro plans" at the top of the list: the lookup ran once and
          // gave up. Look again after the list settles, then after one scroll.
          await pumpFor(t, 1200);
          pro = labelTap(t, const [
            'see pro plans',
            'pro planlar',
            '\u0627\u0644\u062e\u0637\u0637',
          ]);
        }
        if (pro == null) {
          final sc = find.byType(Scrollable);
          if (sc.evaluate().isNotEmpty) {
            await t.drag(sc.first, const Offset(0, -300));
            await pumpFor(t, 1200);
            pro = labelTap(t, const [
              'see pro plans',
              'pro planlar',
              '\u0627\u0644\u062e\u0637\u0637',
            ]);
          }
        }
        if (pro == null) {
          // The frame this run took of the Settings tab shows "See Pro plans" at the top
          // of the list, so the row is there and the lookup is what fails. Print what the
          // walker can actually see, so the next run is a diagnosis and not another guess.
          final seen = <String>[
            for (final e in find.byType(Text).evaluate())
              ((e.widget as Text).data ??
                      (e.widget as Text).textSpan?.toPlainText() ??
                      '')
                  .trim(),
          ].where((String x) => x.isNotEmpty).toList();
          debugPrint('DBG pro texts=${seen.join(" | ")}');
          debugPrint('GAP pro: no Pro row found on the Settings tab after a settle and a '
              'scroll');
          File('$dirPath/manifest.txt').writeAsStringSync(
              '- pro#0 not-applicable:no-arrival\n', mode: FileMode.append);
        } else {
          // A paywall is never a store screenshot. The row is real and it opens the
          // plans page, which is a purchase screen: the honest set records the gap and
          // says why, rather than photographing a page a reviewer would read as an
          // advert. The tap still happens and its result is printed, so the next run
          // knows whether the row works without a frame of it ever existing.
          debugPrint('STEP pro');
          final before = stackTop(t);
          await t.tapAt(pro);
          await pumpFor(t, 3000);
          final why = arrivalReason(before, stackTop(t));
          debugPrint('DBG pro paywall=${find.byType(PaywallPage).evaluate().length} '
              'routes=${find.byType(Scaffold).evaluate().length} arrival=${why ?? "none"}');
          _gap(dirPath, 'pro',
              'the Pro row opens the plans page, which is a paywall we do not ship',
              reason: 'paywall');
        }
      } else {
        debugPrint('GAP pro: the shell bar was not on screen to reach Settings');
        File('$dirPath/manifest.txt').writeAsStringSync(
            '- pro#0 not-applicable:no-arrival\n', mode: FileMode.append);
      }
    }
    // Leave the app on its shell before the test ends.
    for (var i = 0; i < 4 && navTargets(t).length < 2; i++) {
      await t.binding.handlePopRoute();
      await pumpFor(t, 800);
    }
    debugPrint('TEST body end shots=$n');

    // Leave the app on its shell, then prove the frames are on disk and exit. The
    // walk ending on a pushed route leaves flutter_test waiting for the app, and on
    // some apps that wait never returns: two passes finished their walk and the job
    // still died at its limit. Every frame is written by then, so the capture ends
    // here, and only after the manifest and the files agree.
    for (var i = 0; i < 4 && navTargets(t).length < 2; i++) {
      await t.binding.handlePopRoute();
      await pumpFor(t, 800);
    }
    final rows = File('$dirPath/manifest.txt')
        .readAsLinesSync()
        .where((l) => l.trim().isNotEmpty && !l.startsWith('-'))
        .toList();
    final missing = rows
        .map((l) => l.split(' ').first)
        .where((p) => !File(p).existsSync() || File(p).lengthSync() == 0)
        .toList();
    if (missing.isNotEmpty || rows.length != n) {
      throw StateError('the capture took $n frames but ${rows.length} manifest rows '
          'name ${missing.length} missing or empty files: ${missing.join(", ")}');
    }
    debugPrint('FLUSH ok frames=$n');
    // No exit here. `exit(0)` inside the body ends the process before the test
    // reporter sees the test finish, and the runner then prints "No tests were
    // found. 0 tests passed" and fails the job even though every frame is on
    // disk. Run 48537418126 finished its body and reported one passing test six
    // seconds later, so the body is allowed to end on its own; the job's alarm
    // still bounds a walk that never returns.
  });
}
