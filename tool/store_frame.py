#!/usr/bin/env python3
"""Compose Google Play phone screenshots (1080x1920) from raw app screenshots.

Every pixel of a store frame is drawn here: the background gradient, the two
decorative circles, the phone chrome, the caption, the subtitle and the accent
bar. The only input from the app is the raw screenshot, which is fitted into the
phone screen without distortion.

Geometry was measured off the frames already published on Play (fastlane/
metadata/android/*/images/phoneScreenshots), so a rebuild reproduces the
existing design rather than inventing a new one.

Usage:
  python3 tool/store_frame.py --lang tr-TR --screens test/screenshots/tr \
      --out fastlane/metadata/android/tr-TR/images/phoneScreenshots
  python3 tool/store_frame.py --lang tr-TR --screens test/screenshots/tr \
      --out /tmp/out --only 5            # one frame
  python3 tool/store_frame.py --selftest # compare against committed frames
"""
import argparse
import os
import sys

import numpy as np
from PIL import Image, ImageDraw, ImageFilter, ImageFont

W, H = 1080, 1920

# --- palette ---------------------------------------------------------------
BG_TOP = np.array([74.0, 8.0, 40.0])
BG_BOTTOM = np.array([191.0, 51.0, 110.0])
ACCENT = (255, 200, 87)
FG = (255, 255, 255)
FG2 = (250, 222, 234)
BEZEL = (20, 20, 24)

# --- tunable geometry (calibrated against the committed frames) ------------
PARAMS = dict(
    # decorative circles: centre, radius, additive colour plane (A, Bx, By) per channel
    circle_tr=(999.9, 80.0, 339.9,
               ((33.07, -0.00044, -0.01131),
                (35.70, -0.00037, -0.00587),
                (10.80, -0.00045, -0.01307))),
    circle_bl=(60.0, 1920.0, 700.0,
               ((13.63, 0.00029, -0.00533),
                (20.19, 0.00083, -0.00405),
                (19.06, 0.00059, -0.00514))),
    # phone chrome
    bezel_rect=(96, 338, 984, 1920),
    screen_rect=(110, 352, 970, 1920),
    bezel_radius=70,
    screen_radius=51,
    shadow_sigma=26.0,
    shadow_strength=0.48,
    shadow_dy=16,
    # caption block: PIL draws from the top of the ascent, so these anchors are
    # the draw position whose ink lands at rows 124 and 223.
    caption_anchor=(70, 109),
    caption_size=76,
    subtitle_anchor=(70, 216),
    subtitle_size=38,
    accent_rect=(70, 286, 121, 9),
    accent_radius=4.5,
)

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(HERE)
FONT_DIR = os.path.join(HERE, 'fonts')
CAIRO_DIR = os.path.join(REPO, 'assets', 'fonts', 'cairo')


def fonts_for(lang):
    """Caption fonts: Cairo carries the Arabic caption, Roboto the Latin ones."""
    if lang.startswith('ar'):
        return (os.path.join(CAIRO_DIR, 'Cairo-ExtraBold.ttf'),
                os.path.join(CAIRO_DIR, 'Cairo-Regular.ttf'))
    return (os.path.join(FONT_DIR, 'Roboto-Bold.ttf'),
            os.path.join(FONT_DIR, 'Roboto-Regular.ttf'))


def gradient():
    t = (np.arange(H, dtype=np.float64) / (H - 1))[:, None, None]
    rows = BG_TOP[None, None, :] + (BG_BOTTOM - BG_TOP)[None, None, :] * t
    return np.ascontiguousarray(np.broadcast_to(rows, (H, W, 3)))


def circle_layer(spec, shape, ss=3):
    """Anti-aliased disc coverage plus the additive colour plane inside it."""
    cx, cy, r, planes = spec
    h, w = shape
    yy, xx = np.mgrid[0:h, 0:w]
    # supersampled coverage of the disc edge
    yyf = yy.astype(np.float64)[:, :, None] + (np.arange(ss) + 0.5) / ss - 0.5
    xxf = xx.astype(np.float64)[:, :, None] + (np.arange(ss) + 0.5) / ss - 0.5
    inside = ((xxf - cx) ** 2 + (yyf - cy) ** 2) <= r * r
    cov = inside.mean(axis=2)
    out = np.zeros((h, w, 3))
    for ch, (a, bx, by) in enumerate(planes):
        out[:, :, ch] = cov * (a + bx * xx + by * yy)
    return out


def rounded_mask(size, radius, ss=3):
    w, h = size
    m = Image.new('L', (w * ss, h * ss), 0)
    d = ImageDraw.Draw(m)
    d.rounded_rectangle((0, 0, w * ss - 1, h * ss - 1), radius=radius * ss, fill=255)
    return np.asarray(m.resize((w, h), Image.LANCZOS), dtype=np.float64) / 255.0


def paste_masked(base, patch, mask, box):
    """Alpha-composite patch (h,w,3) into base using mask (h,w) at box=(x0,y0)."""
    x0, y0 = box
    h, w = mask.shape
    region = base[y0:y0 + h, x0:x0 + w]
    m = mask[:, :, None]
    base[y0:y0 + h, x0:x0 + w] = region * (1.0 - m) + patch * m


def fit_cover(img, size):
    """Scale by width, keep the top, crop or extend the bottom; never distorts.

    Every screenshot keeps the same scale in the frame, so a shortened capture
    (the Turkish home screen is cut above the letter list) does not make the app
    look bigger than in the frames around it. The strip left under a shortened
    capture is filled with the colour of its last row, which is the page
    background it was cut on.
    """
    tw, th = size
    sw, sh = img.size
    nw = tw
    nh = int(round(sh * tw / sw))
    res = img.resize((nw, nh), Image.LANCZOS)
    if nh >= th:
        return res.crop((0, 0, tw, th))
    out = Image.new('RGB', (tw, th), tuple(int(v) for v in res.getpixel((tw // 2, nh - 1))))
    out.paste(res, (0, 0))
    return out


def draw_text(base, text, font_path, size, colour, anchor, rtl=False):
    """Draw text at a fixed anchor so every caption starts in the same place."""
    font = ImageFont.truetype(font_path, size)
    layer = Image.new('RGBA', (W, H), (0, 0, 0, 0))
    x, y = anchor
    d = ImageDraw.Draw(layer)
    d.text((W - x, y) if rtl else (x, y), text, font=font,
           fill=colour + (255,), anchor='ra' if rtl else 'la')
    arr = np.asarray(layer, dtype=np.float64)
    alpha = arr[:, :, 3] / 255.0
    base[:] = base * (1.0 - alpha[:, :, None]) + arr[:, :, :3] * alpha[:, :, None]


def text_layer(text, font_path, size, colour):
    """Render text tightly cropped to its ink, return (rgb, alpha)."""
    font = ImageFont.truetype(font_path, size)
    pad = size
    probe = Image.new('L', (10, 10), 0)
    box = ImageDraw.Draw(probe).textbbox((0, 0), text, font=font)
    w = box[2] - box[0] + 2 * pad
    h = box[3] - box[1] + 2 * pad
    layer = Image.new('L', (w, h), 0)
    ImageDraw.Draw(layer).text((pad - box[0], pad - box[1]), text, font=font, fill=255)
    arr = np.asarray(layer, dtype=np.float64)
    ys, xs = np.nonzero(arr > 0)
    arr = arr[ys.min():ys.max() + 1, xs.min():xs.max() + 1]
    rgb = np.zeros(arr.shape + (3,))
    rgb[:, :] = colour
    return rgb, arr / 255.0


def compose(screen_path, caption, subtitle, out_path, lang, params=None,
            rtl=None, screen_crop=None, crop=None):
    p = dict(PARAMS)
    if params:
        p.update(params)
    if rtl is None:
        rtl = lang.startswith('ar')

    base = gradient()
    shape = (H, W)
    for key in ('circle_tr', 'circle_bl'):
        base += circle_layer(p[key], shape)

    # --- shadow behind the phone
    bx0, by0, bx1, by1 = p['bezel_rect']
    sil = rounded_mask((bx1 - bx0, by1 - by0), p['bezel_radius'])
    shadow = Image.new('L', (W, H), 0)
    shadow.paste(Image.fromarray((sil * 255).astype(np.uint8)), (int(bx0), int(round(by0 + p['shadow_dy']))))
    shadow = np.asarray(shadow.filter(
        ImageFilter.GaussianBlur(float(p['shadow_sigma']))), dtype=np.float64) / 255.0
    base *= (1.0 - float(p['shadow_strength']) * shadow[:, :, None])

    # --- bezel
    bez_mask = rounded_mask((bx1 - bx0, by1 - by0), p['bezel_radius'])
    paste_masked(base, np.broadcast_to(np.array(BEZEL, float), (by1 - by0, bx1 - bx0, 3)),
                 bez_mask, (bx0, by0))

    # --- screen content
    sx0, sy0, sx1, sy1 = p['screen_rect']
    if screen_crop is not None:
        shot = Image.open(screen_crop).convert('RGB')
    else:
        shot = Image.open(screen_path).convert('RGB')
    if crop is not None:
        shot = shot.crop((0, 0, shot.size[0], int(round(shot.size[1] * crop))))
    shot = fit_cover(shot, (sx1 - sx0, sy1 - sy0))
    scr = np.asarray(shot, dtype=np.float64)
    scr_mask = rounded_mask((sx1 - sx0, sy1 - sy0), p['screen_radius'])
    paste_masked(base, scr, scr_mask, (sx0, sy0))

    # --- caption block
    fb, fr = fonts_for(lang)
    for text, font_path, size, anchor, colour in (
            (caption, fb, p['caption_size'], p['caption_anchor'], FG),
            (subtitle, fr, p['subtitle_size'], p['subtitle_anchor'], FG2)):
        draw_text(base, text, font_path, size, colour, anchor, rtl)

    ax, ay, aw, ah = p['accent_rect']
    acc = rounded_mask((aw, ah), p['accent_radius'], ss=4)
    paste_masked(base, np.broadcast_to(np.array(ACCENT, float), (ah, aw, 3)), acc, (ax, ay))

    img = Image.fromarray(np.clip(np.rint(base), 0, 255).astype(np.uint8))
    if out_path:
        os.makedirs(os.path.dirname(os.path.abspath(out_path)), exist_ok=True)
        img.save(out_path, 'PNG')
    return img



# --- feature graphic (1024x500) -------------------------------------------
# The published banner is a composition of the gradient, the accent disc, the
# app icon, the title block and two overlapping phone mockups. That layout is
# committed as tool/assets/feature-<lang>.png and only the two mockup screens
# are replaced here, with rectangles measured off that chrome and stored in
# tool/feature_rects.json. Everything outside them stays the published design.
FEATURE_CHROME = os.path.join(HERE, 'assets', 'feature-%s.png')
FEATURE_RECTS = os.path.join(HERE, 'feature_rects.json')


def feature_rects(lang):
    import json
    with open(FEATURE_RECTS, encoding='utf-8') as f:
        return json.load(f)[lang]


def feature_compose(lang, back_path, front_path, out_path):
    base = Image.open(FEATURE_CHROME % lang).convert('RGB')
    r = feature_rects(lang)
    bx0, by0, bx1, by1 = r['back']
    fx0, fy0, fx1, fy1 = r['front']
    out = base.copy()
    # back mockup first, then put the front phone's chrome back over the overlap
    # and draw the front screen, so the two phones keep their original stacking.
    out.paste(fit_cover(Image.open(back_path).convert('RGB'), (bx1 - bx0, by1 - by0)),
              (bx0, by0))
    out.paste(base.crop((fx0, fy0, fx1, fy1)), (fx0, fy0))
    out.paste(fit_cover(Image.open(front_path).convert('RGB'), (fx1 - fx0, fy1 - fy0)),
              (fx0, fy0))
    if out_path:
        os.makedirs(os.path.dirname(os.path.abspath(out_path)), exist_ok=True)
        out.save(out_path, 'PNG')
    return out


def feature_selftest():
    """Feed each banner its own mockup pixels back; a correct layout is a no-op."""
    worst = 0.0
    for lang in ('en-US', 'ar', 'tr-TR'):
        base = Image.open(FEATURE_CHROME % lang).convert('RGB')
        r = feature_rects(lang)
        tmp = []
        for k in ('back', 'front'):
            x0, y0, x1, y1 = r[k]
            p = '/tmp/feature_selftest_%s_%s.png' % (lang, k)
            base.crop((x0, y0, x1, y1)).save(p)
            tmp.append(p)
        got = feature_compose(lang, tmp[0], tmp[1], None)
        d = np.abs(np.asarray(got, dtype=np.float64) - np.asarray(base, dtype=np.float64))
        d = d.max(axis=2)
        print('%-6s feature selftest mean abs diff %.4f  >24 %.4f%%' % (
            lang, d.mean(), 100.0 * (d > 24).mean()))
        worst = max(worst, d.mean())
    return 0 if worst < 0.01 else 1


def captions():
    import json
    with open(os.path.join(HERE, 'store_captions.json'), encoding='utf-8') as f:
        return json.load(f)


def refuse_claims():
    """Run the fleet's copy gates over store_captions.json before drawing.

    The captions are already a data file - this is the config - so what was
    missing was anything that read them as copy. Refuses rather than skipping
    when the sheet is not importable: a gate that silently skips is how a free
    claim shipped in another app's art.
    """
    sheet = os.environ.get('SHEET_DIR') or os.path.abspath(
        os.path.join(REPO, '..', 'roidnet-workflows', 'store-sheet'))
    if os.path.isdir(os.path.join(sheet, 'store-sheet')):
        sheet = os.path.join(sheet, 'store-sheet')
    if not os.path.isdir(os.path.join(sheet, 'sheet')):
        raise SystemExit('copy gates not importable: set SHEET_DIR to a '
                         'roidnet-workflows checkout (looked in %s)' % sheet)
    sys.path.insert(0, sheet)
    from sheet import gates
    frames = []
    for lang, caps in captions().items():
        for entry in caps:
            caption, subtitle = entry[0], entry[1]
            frames.append({'lang': lang, 'pill': '', 'sub': subtitle,
                           'lines': [[(caption, True)]]})
    bad = gates.no_price_claims(frames) or []
    if bad:
        for x in (bad if isinstance(bad, (list, tuple)) else [bad]):
            print('REFUSED:', x)
        raise SystemExit(1)
    print('copy gates: clean')


def main(argv=None):
    refuse_claims()
    ap = argparse.ArgumentParser()
    ap.add_argument('--lang')
    ap.add_argument('--screens')
    ap.add_argument('--out')
    ap.add_argument('--only', type=int, help='build a single frame number')
    ap.add_argument('--selftest', action='store_true')
    ap.add_argument('--feature-selftest', action='store_true')
    ap.add_argument('--feature', help='language code, e.g. tr-TR')
    ap.add_argument('--frames', help='back,front screenshot numbers, e.g. 2,3')
    args = ap.parse_args(argv)

    if args.selftest:
        return selftest()
    if args.feature_selftest:
        return feature_selftest()
    if args.feature:
        if not (args.screens and args.frames and args.out):
            ap.error('--feature needs --screens, --frames and --out')
        b, f = [x.strip() for x in args.frames.split(',')]
        feature_compose(args.feature,
                        os.path.join(args.screens, b + '.png'),
                        os.path.join(args.screens, f + '.png'),
                        args.out)
        print('wrote', args.out)
        return 0
    if not (args.lang and args.screens and args.out):
        ap.error('--lang, --screens and --out are required')
    caps = captions()[args.lang]
    numbers = [args.only] if args.only else list(range(1, len(caps) + 1))
    # Per language, not one literal for the whole set: this app ships six frames
    # per language, and a caption list that lost an entry would silently ship
    # five. The loop below already names a capture that is missing; this names a
    # caption that is gone.
    if not args.only:
        assert len(caps) == 6, (
            'store set shrank: %d frames for %s, 6 expected' % (len(caps), args.lang))
        have = sorted(f for f in os.listdir(args.screens) if f.endswith('.png'))
        if len(have) < len(caps):
            raise SystemExit('capture set shrank: %d captures in %s, %d frames owed'
                             % (len(have), args.screens, len(caps)))
        # And the reverse: a capture nothing composes is a file that will be
        # wrong one day with nobody watching. This tree is committed, so an
        # orphan can sit here forever - twelve did, 7.png to 10.png in each
        # language, shot by the walk and never used by the set.
        extra = [f for f in have if f not in ('%d.png' % n for n in range(1, len(caps) + 1))]
        if extra:
            raise SystemExit('captures no frame composes: %s in %s'
                             % (', '.join(extra[:10]), args.screens))
    for n in numbers:
        entry = caps[n - 1]
        caption, subtitle = entry[0], entry[1]
        crop = entry[2] if len(entry) > 2 else None
        src = os.path.join(args.screens, '%d.png' % n)
        if not os.path.exists(src):
            raise SystemExit('missing screenshot: %s' % src)
        dst = os.path.join(args.out, '%02d.png' % n)
        compose(src, caption, subtitle, dst, args.lang, crop=crop)
        print('wrote', dst)


def selftest():
    """Composite the committed frames from their own screen area and diff."""
    import json
    caps = captions()
    lang = 'tr-TR'
    od = os.path.join(REPO, 'fastlane', 'metadata', 'android', lang,
                      'images', 'phoneScreenshots')
    worst = 0.0
    for n in range(1, len(caps[lang]) + 1):
        ref_path = os.path.join(od, '%02d.png' % n)
        ref = np.asarray(Image.open(ref_path).convert('RGB'), dtype=np.float64)
        x0, y0, x1, y1 = PARAMS['screen_rect']
        crop = '/tmp/selftest_screen.png'
        Image.open(ref_path).convert('RGB').crop((x0, y0, x1, y1)).save(crop)
        entry = caps[lang][n - 1]
        caption, subtitle = entry[0], entry[1]
        got = compose(None, caption, subtitle, '/tmp/selftest_out.png', lang,
                      screen_crop=crop)
        got = np.asarray(got, dtype=np.float64)
        diff = np.abs(got - ref)
        print('frame %02d  mean abs diff %.3f  max %.0f  >24: %.4f%%' % (
            n, diff.mean(), diff.max(), 100.0 * (diff.max(axis=2) > 24).mean()))
        worst = max(worst, diff.mean())
        if n == 5:
            Image.fromarray((np.clip(diff.max(axis=2) * 6, 0, 255)).astype(np.uint8)).save(
                '/downloads/selftest-diff-05.png')
    print('worst mean abs diff %.3f' % worst)
    return 0


if __name__ == '__main__':
    sys.exit(main())
