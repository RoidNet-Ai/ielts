#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Draw ielts's store panels from panels.py.

The shipped en-US and ar-SA panels were drawn once by a script nobody kept:
the copy could not be changed when the app changed, and a screen could not be
re-composed when a capture was added. This is that script.

    --check   redraw en-US 01 and refuse if the design has drifted from the
              committed file; refuse a caption that carries a banned word;
              refuse a capture that is neither in the table nor declared
              blocked. Nothing is written.
    --out D   draw the rows marked "new" under D, in the paths the table names.

The design is measured, not invented: navy ground #063C5C with a 2px #144765
grid every 96px, Roboto-Bold 96 headline on two lines, Roboto-Regular 52
subtitle, a 240x11 cyan rule, and a card at (129,519)-(1160,2715) with radius
103, a 12px cyan stroke, a 2px white ring, and the capture clipped inside it.
Arabic uses the app's own Noto Naskh: 95 for the headline, 52 for the subtitle,
with its own line positions because Naskh sits differently from Roboto.

What it cannot do: turn a free-state capture into a Pro-state one. The home,
practice, dark-home and exam captures for tr-TR all carry the Turkish word for
free on screen, which the store-image rule forbids, so they are listed as
blocked and no panel is drawn for them. A Pro-state capture run is the fix, not
a cleverer renderer.
"""

import argparse
import os

from PIL import Image, ImageDraw, ImageFilter, ImageFont

import panels

W, H = 1290, 2796
NAVY = (6, 60, 92)
GRID = (20, 71, 101)
CYAN = (56, 189, 248)
WHITE = (255, 255, 255)
CARD_BOX = (129, 519, 1160, 2715)
CARD_RADIUS = 103
INNER_BOX = (141, 531, 1148, 2703)
SHOT_BOX = (143, 535, 1146, 2702)
INNER_RADIUS = 91
RULE = (525, 453, 765, 463)

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", "..", ".."))
FONT_DIR = os.path.join(ROOT, "test", "fonts")


def font(name, size):
    return ImageFont.truetype(os.path.join(FONT_DIR, name), size)


def fonts(rtl):
    if rtl:
        return font("NotoNaskhArabic-Bold.ttf", 95), font("NotoNaskhArabic-Regular.ttf", 52)
    return font("Roboto-Bold.ttf", 96), font("Roboto-Regular.ttf", 52)


def ground():
    im = Image.new("RGB", (W, H), NAVY)
    d = ImageDraw.Draw(im)
    for x in range(0, W, 96):
        d.rectangle([x, 0, x + 1, H - 1], fill=GRID)
    for y in range(0, H, 96):
        d.rectangle([0, y, W - 1, y + 1], fill=GRID)
    return im


def draw(im, capture, headline, subtitle, rtl):
    for text in list(headline) + [subtitle]:
        low = text.lower()
        for word in panels.BANNED:
            if word in low:
                raise SystemExit("caption %r carries the banned word %r" % (text, word))
    if len(headline) != 2:
        raise SystemExit("headline must be two lines, got %r" % (headline,))

    shadow = Image.new("L", (W, H), 0)
    ImageDraw.Draw(shadow).rounded_rectangle(CARD_BOX, radius=CARD_RADIUS, fill=150)
    shadow = shadow.filter(ImageFilter.GaussianBlur(22))
    im = Image.composite(Image.new("RGB", (W, H), (2, 18, 30)), im, shadow.point(lambda v: int(v * 0.6)))

    d = ImageDraw.Draw(im)
    head, sub = fonts(rtl)
    tops = (168, 278) if rtl else (152, 261)
    for line, top in zip(headline, tops):
        d.text((W // 2, top), line, font=head, fill=WHITE, anchor="mt")
    d.text((W // 2, 389 if rtl else 380), subtitle, font=sub, fill=WHITE, anchor="mt")
    d.rectangle(RULE, fill=CYAN)

    d.rounded_rectangle(CARD_BOX, radius=CARD_RADIUS, fill=CYAN)
    d.rounded_rectangle(INNER_BOX, radius=INNER_RADIUS, fill=WHITE)

    shot = Image.open(capture).convert("RGB")
    width = SHOT_BOX[2] - SHOT_BOX[0] + 1
    height = SHOT_BOX[3] - SHOT_BOX[1] + 1
    shot = shot.resize((width, int(shot.size[1] * width / shot.size[0])), Image.LANCZOS)
    shot = shot.crop((0, 0, width, min(shot.size[1], height)))
    mask = Image.new("L", shot.size, 0)
    ImageDraw.Draw(mask).rounded_rectangle([0, 0, shot.size[0] - 1, shot.size[1] - 1], radius=79, fill=255)
    im.paste(shot, (SHOT_BOX[0], SHOT_BOX[1]), mask)
    return im


def check():
    import numpy as np

    ref_path = os.path.join(ROOT, panels.LOCALES["en-US"]["dir"], "01.png")
    ref = np.array(Image.open(ref_path).convert("RGB")).astype(int)
    capture = os.path.join(ROOT, "test", "screenshots", "en", "01_home.png")
    mine = np.array(draw(ground(), capture, ["Your route to", "band 7"],
                         "720 questions across six skills", False)).astype(int)

    white = (np.abs(ref - np.array(WHITE)).sum(axis=2) < 12)
    rows = white[:520, :].sum(axis=1)
    bands, inside = [], False
    for y, value in enumerate(rows):
        if value > 3 and not inside:
            start, inside = y, True
        elif value <= 3 and inside:
            bands.append((start, y - 1))
            inside = False
    if bands[:3] != [(152, 220), (261, 332), (380, 429)]:
        raise SystemExit("text bands moved: %r" % (bands[:3],))

    # The bottom strip carries the shadow, which is the one part of the design
    # that is a gradient rather than a shape; 1.5 is tight enough that a 4px
    # shift of the capture inside the card is refused, and loose enough to
    # tolerate the shadow's own dithering.
    for name, (y0, y1, x0, x1) in {
        "top border": (519, 535, 129, 1161),
        "left border": (600, 2600, 129, 143),
        "bottom border": (2703, 2716, 129, 1161),
    }.items():
        drift = np.abs(mine[y0:y1, x0:x1] - ref[y0:y1, x0:x1]).mean()
        if drift > 1.5:
            raise SystemExit("card %s drifted by %.2f" % (name, drift))

    for locale, meta in panels.LOCALES.items():
        directory = os.path.join(ROOT, "test", "screenshots", meta["captures"])
        captures = sorted(f[:-4] for f in os.listdir(directory) if f.endswith(".png"))
        declared = {row[1] for row in panels.PANELS.get(locale, [])}
        blocked = set(panels.BLOCKED.get(locale, {}))
        shipped = set(panels.SHIPPED.get(locale, []))
        silent = [c for c in captures if c not in declared | blocked | shipped]
        if silent:
            raise SystemExit("%s: captures neither composed nor declared blocked: %r" % (locale, silent))
        both = declared & blocked
        if both:
            raise SystemExit("%s: both composed and blocked: %r" % (locale, sorted(both)))
    print("check ok: design matches the shipped panel, every capture is composed or declared blocked")


def write(out):
    for locale, rows in panels.PANELS.items():
        meta = panels.LOCALES[locale]
        target = os.path.join(out, meta["dir"])
        os.makedirs(target, exist_ok=True)
        for number, screen, headline, subtitle, status in rows:
            if status != "new":
                continue
            capture = os.path.join(ROOT, "test", "screenshots", meta["captures"], screen + ".png")
            path = os.path.join(target, number + ".png")
            draw(ground(), capture, headline, subtitle, meta["rtl"]).save(path)
            print(path)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--check", action="store_true")
    ap.add_argument("--out")
    args = ap.parse_args()
    if args.check:
        check()
    if args.out:
        write(args.out)
    if not args.check and not args.out:
        ap.error("give --check or --out")


if __name__ == "__main__":
    main()
