// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'IELTS Band Journey';

  @override
  String get back => 'Back';

  @override
  String get bookmark => 'Bookmark';

  @override
  String get bookmarked => 'Bookmarked';

  @override
  String get cancel => 'Cancel';

  @override
  String get checkAnswer => 'Check';

  @override
  String get classA => 'Vocabulary';

  @override
  String get classADesc => 'Band-focused words with Arabic meanings';

  @override
  String get classB => 'Reading';

  @override
  String get classBDesc => 'Timed passages with questions';

  @override
  String get classC => 'Listening & Grammar';

  @override
  String get classCDesc => 'Transcript tasks and language in use';

  @override
  String get close => 'Close';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get contactWhatsapp => 'WhatsApp';

  @override
  String get continueBtn => 'Continue';

  @override
  String get correctAnswer => 'Correct';

  @override
  String get ctaContinue => 'Continue';

  @override
  String get ctaTrial => 'Start free trial';

  @override
  String get customAppPitch => 'Request a custom mobile app for your business';

  @override
  String get dateSub => 'We use this to set your study pace.';

  @override
  String get dateTitle => 'When is your test?';

  @override
  String get date_later => 'In 1 to 3 months';

  @override
  String get date_month => 'Within a month';

  @override
  String get date_none => 'No date yet';

  @override
  String get date_soon => 'Within 2 weeks';

  @override
  String get developedBy => 'Developed by RoidNet';

  @override
  String get disclaimerAccept => 'I understand';

  @override
  String get disclaimerBody => 'IELTS Band Journey contains original practice questions written by RoidNet in the style of the IELTS test. They are NOT official IELTS questions. IELTS is a registered trademark of the British Council, IDP: IELTS Australia and Cambridge English, which do not endorse and are not affiliated with this app. Test format details change; always verify the current format at ielts.org before relying on them. Listening tasks use written transcripts; there are no recorded audio files. Your device voice can read questions aloud.';

  @override
  String get disclaimerTitle => 'About & disclaimer';

  @override
  String get done => 'Done';

  @override
  String doneN(String n) {
    return '$n done';
  }

  @override
  String get emptyCategoryBody => 'Questions for this category are being written and will ship in an update.';

  @override
  String get endSession => 'End session';

  @override
  String get examAllMixed => 'All categories mixed';

  @override
  String examMinutes(String n) {
    return '~$n min';
  }

  @override
  String examQuestions(String n) {
    return '$n questions';
  }

  @override
  String get examStart => 'Start exam';

  @override
  String get examSubtitle => 'Timed, no feedback until the end. Free plan uses your open questions.';

  @override
  String get examSuffix => 'exam';

  @override
  String get examTitle => 'Mock exam gate';

  @override
  String get explanation => 'Explanation';

  @override
  String get finishQuiz => 'Finish';

  @override
  String goalPlan(String n, String total, String days) {
    return '$n questions a day covers all $total questions in about $days days.';
  }

  @override
  String get goalSub => 'A small daily habit beats a last-minute cram.';

  @override
  String get goalTitle => 'Pick a daily goal';

  @override
  String get homeCategories => 'Your skill route';

  @override
  String get homeContinue => 'Continue';

  @override
  String get homeDailyGoal => 'Daily goal';

  @override
  String homeDailyProgress(String done, String goal) {
    return '$done / $goal today';
  }

  @override
  String get homeGreeting => 'Your language journey';

  @override
  String homeOfBank(String done, String total) {
    return '$done of $total questions answered';
  }

  @override
  String get homeOfBankNone => 'No questions answered yet';

  @override
  String get homePassChance => 'Band readiness estimate';

  @override
  String get homePassChanceNeed => 'Answer 20 questions to see your band readiness';

  @override
  String get homePassChanceNote => 'Based on your accuracy and how much of the bank you covered. An estimate, not a prediction.';

  @override
  String get homeQuickBookmarks => 'Bookmarks';

  @override
  String get homeQuickDaily => 'Question of the day';

  @override
  String get homeQuickExam => 'Exam simulator';

  @override
  String get homeQuickMissed => 'Missed questions';

  @override
  String get homeQuickSearch => 'Search';

  @override
  String get homeReadiness => 'Journey progress';

  @override
  String homeStreak(String n) {
    return '$n-day streak';
  }

  @override
  String get keepGoing => 'Keep going';

  @override
  String get langSystem => 'Device language';

  @override
  String get legalOneOff => 'One-time payment charged to your store account. It does not renew.';

  @override
  String get legalSub => 'Weekly, monthly and yearly plans renew automatically at the price shown until you cancel. Payment is charged to your store account. If it includes a free trial, you are charged when the trial ends unless you cancel before. The store shows the trial length and the charge date before you confirm. Manage or cancel any time in your store account settings.';

  @override
  String get nextQuestion => 'Next';

  @override
  String get ok => 'OK';

  @override
  String get onboardingClass => 'Focus skill';

  @override
  String get onboardingDone => 'Build my plan';

  @override
  String get onboardingEndorsements => 'Endorsements';

  @override
  String get onboardingSubtitle => 'Pick the skill you care about most. We will order your study plan around it.';

  @override
  String get onboardingTitle => 'What are you preparing for?';

  @override
  String get paywallB1 => 'All questions in every section, no locks';

  @override
  String get paywallB2 => 'Unlimited mock exams and weak-area drills';

  @override
  String get paywallB3 => 'No ads at all';

  @override
  String get paywallB4 => 'Everything works offline';

  @override
  String get paywallLimitTitle => 'This part is locked in the free plan';

  @override
  String get paywallResultTitle => 'Ready for the next mock exam?';

  @override
  String get paywallSub => 'Free opens 35% of every skill. Pro opens every station and removes ads.';

  @override
  String get paywallTitle => 'Open the whole route';

  @override
  String perMonth(String price) {
    return '$price per month';
  }

  @override
  String perWeek(String price) {
    return '$price per week';
  }

  @override
  String get planLifetimeNote => 'One payment, yours for good';

  @override
  String get planRecommended => 'Recommended';

  @override
  String get planRenewsMonthly => 'Renews every month until cancelled';

  @override
  String get planRenewsWeekly => 'Renews every week until cancelled';

  @override
  String get plan_pro_lifetime => 'Lifetime';

  @override
  String get plan_pro_monthly => 'Monthly';

  @override
  String get plan_pro_weekly => 'Weekly';

  @override
  String get plan_pro_yearly => 'Yearly';

  @override
  String get plansUnavailable => 'Plans could not be loaded. Check your connection and try again.';

  @override
  String get practiceAll => 'All questions';

  @override
  String get practiceMissed => 'Previously missed';

  @override
  String get practiceStart => 'Start practice';

  @override
  String practiceTileSub(String n, String a, String m) {
    return '$n questions  ·  $a/$n done  ·  $m missed';
  }

  @override
  String get practiceTitle => 'Skill stations';

  @override
  String get practiceUnseen => 'Unseen only';

  @override
  String get pressBackAgain => 'Press back again to exit';

  @override
  String get proActive => 'Pro is active';

  @override
  String get proUpgrade => 'Upgrade to Pro';

  @override
  String get purchaseFailed => 'The purchase did not go through. You have not been charged.';

  @override
  String questionOf(String current, String total) {
    return 'Question $current of $total';
  }

  @override
  String questionsCount(String n) {
    return '$n questions';
  }

  @override
  String get questionsEnglishNote => 'Questions are in English, like the real test. Explanations are available in Arabic.';

  @override
  String get quitQuiz => 'End session?';

  @override
  String get quitQuizBody => 'Your progress in this session will be lost.';

  @override
  String get readAloud => 'Read aloud';

  @override
  String reminderAt(String t) {
    return 'Every day at $t';
  }

  @override
  String get reminderBody => 'A few IELTS questions today keep your streak going.';

  @override
  String get reminderDenied => 'Notifications are blocked. Allow them in system settings to use reminders.';

  @override
  String get reminderOff => 'Off';

  @override
  String get reminderSetting => 'Daily study reminder';

  @override
  String get reminderTitle => 'Time to study';

  @override
  String get restoreNone => 'No purchases found to restore';

  @override
  String get restoreOk => 'Purchases restored';

  @override
  String get restorePurchases => 'Restore purchases';

  @override
  String get resultsBackHome => 'Back to home';

  @override
  String get resultsFailed => 'Keep practicing';

  @override
  String get resultsNewSession => 'New session';

  @override
  String get resultsPassed => 'Good progress';

  @override
  String resultsPct(String pct) {
    return '$pct%';
  }

  @override
  String get resultsRetryMissed => 'Retry missed';

  @override
  String get resultsReview => 'Review answers';

  @override
  String resultsScore(String correct, String total) {
    return '$correct / $total correct';
  }

  @override
  String resultsTime(String time) {
    return 'Time used: $time';
  }

  @override
  String get retry => 'Try again';

  @override
  String get reviewBookmarks => 'Bookmarked';

  @override
  String get reviewCleared => 'Removed from missed after two correct answers in a row';

  @override
  String get reviewEmptyBookmarks => 'No bookmarks yet. Tap the bookmark icon on any question.';

  @override
  String get reviewEmptyMissed => 'No missed questions. Nice work.';

  @override
  String get reviewMissed => 'Missed questions';

  @override
  String get sampleTag => 'Sample';

  @override
  String get searchEmpty => 'No matches. Try another word.';

  @override
  String get searchHint => 'Search questions, topics, rules...';

  @override
  String get seeAll => 'See all';

  @override
  String get settingsAbout => 'About & disclaimer';

  @override
  String get settingsDailyGoal => 'Daily goal';

  @override
  String settingsDailyGoalSub(String n) {
    return '$n questions per day';
  }

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsPrivacy => 'Privacy';

  @override
  String get settingsPrivacyBody => 'Questions, answers and progress are stored on your phone and are not uploaded. No account is needed. The app shows ads through Google AdMob, which may use device identifiers and, where you allow it, personalized ads. In some regions you can change your ad choices when asked. Purchases are handled by the app store and RevenueCat; we do not see your payment details.';

  @override
  String get settingsRate => 'Rate the app';

  @override
  String get settingsReset => 'Reset all progress';

  @override
  String get settingsResetConfirm => 'This deletes every answer, streak and exam result. Sure?';

  @override
  String get settingsResetYes => 'Reset everything';

  @override
  String get settingsShare => 'Share this app';

  @override
  String get settingsTheme => 'Theme';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get smartChallenge => 'Challenge';

  @override
  String get smartChallengeBadge => 'Challenge badge earned: 90%+ twice';

  @override
  String get smartChallengeSub => '20 timed questions from your weak spots';

  @override
  String get smartDiagnostic => 'Diagnostic test';

  @override
  String get smartDiagnosticSub => '30 mixed questions, timed, no feedback until the end';

  @override
  String get smartEmpty => 'Nothing here yet. Answer some questions first.';

  @override
  String get smartHard => 'Hard questions';

  @override
  String get smartHardSub => 'Questions you get wrong most often';

  @override
  String get smartModes => 'Shortcuts on the route';

  @override
  String get smartRandom => 'Random 20';

  @override
  String get smartRandomSub => 'Mixed questions from every category';

  @override
  String get smartSaved => 'Saved questions';

  @override
  String get smartSavedSub => 'Your bookmarks';

  @override
  String get sourceLabel => 'Source';

  @override
  String get statsAccuracy => 'Accuracy';

  @override
  String get statsAnswered => 'Answered';

  @override
  String get statsBestCategory => 'Strongest topic';

  @override
  String get statsByCategory => 'Accuracy by category';

  @override
  String get statsExams => 'Exam history';

  @override
  String get statsFailed => 'Failed';

  @override
  String get statsNoExams => 'No exams taken yet.';

  @override
  String get statsPassed => 'Passed';

  @override
  String get statsTitle => 'Your stats';

  @override
  String get statsWorstCategory => 'Needs work';

  @override
  String get suffixMissed => 'missed';

  @override
  String get suffixNew => 'new';

  @override
  String get tabExam => 'Exam';

  @override
  String get tabHome => 'Journey';

  @override
  String get tabPractice => 'Practice';

  @override
  String get tabReview => 'Review';

  @override
  String get tabSettings => 'Settings';

  @override
  String get tabStats => 'Stats';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeLight => 'Light';

  @override
  String get themeSystem => 'System';

  @override
  String timeLeft(String time) {
    return '$time left';
  }

  @override
  String get translatedNote => 'The app and the explanations are translated into Arabic. Questions and answer choices stay in English, like the real test.';

  @override
  String version(String v) {
    return 'Version $v';
  }

  @override
  String get website => 'Website';

  @override
  String get welcomeB1 => 'Listening, Reading, Writing and Speaking stations';

  @override
  String get welcomeB2 => 'Vocabulary and grammar to build your base';

  @override
  String get welcomeB3 => 'Original practice questions, explained in Arabic too';

  @override
  String get welcomeOffer => 'One-time welcome offer';

  @override
  String get welcomeSub => 'Four skills, one route. Short steps, clear progress, Arabic help on every question.';

  @override
  String get welcomeTitle => 'Start your language journey';

  @override
  String get wrongAnswer => 'Incorrect';

  @override
  String get tagline => 'IELTS practice with Arabic explanations: vocabulary by band, reading, listening, grammar.';

  @override
  String get cat_vocabulary => 'Vocabulary';

  @override
  String get cat_reading => 'Reading';

  @override
  String get cat_grammar => 'Grammar & Use';

  @override
  String get cat_listening => 'Listening';

  @override
  String get cat_writing => 'Writing';

  @override
  String get cat_speaking => 'Speaking';

  @override
  String get bandTitle => 'Band score estimator';

  @override
  String get bandSub => 'Pick your four section bands to see the overall band the way IELTS calculates it.';

  @override
  String get bandListening => 'Listening';

  @override
  String get bandReading => 'Reading';

  @override
  String get bandWriting => 'Writing';

  @override
  String get bandSpeaking => 'Speaking';

  @override
  String get bandResult => 'Estimated overall band';

  @override
  String get bandFooter => 'Overall band = average of the four sections, rounded to the nearest half band (an average ending in .25 rounds up to .5, and .75 rounds up to the next whole band). Source: ielts.org. This is an estimate, not an official result.';

  @override
  String get bandEntryTitle => 'Band score estimator';

  @override
  String get bandEntrySub => 'Work out your overall band from four sections';

  @override
  String freeOfTotal(String free, String total) {
    return 'Free: $free of $total questions';
  }

  @override
  String lockedCount(String n) {
    return '$n locked';
  }

  @override
  String get watchAdUnlock => 'Watch a video, open +10 questions';

  @override
  String get watchAdUnlockCat => 'Watch a video, open +10 in this section';

  @override
  String get unlockAllPro => 'Open all with Pro';

  @override
  String get rewardedThanks => 'Done. +10 questions are open now.';

  @override
  String get rewardedFailed => 'The video did not finish. Nothing was opened. Try again.';

  @override
  String get adLabel => 'Ad';

  @override
  String get discountTitle => 'A special price for your journey';

  @override
  String get discountSub => 'Same Pro, lower price. You see this offer once.';

  @override
  String get plan_pro_yearly_discount => 'Yearly - special price';

  @override
  String get plan_pro_lifetime_discount => 'Lifetime - special price';

  @override
  String get targetBandTitle => 'What band do you want?';

  @override
  String get targetBandSub => 'Pick a goal. You can change it later in your plan.';

  @override
  String get freePlanNote => 'Free plan: 35% of every section is open. Watch a video to open +10 more in a section.';

  @override
  String get searchLocked => 'Locked in the free plan';

  @override
  String get allOpenPro => 'Pro: everything is open';

  @override
  String openCount(String n) {
    return '$n open';
  }

  @override
  String get settingsRateSub => 'Tell other students if the app helps you';

  @override
  String get roidnetRate => 'Rate the app';

  @override
  String get roidnetFeedback => 'Send feedback';

  @override
  String get roidnetShare => 'Share the app';

  @override
  String get roidnetShareText => 'Try this app:';

  @override
  String get roidnetApps => 'More apps from RoidNet';

  @override
  String get roidnetChannel => 'Our apps channel (WhatsApp)';

  @override
  String get roidnetPrivacy => 'Privacy Policy';

  @override
  String get roidnetTerms => 'Terms of Use';

  @override
  String get roidnetDev => 'Developed by RoidNet';

  @override
  String get roidnetContact => 'Contact us on WhatsApp';

  @override
  String get roidnetWebsite => 'Website';

  @override
  String get roidnetVersion => 'Version';

  @override
  String get journeySub => 'Follow the route: listen, read, write, speak. One small step at a time.';

  @override
  String get baseTitle => 'Build your base';

  @override
  String get dailyTicket => 'Today on your route';

  @override
  String freeOpenOf(String open, String total) {
    return 'Free open: $open of $total questions';
  }

  @override
  String get independentNote => 'Independent practice app. Not affiliated with IELTS, the British Council, IDP or Cambridge English.';

  @override
  String get readAloudFailed => 'Could not read this aloud on your device. You can still read the text.';

  @override
  String targetBandLabel(String band) {
    return 'Target Band $band';
  }

  @override
  String get catSub_listening => 'Transcript tasks + device voice reading';

  @override
  String get catSub_reading => 'Short passages, clear questions';

  @override
  String get catSub_writing => 'Task 1 and Task 2, step by step';

  @override
  String get catSub_speaking => 'Parts 1 to 3, simple answers';

  @override
  String get catSub_vocabulary => 'Words by band, Arabic meanings';

  @override
  String get catSub_grammar => 'Simple rules, clear examples';

  @override
  String get stationOpen => 'Open station';

  @override
  String journeyDoneToday(String done, String goal, String streak) {
    return '$done / $goal today · $streak-day streak';
  }

  @override
  String journeyDoneTodayNone(Object done, Object goal) {
    return '$done / $goal today';
  }
}
