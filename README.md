# ielts (com.roidnet.ielts)

IELTS Prep: Practice Test 2027 — IELTS practice for Arabic and Turkish speakers, with an Arabic and a Turkish explanation on every question.

- Engine: offline question bank; timed mock tests; missed-question queue; stats; reminders; AdMob banner + RevenueCat-ready paywall (keyless placeholders).
- Differentiator: assets/questions/i18n/ar.json and tr.json carry real Arabic and Turkish explanations for all questions, loaded by lib/core/l10n/explanation_text.dart (was a stub in earlier apps). Turkish text not native-reviewed.
- Locales: en (primary), ar, tr. Questions and choices stay in English, like the real test; explanations available in Arabic and Turkish.
- Content: tools/content_*.py → tools/build_bank.py → assets/questions/. All original: vocabulary (36, Arabic meaning in each explanation), reading (24, 3 original passages), grammar (24), listening (16, transcript-based - no audio) = 100 questions.
- Trademark: IELTS is a registered trademark of British Council / IDP / Cambridge English; disclaimer in app and listing; verify format at ielts.org.
- Store: store/fastlane/metadata/ (android en-US/ar/tr-TR + ios en-US/ar-SA/tr), goldens via `STORE_SHOTS=1 flutter test test/screenshot_test.dart --update-goldens`, IELTS-neutral blue theme.
- Gates: flutter analyze 0 issues; flutter test green. No CI until owner approves.
