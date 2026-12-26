# store/placements — how the designed frames are drawn

`compose.py` draws a store frame from an app capture, in the template the shipped
Turkish set uses. Each locale has one config: the template numbers plus one entry
per frame (capture, headline, subline).

    python3 store/placements/compose.py store/placements/frames.json          # tr
    python3 store/placements/compose.py store/placements/frames-en-US.json    # en-US
    python3 store/placements/compose.py store/placements/frames-ar-SA.json    # ar-SA

## What is proven

Running that command rewrites `store/fastlane/screenshots/tr/designed-1290x2796/`
and the nine PNGs come out **byte for byte identical** to the committed ones
(`cmp` on all nine, 0 differing bytes). So the Turkish set is reproducible from
this repo alone: the captures in `test/screenshots/tr/`, the composer, and this
config. Nothing about it depends on the machine that runs it.

## Recomposed on 26 December

en-US (10 frames) and ar-SA (8) were drawn in an older template: white copy only,
no accent bar, copy block at y152..423, a heavier non-Quicksand face. No script in
this repo drew them, and the one that did is not in the repo at all, so the template
they were made in is gone. All eighteen frames have been recomposed into the Turkish
template, which is the only one this repo can reproduce.

Two rules were followed in doing it:

- **The copy is transcribed, not re-authored.** The English was read off the shipped
  en-US frames, and the Arabic off the shipped ar-SA frames - including the tashkeel
  the copy carries (تدرّب, تقدّم, يومًا, سؤالاً). A fresh translation would have quietly
  changed what the app says in Arabic, which is not something a re-layout is allowed
  to do. The capture each frame is drawn from was chosen by looking at the screen the
  shipped frame showed, not by matching copy to screen names.
- **Arabic is shaped, not spelled out.** `compose.py` now requires libraqm for an RTL
  frame and stops if it is missing, because without it the renderer draws isolated
  letter forms in visual order - Arabic that looks like a font problem but is a
  layout one, and that passes every size and byte check.

## Two templates, not one

- **Turkish** (what `frames.json` describes): copy at the top, Quicksand Bold
  headline at 74, Quicksand Medium subline at 38, a 150x8 cyan accent bar, ground
  `(6,60,92)` with a 96px grid, device at x129..1160 y453..2715, 3px border,
  radius 54.
- **en-US and ar-SA** (the older shipped sets): white copy only, no accent bar,
  copy block at y152..423, a heavier non-Quicksand face at roughly 84-94px, and
  the capture still inside the same device rect.

No script in this repo draws the en-US or ar-SA sets. `compose.py` was written
against the Turkish template, and its earlier docstring said it was measured off
`en-US/01.png` — it was not: en-US/01 has no accent bar and its copy sits 60px
lower. The Turkish set is the one the composer reproduces, and the nine identical
PNGs are the evidence.

Recomposing en-US and ar-SA into this template would change the art on a live
listing. That is not a thing to do on the strength of a diff; it needs a decision.

## The seed is part of the art

The captures must come from a run seeded so every screen shows the unlocked app
(`pro_cached` in `test/screenshot_test.dart`). A frame captured unseeded advertises
a video-gated free tier and asks the reader to watch an ad, which the store image
rules forbid. Regenerating these frames from an unseeded capture run produces
frames that must not be submitted, however clean the diff looks.

## Fonts

The four faces are vendored in `fonts/` with their licences, and `compose.py`
resolves them relative to itself. It checks each one twice before drawing: that
the file exists, and that the face inside it is the one its name claims. Both
checks matter, because a missing font does not fail on its own — FreeType's
fontconfig fallback opens a path that does not exist and hands back another face,
which renders, passes every size and byte check, and is the wrong picture. Both
were run against a deliberately broken tree and both went red.

## Dead file

`make_placements.py` and `placements.json` are not part of this pipeline. They
target Play feature graphics (3840x1646 and 3840x2560) from phone screenshots, and
`placements.json` holds a sentence where a font path belongs, so the script dies on
its own committed config and has never run successfully. Left in place with this
note rather than deleted, so nobody wires it up again by mistake.
