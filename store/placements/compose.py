#!/usr/bin/env python3
"""Compose store frames from app captures, in the template the shipped Turkish set uses.

Measured from store/fastlane/screenshots/tr/designed-1290x2796/01.png rather than
guessed, because the script that produced the older sets is not in the repo. This
docstring used to name en-US/01.png; it was wrong, and the difference is visible -
en-US/01 has no accent bar, its copy is white only and starts at y152, and it is
set in a heavier face. Those two sets are a different template. This one is the
Turkish set's, and frames.json reproduces all nine of its frames byte for byte:

    canvas      1290 x 2796
    ground      (6, 60, 92) with a 96 px grid in (20, 71, 101)
    device      x 129..1160, y 453..2715, 3 px border in (56, 189, 248)
    copy        headline, subline and a cyan accent bar, centred above the device

The capture is scaled to the device width, never stretched, and the screen is
anchored at the device's top edge and continues past its bottom edge: a capture
fitted whole into the frame shrinks the app and leaves the device's own bezel
around a smaller screen, which is not what a phone or tablet frame looks like.
A frame may set crop_bottom to end a screen at a row boundary, for a capture
whose lower rows are purchase and legal rows the store image rules keep out of
a frame.

SEED: the captures are not neutral. They must be taken with pro_cached seeded so
every screen shows the unlocked app. A capture from an unseeded run advertises a
video-gated free tier and asks the reader to watch an ad, which the store image
rules forbid - so the seed is a correctness input of the art, as much as the
capture itself. Regenerating these frames from a fresh, unseeded capture run
produces frames that must not be submitted.

FONTS: the four faces are vendored in store/placements/fonts/ and resolved
relative to this file, so the output does not depend on what fonts the machine
running it happens to have. A missing font is an error; it is never substituted,
because a substituted face still renders, still passes every byte and size check,
and is the wrong picture.

    python3 store/placements/compose.py <frames.json>
"""
import json
import os
import sys

from PIL import Image, ImageDraw, ImageFont, features

HERE = os.path.dirname(os.path.abspath(__file__))
FONT_DIR = os.path.join(HERE, 'fonts')
BOLD = os.path.join(FONT_DIR, 'Quicksand-Bold.ttf')
REG = os.path.join(FONT_DIR, 'Quicksand-Medium.ttf')
AR_BOLD = os.path.join(FONT_DIR, 'NotoKufiArabic-Bold.ttf')
AR_REG = os.path.join(FONT_DIR, 'NotoKufiArabic-Regular.ttf')


EXPECTED = {
    'Quicksand-Bold.ttf': 'Quicksand',
    'Quicksand-Medium.ttf': 'Quicksand Medium',
    'NotoKufiArabic-Bold.ttf': 'Noto Kufi Arabic',
    'NotoKufiArabic-Regular.ttf': 'Noto Kufi Arabic',
}


def font(path, size, rtl=False):
    # Two checks, because a missing font does not fail loudly on its own:
    # FreeType's fontconfig fallback happily opens a path that does not exist and
    # hands back some other face. A substituted face renders, passes every byte
    # and size check, and is the wrong picture - so the run stops here instead.
    if not os.path.exists(path):
        raise SystemExit('font missing: %s (fonts are vendored; nothing is substituted)' % path)
    # Arabic must be shaped, not spelled out letter by letter: without libraqm the
    # renderer draws isolated forms in visual order, which is not Arabic and looks
    # like a font problem rather than a layout one. Fail instead of drawing it.
    if rtl:
        if not features.check('raqm'):
            raise SystemExit('libraqm is required to shape Arabic; it is not available here')
        face = ImageFont.truetype(path, size, layout_engine=ImageFont.Layout.RAQM)
    else:
        face = ImageFont.truetype(path, size)
    want = EXPECTED.get(os.path.basename(path))
    if want and face.getname()[0] != want:
        raise SystemExit('font %s is %r, expected %r' % (path, face.getname()[0], want))
    return face


def tlen(d, text, f, dirn):
    return d.textlength(text, font=f, direction=dirn) if dirn else d.textlength(text, font=f)


def put(d, xy, text, f, fill, dirn):
    if dirn:
        d.text(xy, text, font=f, fill=fill, direction=dirn)
    else:
        d.text(xy, text, font=f, fill=fill)


def wrap(d, text, f, maxw, dirn=None):
    lines, cur = [], ''
    for word in text.split():
        trial = (cur + ' ' + word).strip()
        if tlen(d, trial, f, dirn) <= maxw or not cur:
            cur = trial
        else:
            lines.append(cur)
            cur = word
    if cur:
        lines.append(cur)
    return lines


def compose(capture, headline, subline, out, cfg, rtl=False):
    W, H = cfg['size']
    bg, grid = tuple(cfg['bg']), tuple(cfg['grid'])
    accent = tuple(cfg['accent'])
    canvas = Image.new('RGB', (W, H), bg)
    d = ImageDraw.Draw(canvas)
    for x in range(cfg['grid_step'] // 2, W, cfg['grid_step']):
        d.line([(x, 0), (x, H)], fill=grid)
    for y in range(cfg['grid_step'] // 2, H, cfg['grid_step']):
        d.line([(0, y), (W, y)], fill=grid)

    bold = AR_BOLD if rtl else BOLD
    reg = AR_REG if rtl else REG
    fh = font(bold, cfg['headline_size'], rtl)
    fs = font(reg, cfg['sub_size'], rtl)
    dirn = 'rtl' if rtl else None
    margin = cfg['margin']
    y = cfg['copy_top']
    for line in wrap(d, headline, fh, W - 2 * margin, dirn):
        w = tlen(d, line, fh, dirn)
        put(d, ((W - w) / 2, y), line, fh, (255, 255, 255), dirn)
        y += int(cfg['headline_size'] * 1.16)
    y += cfg['sub_gap']
    for line in wrap(d, subline, fs, W - 2 * margin, dirn):
        w = tlen(d, line, fs, dirn)
        put(d, ((W - w) / 2, y), line, fs, (224, 242, 254), dirn)
        y += int(cfg['sub_size'] * 1.25)
    bar_w, bar_h = cfg['bar']
    bx = (W - bar_w) // 2
    d.rectangle([bx, y + cfg['bar_gap'], bx + bar_w, y + cfg['bar_gap'] + bar_h], fill=accent)

    x0, y0, x1, y1 = cfg['device']
    shot = Image.open(capture).convert('RGB')
    if cfg.get('crop_bottom'):
        # End the screen at a row boundary when a frame's copy is carried by the
        # rows above and the rest of the list is purchase and legal rows the
        # store-image rules keep out of a frame.
        shot = shot.crop((0, 0, shot.width, int(shot.height * cfg['crop_bottom'])))
    dw, dh = x1 - x0, y1 - y0
    # Fill the device width and let the screen continue past the device's bottom
    # edge, the way the shipped sets do: a capture fitted whole into the frame
    # shrinks the app and puts the device's own bezel around a smaller screen,
    # which is not what a phone or tablet frame looks like.
    scale = dw / shot.width
    sw, sh = dw, int(shot.height * scale)
    shot = shot.resize((sw, sh), Image.LANCZOS)
    if sh > dh:
        shot = shot.crop((0, 0, sw, dh))
        sh = dh
    radius = cfg['radius']
    mask = Image.new('L', (sw, sh), 0)
    ImageDraw.Draw(mask).rounded_rectangle([0, 0, sw - 1, sh - 1], radius=radius, fill=255)
    px, py = x0, y0
    canvas.paste(shot, (px, py), mask)
    d.rounded_rectangle([x0, y0, x1, y1], radius=radius, outline=accent, width=cfg['border'])
    canvas.save(out)
    return (sw, sh)


def main():
    cfg = json.load(open(sys.argv[1], encoding='utf-8'))
    made = 0
    for fr in cfg['frames']:
        out = os.path.join(cfg['out'], fr['out'])
        os.makedirs(os.path.dirname(out), exist_ok=True)
        size = compose(fr['capture'], fr['headline'], fr['subline'], out,
                       cfg, fr.get('rtl', False))
        made += 1
        print('%-40s %s' % (fr['out'], size))
    print('%d frames' % made)


if __name__ == '__main__':
    main()
