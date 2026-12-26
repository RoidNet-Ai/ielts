# Store-image blockers in ielts

Two kinds of thing stop a screen from going into a store set. Neither is fixed by
redrawing it, so both are written down here rather than worked around in the
panel table.

## 1. The capture carries a claim the store-image rule forbids

The rule: no free claim, no price, no discount anywhere in the image, including
inside the app screen the panel shows. The Turkish captures are all in the free
state, and four of them print the free-plan line on screen:

| capture | the line on screen |
| --- | --- |
| `test/screenshots/tr/01_home.png` | `Ücretsiz açık: 720 sorudan 252 tanesi` |
| `test/screenshots/tr/06_practice.png` | `Ücretsiz: 120 sorudan · 42 · 78 kilitli` |
| `test/screenshots/tr/08_dark_home.png` | `Ücretsiz açık: 720 sorudan 252 tanesi` |
| `test/screenshots/tr/04_exam.png` | `Ücretsiz plan açık sorularınızı kullanır` |

The shipped English and Arabic home panels show `Pro: everything is open`
instead, so they were drawn from Pro-state captures that were never committed.
Re-shooting those four screens in the Pro state is the fix. Until then the
Turkish set has no home screen, and the panel table declares the gap.

## 2. The app renders a mixed-direction string wrongly

`test/screenshots/ar/09_search.png` shows the search screen with an English
prompt inside an Arabic layout. The app prints it as two lines with the colon at
the start of the second one:

```
Choose the word closest in
:meaning to UBIQUITOUS
```

The string itself is `Choose the word closest in meaning to UBIQUITOUS:`. The
prompt is being laid out under the Arabic paragraph direction instead of being
isolated as an English run, so the trailing colon is reordered to the front. It
is an app defect, not a capture defect: any Arabic user who searches sees it.
It belongs to the app lane.

Until it is fixed, the tenth Arabic panel cannot be search. That is why ar-SA
ships nine panels and not ten.
