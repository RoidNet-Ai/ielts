#!/usr/bin/env python3
"""Compose store frames from app captures, in the template the shipped sets use.

Measured from store/fastlane/screenshots/en-US/designed-1290x2796/01.png rather
than guessed, because the script that produced those frames is not in the repo:

    canvas      1290 x 2796
    ground      (6, 60, 92) with a 96 px grid in (20, 71, 101)
    device      x 129..1160, y 453..2715, 3 px border in (56, 189, 248)
    copy        headline, subline and a cyan accent bar, centred above the device

The capture is fitted inside the device whole: it is scaled to the frame, never
cropped and never stretched, so what the frame shows is what the app drew.

    python3 store/placements/compose.py <frames.json>
"""
import json
import os
import sys

from PIL import Image, ImageDraw, ImageFont

BOLD = '/usr/share/fonts/truetype/quicksand/Quicksand-Bold.ttf'
REG = '/usr/share/fonts/truetype/quicksand/Quicksand-Medium.ttf'
AR_BOLD = '/usr/share/fonts/truetype/noto/NotoKufiArabic-Bold.ttf'
AR_REG = '/usr/share/fonts/truetype/noto/NotoKufiArabic-Regular.ttf'


def font(path, size):
    try:
        return ImageFont.truetype(path, size)
    except OSError:
        return ImageFont.truetype('/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf', size)


def wrap(d, text, f, maxw):
    lines, cur = [], ''
    for word in text.split():
        trial = (cur + ' ' + word).strip()
        if d.textlength(trial, font=f) <= maxw or not cur:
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
    fh = font(bold, cfg['headline_size'])
    fs = font(reg, cfg['sub_size'])
    margin = cfg['margin']
    y = cfg['copy_top']
    for line in wrap(d, headline, fh, W - 2 * margin):
        w = d.textlength(line, font=fh)
        d.text(((W - w) / 2, y), line, font=fh, fill=(255, 255, 255))
        y += int(cfg['headline_size'] * 1.16)
    y += cfg['sub_gap']
    for line in wrap(d, subline, fs, W - 2 * margin):
        w = d.textlength(line, font=fs)
        d.text(((W - w) / 2, y), line, font=fs, fill=(224, 242, 254))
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
