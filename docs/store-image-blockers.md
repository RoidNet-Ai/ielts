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

## 3. The Pro-state home panel has no source in this repo

`store/fastlane/screenshots/en-US/designed-1290x2796/01.png` shows the home in the
Pro state: `Pro: everything is open`, 26 of 720 answered, 4%, and no rewarded
button. Nothing in the repo produces that screen today.

What was checked, so this is not a guess:

- every branch (49 of them) and every commit that has ever touched
  `test/screenshots/en/01_home.png` (7 versions). None shows the Pro state. The
  closest are the free state at 51 of 720 (main) and an older build at 26 of 360.
- every version of `test/screenshot_test.dart` (11 commits). The captures in
  `test/screenshots/` are goldens written by that widget test, and no version of
  it seeds a Pro state.

The switch itself is in the app, not the harness: `lib/features/home/home_page.dart`
reads `ref.watch(billingProvider).pro`, and `lib/core/billing/billing.dart` reads
it from `prefs.getBool('pro_cached') ?? false`. So the panel was drawn somewhere
the cached flag was true - a device or emulator run, not the golden test, because
the test never sets that key.

That makes the fix small and it is not a capture run on a device: seed
`'pro_cached': true` alongside `progress_v1` in `test/screenshot_test.dart`, run
`flutter test test/screenshot_test.dart --update-goldens`, and the same test
writes the Pro-state home for every locale it walks - en, ar and tr - which is
also what removes the four free-plan lines from the Turkish set.

Until that happens, the English set leads with a panel that cannot be rebuilt
from the repo, and the Turkish set has no home panel at all.
