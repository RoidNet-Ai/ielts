# How this app's store captures are produced

**The gate first: `STORE_SHOTS=1`.** This set was believed to need a device or a runner because the golden test is skipped unless `STORE_SHOTS=1` is set, and a skipped test reads in a CI log as "no tests" rather than "no device". It is a test gate, not a feature flag. Set it and the app's own pages render at phone size in about a minute, with no emulator and no store account.

Three things get called "a capture run", and only one of them needs a device.

1. **goldens written by a widget test** - the app's own pages rendered at phone
   size by `flutter test`, written straight into the repo with
   `matchesGoldenFile`. No emulator, no runner, no store account. Needs a Flutter
   SDK and about a minute.
2. **real captures from a running build** - an emulator or device, a capture
   define, and a CI job or a local run.
3. **no harness at all** - somebody drew the set by hand or from screenshots
   nobody kept, and it cannot be rebuilt.

The fleet spent a week treating every capture as type 2, mostly because ielts and
nclexrn gate their golden test behind `STORE_SHOTS=1` and it looks like a
feature flag rather than a test gate. It is a test gate: without it the test is
skipped, which reads in a CI log as "no tests" rather than "no device".

## This app

**Type:** goldens, written by a widget test

`test/screenshot_test.dart` renders the real pages at 1170x2532 and writes them with `matchesGoldenFile` into `test/screenshots/<lang>/`. The goldens are committed (33 of them).

**Command:**

```
STORE_SHOTS=1 flutter test test/screenshot_test.dart --update-goldens
```

The test is skipped unless `STORE_SHOTS=1` is set: `test/screenshot_test.dart:297` ends with `skip: Platform.environment['STORE_SHOTS'] != '1'`. That gate is why the whole fleet believed these captures needed a runner. They do not: they need a Flutter SDK and 41 seconds.

**State, 2026-12-26:** Seeded `pro_cached: true` on 2026-12-26 so the frames draw the Pro state; without it the home, practice, dark-home and settings frames print a free-plan line.
