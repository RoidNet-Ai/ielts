# ielts (com.roidnet.ielts)

IELTS Band Journey: Arabic — offline IELTS-style practice for Arabic
and Turkish speakers, with an Arabic explanation on every question.
Identity: رحلة الباند بالعربي (band journey in Arabic).

- Content: 720 original questions, 120 per section (Vocabulary, Reading,
  Grammar, Listening transcript, Writing, Speaking). Not official IELTS
  questions; disclaimer in app and listing (IELTS is a trademark of the
  British Council / IDP / Cambridge English, not affiliated).
- Free tier: 35% of every section open (42 of 120), capped at 100 per
  section; rewarded ad opens +10 in a section; Pro opens all and turns ads off.
  Fail-closed gating; paywall once after onboarding, closing it shows
  the discount offer, closing that goes home.
- Products: pro_weekly $2.99, pro_monthly $6.99, pro_yearly $29.99,
  pro_yearly_discount $19.99, pro_lifetime $49.99,
  pro_lifetime_discount $34.99 (see docs/competitor-study.md).
- Ads: banner above slim bottom bar (collapses on no-fill),
  interstitial at natural breaks, app-open on resume, native in lists
  labelled "Ad" with a real MediaView factory, rewarded. Real AdMob
  app/units do not exist yet: creation via API returns 403
  PERMISSION_DENIED on this account (verified 2026-12-17), so proof
  builds use Google test units via ADMOB_TEST_ADS=true and must be
  rebuilt with real IDs before store submission.
- Locales: en, ar, tr via ARB (lib/l10n/app_*.arb). Questions stay in
  English; Arabic explanations cover all 720; Turkish explanations cover 536
  of 720 (all new items plus part of the original bank). Writing and
  Speaking items teach the four assessment criteria with model-answer
  choices; Reading uses 15 original passages and Listening 15 original
  transcripts in the expansion bank (tools/content_expand4.py).
- CI: ci.yml (analyze/test/build), release_proof.yml (release APK on
  emulator + optional Telegram send with old-APK cleanup),
  store_state.yml (RevenueCat/Play/ASC inspect or apply products),
  probe.yml (secret presence + AdMob state).
- Store readiness in repo only (no submission before owner APK test):
  store/fastlane/metadata, docs/store/app-review-notes.txt,
  docs/competitor-study.md.
