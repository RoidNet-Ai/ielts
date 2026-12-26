# Store-image blockers in ielts

Two kinds of thing stop a screen from going into a store set. Neither is fixed by
redrawing it, so both are written down here rather than worked around in the
panel table.

## 1. A capture that carries a claim the store-image rule forbids

The rule: no free claim, no price, no discount anywhere in the image, including
inside the app screen the panel shows.

**Fixed for home, practice, dark home and settings.** Those four screens drew the
free-plan line because the app reads Pro from prefs `pro_cached`, and the golden
test never seeded it. Seeding `'pro_cached': true` in `test/screenshot_test.dart`
and re-running the test with `--update-goldens` redraws them with
`Pro: her şey açık` and no rewarded button. See section 3.

**Still blocked: the exam gate.** `04_exam` prints a free-plan line that is not a
state at all:

| capture | the line on screen |
| --- | --- |
| `test/screenshots/tr/04_exam.png` | `Ücretsiz plan açık sorularınızı kullanır` |

That string is `examSubtitle` in `lib/l10n/app_localizations_tr.dart:132`, drawn
by `lib/features/exam/exam_page.dart:42`. It is copy, not a flag: no seed clears
it, and changing it is app copy, which is the app lane's. Until it changes, the
Turkish set has no exam panel.

The shipped English and Arabic home panels show `Pro: everything is open`
instead, so they were drawn from Pro-state captures that were never committed.
Re-shooting those four screens in the Pro state is the fix. Until then the
Turkish set has no home screen, and the panel table declares the gap.

## 2. The app rendered a mixed-direction string wrongly (fixed in the current build)

The capture below was from an older build. The regenerated
`test/screenshots/ar/09_search.png` prints the prompt correctly, colon at the end
of the second line, so the Arabic search panel is composed. The note stays
because the old capture is still in git history and someone will find it.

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

ar-SA ships ten panels, search included.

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
