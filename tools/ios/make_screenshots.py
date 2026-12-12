#!/usr/bin/env python3
"""Build store/ios/screenshots/<locale>/<DISPLAY_TYPE>/*.png from the real
framed Apple shots in store/frames/apple (ar/en/tr, 1290x2796). Each shot is
letterboxed onto the exact App Store canvas without altering UI aspect; no
fake UI is drawn. Run by ios_publish.yml before publishing; output is not
committed, the sources are.
"""
import os
from PIL import Image

LOCALES = {"ar-SA": "store/frames/apple/ar",
           "en-US": "store/frames/apple/en",
           "tr": "store/frames/apple/tr"}
CANVASES = {"APP_IPHONE_67": (1290, 2796),   # 6.7-inch iPhone (live set)
            "APP_IPAD_PRO_3GEN_129": (2064, 2752)}  # 13-inch iPad


def canvas(src, size):
    im = Image.open(src).convert("RGB")
    if im.size == size:
        return im
    scale = min(size[0] / im.width, size[1] / im.height)
    resized = im.resize((round(im.width * scale), round(im.height * scale)),
                        Image.LANCZOS)
    # Background from the screenshot's own top-left pixel, no invented art.
    out = Image.new("RGB", size, im.getpixel((0, 0)))
    out.paste(resized, ((size[0] - resized.width) // 2,
                        (size[1] - resized.height) // 2))
    return out


def main():
    for locale, src_dir in LOCALES.items():
        if not os.path.isdir(src_dir):
            print(locale, "no source screenshots, skipped")
            continue
        files = sorted(f for f in os.listdir(src_dir)
                       if f.lower().endswith(".png"))[:10]
        for display_type, size in CANVASES.items():
            dst = os.path.join("store/ios/screenshots", locale, display_type)
            os.makedirs(dst, exist_ok=True)
            for i, name in enumerate(files, 1):
                canvas(os.path.join(src_dir, name), size).save(
                    os.path.join(dst, f"{i:02d}.png"))
            print(locale, display_type, len(files), "screenshots from", src_dir)


if __name__ == "__main__":
    main()
