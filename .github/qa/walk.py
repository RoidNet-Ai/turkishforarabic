"""Walk a Flutter app on an emulator with adb and keep a screenshot of every
screen. Best effort by design: every step is optional, a missing label is
skipped instead of failing the run, and the screenshots are the record.

Usage: python3 walk.py <package> <out-dir>
"""

import os
import re
import subprocess
import sys
import time
import xml.etree.ElementTree as ET

pkg = sys.argv[1]
out = sys.argv[2]
os.makedirs(out, exist_ok=True)
shot_no = [0]


def adb(*args, timeout=30):
    # A hung adb call (monkey, uiautomator) must not crash the walk.
    try:
        return subprocess.run(['adb', *args], capture_output=True, text=True,
                              timeout=timeout)
    except Exception:
        return subprocess.CompletedProcess(args, 1, stdout='', stderr='')


_last_frame = [None]


def shot(name, must_change=False):
    """Capture a frame. With must_change, an identical frame to the previous
    one means the input sequence landed on nothing: the run goes red instead of
    publishing the same screen twice."""
    shot_no[0] += 1
    path = os.path.join(out, '%02d-%s.png' % (shot_no[0], name))
    frame = b''
    for _ in range(4):
        frame = subprocess.run(['adb', 'exec-out', 'screencap', '-p'],
                               capture_output=True, timeout=60).stdout
        if len(frame) > 1000:
            break
        time.sleep(1.5)
    same = frame == _last_frame[0]
    if same:
        path = os.path.join(out, '%02d-%s-DUPLICATE.png' % (shot_no[0], name))
    with open(path, 'wb') as f:
        f.write(frame)
    print('shot', path, '(identical to the previous frame)' if same else '')
    _last_frame[0] = frame
    if same and must_change:
        raise SystemExit('walk stopped: %s is identical to the previous frame, '
                         'so the tap before it did nothing' % os.path.basename(path))
    return path


def ui():
    # uiautomator dump can hang on animated screens (the paywall); a timeout
    # means 'no labels this time', not a crashed walk.
    try:
        adb('shell', 'uiautomator', 'dump', '/sdcard/ui.xml', timeout=15)
        xml = adb('shell', 'cat', '/sdcard/ui.xml', timeout=15).stdout
    except Exception:
        return None
    try:
        return ET.fromstring(xml[xml.index('<?xml'):])
    except Exception:
        return None


def labels():
    root = ui()
    if root is None:
        return []
    found = []
    for node in root.iter('node'):
        for attr in ('text', 'content-desc'):
            v = node.get(attr) or ''
            if v.strip():
                found.append((v.strip(), node.get('bounds') or ''))
    return found


def tap_bounds(bounds):
    nums = [int(n) for n in re.findall(r'\d+', bounds)]
    if len(nums) < 4:
        return False
    x = (nums[0] + nums[2]) // 2
    y = (nums[1] + nums[3]) // 2
    adb('shell', 'input', 'tap', str(x), str(y))
    return True


def signature():
    return tuple(sorted(text for text, _ in labels()))


def tap_and_wait(*cands, wait=8.0):
    """Tap the first matching node, then wait until the screen actually
    changes. Returns True only when a node was found and the next screen
    arrived, so a tap that lands on nothing is visible in the result."""
    before = signature()
    # Exact label first: substring matching tapped the paywall's
    # 'Learn faster...' headline when looking for the Learn tab.
    ordered = []
    for c in cands:
        ordered += [(c, True), (c, False)]
    for c, exact in ordered:
        for text, bounds in labels():
            if (text.lower() == c.lower()) if exact else (c.lower() in text.lower()):
                if not tap_bounds(bounds):
                    continue
                deadline = time.time() + wait
                while time.time() < deadline:
                    time.sleep(0.6)
                    if signature() != before:
                        time.sleep(0.8)  # let the transition finish
                        return True
                return False
    return False


def tap(*cands):
    """Backwards-compatible tap used by the walk steps."""
    return tap_and_wait(*cands)


def back():
    adb('shell', 'input', 'keyevent', 'KEYCODE_BACK')
    time.sleep(1.2)


def swipe_up():
    adb('shell', 'input', 'swipe', '540', '1500', '540', '600', '300')
    time.sleep(1.2)


def skip_onboarding(max_steps=8):
    """Walk past onboarding before anything else. The first run tapped 'Learn'
    while the app was still on the welcome screen, so every later frame was the
    same screen."""
    for _ in range(max_steps):
        if not tap_and_wait('Skip', 'Atla', 'تخطي', 'Next', 'İleri', 'التالي',
                            'Continue', 'Devam', 'Başla', 'Start', 'ابدأ'):
            break
        shot('onboarding-step', must_change=True)
    dismiss_paywall()


def dismiss_paywall():
    """Onboarding ends on the welcome paywall. Close it (X / back) so the
    walk starts on the real home screen instead of tapping paywall copy."""
    texts = [t for t, _ in labels()]
    if any('restore purchases' in t.lower() or 'استعادة' in t for t in texts):
        back()
        time.sleep(1.5)
        texts = [t for t, _ in labels()]
        if any('restore purchases' in t.lower() for t in texts):
            adb('shell', 'input', 'tap', '60', '120')  # the X, top-left
            time.sleep(1.5)


def walk(tag):
    shot('launch')
    # Real UI: home opens on Learn with the Sounds section already
    # selected, so the walk switches sections/tabs that actually change
    # the frame. Labels cover en/ar/tr.
    for name, steps in [
        ('learn', []),
        ('lessons', [('Lessons', 'Dersler', 'الدروس')]),
        ('phrases', [('Phrases', 'Kalıplar', 'العبارات')]),
        ('practice', [('Practice', 'Alıştırma', 'تدريب')]),
        ('stats', [('Progress', 'İlerleme', 'التقدم')]),
        ('settings', [('Settings', 'Ayarlar', 'الإعدادات')]),
    ]:
        if name == 'lessons':
            # Section tiles sit below the hero + goal card; bring the
            # grid on screen before tapping a tile.
            swipe_up()
        if name == 'phrases':
            # Back to the top so the section grid is on screen again.
            adb('shell', 'input', 'swipe', '540', '600', '540', '1700', '300')
            time.sleep(1.2)
            swipe_up()
        if steps:
            for cands in steps:
                tap(*cands)
        # 'learn' is the home tab the app already opens on after onboarding,
        # so tapping it legitimately changes nothing.
        shot(tag + '-' + name, must_change=(name != 'learn'))
        if name in ('lessons',):
            swipe_up()
            shot(tag + '-' + name + '-scrolled')
        if name in ('phrases',):
            back()

    # The paywall and the diagnostics screen: reach them from Settings, where
    # the Pro row and the long-press diagnostics live.
    swipe_up()
    shot(tag + '-settings-scrolled')
    tap('Settings', 'Ayarlar', 'الإعدادات')
    if tap('Pro', 'Go Pro', 'اشترك'):
        shot(tag + '-paywall')
        back()
    shot(tag + '-settings')


def switch_language():
    """Flip the app language from Settings if the row is there."""
    tap('Settings', 'Ayarlar', 'الإعدادات')
    for cands in [('English', 'العربية', 'Language', 'Dil'), ]:
        if tap(*cands):
            time.sleep(1.5)
            shot('language-switched')
            return True
    return False


adb('shell', 'settings', 'put', 'global', 'window_animation_scale', '0')
adb('shell', 'settings', 'put', 'global', 'transition_animation_scale', '0')
adb('shell', 'settings', 'put', 'global', 'animator_duration_scale', '0')
adb('shell', 'pm', 'clear', pkg)
adb('shell', 'monkey', '-p', pkg, '-c', 'android.intent.category.LAUNCHER', '1')
time.sleep(6)

skip_onboarding()
# A stray intent can leave another app (Gmail) in front; bring ours back
# before walking or every tap lands in the wrong app.
adb('shell', 'monkey', '-p', pkg, '-c', 'android.intent.category.LAUNCHER', '1')
time.sleep(3)
walk('en')
switch_language()
walk('ar')
print('done, %d screenshots' % shot_no[0])
