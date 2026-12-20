# Competitor study - ielts (2026-12-17)

Sources checked 2026-12-17 (public store/review summaries):
- IELTS Prep App (iOS): weekly $4.99-5.99, monthly $12.99-14.99,
  yearly $39.99-59.99, lifetime $79.99. Reported bugs: premium status
  lost after account disconnect, no visible cancel option in trial,
  ad close button missing after rewarded ads.
- IELTS Prep App - Practice: weekly $5.99, monthly $12.99,
  yearly $29.99-39.99. Reviews: inaccurate answers, speaking test
  technical failures, onboarding dead end with no continue button.
- GoPrep (IELTS.gg): $19.49/month, $74.99/year, price hidden behind a
  quiz on the web, strict guarantee conditions.
- English Mastery (TOEIC & IELTS): monthly $6.99, yearly $34.99.
  Complaints: excessive ads, features locked after an update, wrong
  answer marking, mixed-language translations, audio cut off, premium
  purchase disappearing after updates, ads covering questions.
- IELTS Listening (Play): complaints about nonstop ads, ads covering
  navigation buttons, instant sound ads on open, scroll freezing.
- Magoosh IELTS Prep & Practice: $109/month, $129/6 months.
  Complaints: almost everything locked, videos not working, confusing UI.
- General 1-2 star pattern across IELTS apps (Nov 2026 review scan):
  unexpected renewals, results locked behind a payment screen after
  the test, refunds refused, AI scores capped/unreliable.

## Gaps and how this app beats each one
1. Everything locked / results behind paywall -> free tier opens 35%
   of every section (21 of 120 per section, 252 questions), counts and
   locks are visible before starting, results are never locked.
2. Excessive ads covering content/navigation -> banner collapses on
   no-fill and sits above a slim bottom bar; interstitial only at a
   natural break (leaving results, capped); app-open only on resume
   after a real absence; native ads labelled "Ad"; rewarded is always
   user-chosen. Pro removes all ads.
3. Wrong answers / inaccurate marking -> every question carries an
   explanation in English and Arabic; the bank is original and
   answer keys are validated by tests (4 choices, valid index,
   balanced answer slots).
4. Premium lost after update/disconnect -> entitlement is cached
   locally and restored through RevenueCat restore; gating is
   fail-closed for paid content but cached Pro still unlocks.
5. Hidden prices / surprise renewals -> prices come from the store
   and are shown on the paywall before purchase, with renewal terms
   in plain language; the discount offer shows real discount
   products, not a fake strikethrough.
6. No Arabic help -> Arabic explanation on every one of the 720
   questions; full Arabic UI (RTL) and Turkish UI.
7. Listening with broken audio -> honest transcript-based listening
   practice, labelled as such in the app and the listing; no fake
   audio claims. Read-aloud (TTS) is available in practice.
8. Confusing UI / onboarding dead ends -> one step per page, large
   bold text, simple language, target-band step instead of template
   leftovers.

## Pricing decision (best value, not cheapest blindly)
Content today: 720 original questions (120 per section x 6), Arabic
explanations for all, offline, mock exams, band calculator. That is
smaller than the big AI platforms, so prices sit below them and
below the direct IELTS prep apps, while the free tier is larger:
- Weekly $2.99 (rivals $4.99-5.99)
- Monthly $6.99 (rivals $12.99-19.49)
- Yearly $29.99 (rivals $34.99-74.99)
- Yearly discount $19.99 (shown once when the first paywall closes)
- Lifetime $49.99 (rival $79.99)
- Lifetime discount $34.99
Product ids: pro_weekly, pro_monthly, pro_yearly, pro_lifetime; discount
pro_yearly_offer + pro_lifetime_offer on iOS (the original Apple
pro_yearly_discount / pro_lifetime_discount records are burned V1-only
CREATED records), pro_yearly_discount + pro_lifetime_discount on Play
(qualified per store convention).

## Distinct identity (2026-12-17)
Owner flagged the six new apps looking like one template. This app now
has its own language-journey identity, not a recolor: sky/ocean + light
brick + white; an original speech-bubble globe icon (no official IELTS
logo or artwork); home rebuilt as a route with four differently shaped
skill stations (Listening sound waves, Reading passage lines, Writing
ruled lines, Speaking speech bubbles), a daily boarding-pass ticket,
band-score rings, and vocabulary/grammar base cards; journey
onboarding and paywall; navigation renamed Journey/Practice/Exam/
Review/Settings with globe/route/flight icons. Non-affiliation
disclaimer is shown in onboarding flow, on Home, on the paywall, in
Settings/About and in the store listing.

## Expansion study (2026-12-17, fresh check)
Search terms learners use: IELTS listening/reading/writing/speaking
practice, IELTS Arabic explanation (شرح IELTS بالعربية), band 7 writing,
speaking cue card, true false not given, mock test offline.
Fresh competitor/review signals checked 2026-12-17:
- IELTS Test Pro (Play): complaints about unintended subscription
  charges with poor support, missing/broken answer data in reading
  tests, small hard-to-read passage text on phones.
- IELTS Prep App: premium lost after reinstall/account disconnect,
  rewarded-ad close button not working, no in-app cancel path.
- Magoosh IELTS Prep & Practice: almost everything locked, videos not
  working, confusing UI, high price ($109/month).
- AI speaking/writing apps: scores capped at the same band, criteria
  described as far from real IELTS, automatic withdrawals, listening
  promised in the name but missing in the app.
- Arabic-first rivals (web/apps): Arabic explanation of every question
  type, evidence highlighting in reading, listening moment replay,
  writing/speaking correction by the four criteria, Arabic-speaker
  error focus (articles, prepositions, word order). These set the bar
  for explanation quality, not for copied content.
Gaps this expansion closes, with evidence in the bank:
1. Thin bank (360) -> 720 original questions, 120 per section, free
   42 per section (252 total); new items interleaved so free users see
   the new practice too, not only locked rows.
2. Repeated strategy facts -> 25 near-duplicate items replaced in
   place; exact-duplicate question text is now zero (validated).
3. Writing/Speaking as trivia -> criteria-based model-answer practice:
   Writing task achievement/response, coherence and cohesion, lexical
   resource, grammatical range and accuracy; Speaking fluency and
   coherence, lexical resource, grammatical range and accuracy,
   pronunciation. Explanations name the criterion and why weaker
   options lose marks. No band score is promised.
4. Reading/Listening depth -> 15 new original passages (main idea,
   detail, True/False/Not Given, inference, vocabulary in context)
   and 15 new original transcripts with IELTS-style correction
   distractors (first detail changed). Listening stays honest:
   transcripts plus device-voice read-aloud, no recorded audio claim.
5. Arabic-speaker errors -> grammar bank targets articles,
   prepositions, uncountable nouns (information/advice/furniture),
   subject-verb traps and tense choice; vocabulary teaches
   collocations and paraphrase in context, not isolated synonyms only.
6. Explanation coverage honesty -> Arabic explanation for 720/720;
   Turkish for 536/720, stated exactly in listing/review notes
   (previously overstated). Answer slots balanced per section and
   longest-answer bias held at 45% by an automated guard.
Pricing unchanged: content doubled while prices stay below direct
rivals, improving best-value position without a price rise.
