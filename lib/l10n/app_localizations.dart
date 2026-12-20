import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    ...GlobalMaterialLocalizations.delegates,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('tr')
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'IELTS Band Journey'**
  String get appName;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @bookmark.
  ///
  /// In en, this message translates to:
  /// **'Bookmark'**
  String get bookmark;

  /// No description provided for @bookmarked.
  ///
  /// In en, this message translates to:
  /// **'Bookmarked'**
  String get bookmarked;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @checkAnswer.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get checkAnswer;

  /// No description provided for @classA.
  ///
  /// In en, this message translates to:
  /// **'Vocabulary'**
  String get classA;

  /// No description provided for @classADesc.
  ///
  /// In en, this message translates to:
  /// **'Band-focused words with Arabic meanings'**
  String get classADesc;

  /// No description provided for @classB.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get classB;

  /// No description provided for @classBDesc.
  ///
  /// In en, this message translates to:
  /// **'Timed passages with questions'**
  String get classBDesc;

  /// No description provided for @classC.
  ///
  /// In en, this message translates to:
  /// **'Listening & Grammar'**
  String get classC;

  /// No description provided for @classCDesc.
  ///
  /// In en, this message translates to:
  /// **'Transcript tasks and language in use'**
  String get classCDesc;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoon;

  /// No description provided for @contactWhatsapp.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp'**
  String get contactWhatsapp;

  /// No description provided for @continueBtn.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueBtn;

  /// No description provided for @correctAnswer.
  ///
  /// In en, this message translates to:
  /// **'Correct'**
  String get correctAnswer;

  /// No description provided for @ctaContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get ctaContinue;

  /// No description provided for @ctaTrial.
  ///
  /// In en, this message translates to:
  /// **'Start free trial'**
  String get ctaTrial;

  /// No description provided for @customAppPitch.
  ///
  /// In en, this message translates to:
  /// **'Request a custom mobile app for your business'**
  String get customAppPitch;

  /// No description provided for @dateSub.
  ///
  /// In en, this message translates to:
  /// **'We use this to set your study pace.'**
  String get dateSub;

  /// No description provided for @dateTitle.
  ///
  /// In en, this message translates to:
  /// **'When is your test?'**
  String get dateTitle;

  /// No description provided for @date_later.
  ///
  /// In en, this message translates to:
  /// **'In 1 to 3 months'**
  String get date_later;

  /// No description provided for @date_month.
  ///
  /// In en, this message translates to:
  /// **'Within a month'**
  String get date_month;

  /// No description provided for @date_none.
  ///
  /// In en, this message translates to:
  /// **'No date yet'**
  String get date_none;

  /// No description provided for @date_soon.
  ///
  /// In en, this message translates to:
  /// **'Within 2 weeks'**
  String get date_soon;

  /// No description provided for @developedBy.
  ///
  /// In en, this message translates to:
  /// **'Developed by RoidNet'**
  String get developedBy;

  /// No description provided for @disclaimerAccept.
  ///
  /// In en, this message translates to:
  /// **'I understand'**
  String get disclaimerAccept;

  /// No description provided for @disclaimerBody.
  ///
  /// In en, this message translates to:
  /// **'IELTS Band Journey contains original practice questions written by RoidNet in the style of the IELTS test. They are NOT official IELTS questions. IELTS is a registered trademark of the British Council, IDP: IELTS Australia and Cambridge English, which do not endorse and are not affiliated with this app. Test format details change; always verify the current format at ielts.org before relying on them. Listening tasks use written transcripts; there are no recorded audio files. Your device voice can read questions aloud.'**
  String get disclaimerBody;

  /// No description provided for @disclaimerTitle.
  ///
  /// In en, this message translates to:
  /// **'About & disclaimer'**
  String get disclaimerTitle;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @doneN.
  ///
  /// In en, this message translates to:
  /// **'{n} done'**
  String doneN(String n);

  /// No description provided for @emptyCategoryBody.
  ///
  /// In en, this message translates to:
  /// **'Questions for this category are being written and will ship in an update.'**
  String get emptyCategoryBody;

  /// No description provided for @endSession.
  ///
  /// In en, this message translates to:
  /// **'End session'**
  String get endSession;

  /// No description provided for @examAllMixed.
  ///
  /// In en, this message translates to:
  /// **'All categories mixed'**
  String get examAllMixed;

  /// No description provided for @examMinutes.
  ///
  /// In en, this message translates to:
  /// **'~{n} min'**
  String examMinutes(String n);

  /// No description provided for @examQuestions.
  ///
  /// In en, this message translates to:
  /// **'{n} questions'**
  String examQuestions(String n);

  /// No description provided for @examStart.
  ///
  /// In en, this message translates to:
  /// **'Start exam'**
  String get examStart;

  /// No description provided for @examSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Timed, no feedback until the end. Free plan uses your open questions.'**
  String get examSubtitle;

  /// No description provided for @examSuffix.
  ///
  /// In en, this message translates to:
  /// **'exam'**
  String get examSuffix;

  /// No description provided for @examTitle.
  ///
  /// In en, this message translates to:
  /// **'Mock exam gate'**
  String get examTitle;

  /// No description provided for @explanation.
  ///
  /// In en, this message translates to:
  /// **'Explanation'**
  String get explanation;

  /// No description provided for @finishQuiz.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get finishQuiz;

  /// No description provided for @goalPlan.
  ///
  /// In en, this message translates to:
  /// **'{n} questions a day covers all {total} questions in about {days} days.'**
  String goalPlan(String n, String total, String days);

  /// No description provided for @goalSub.
  ///
  /// In en, this message translates to:
  /// **'A small daily habit beats a last-minute cram.'**
  String get goalSub;

  /// No description provided for @goalTitle.
  ///
  /// In en, this message translates to:
  /// **'Pick a daily goal'**
  String get goalTitle;

  /// No description provided for @homeCategories.
  ///
  /// In en, this message translates to:
  /// **'Your skill route'**
  String get homeCategories;

  /// No description provided for @homeContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get homeContinue;

  /// No description provided for @homeDailyGoal.
  ///
  /// In en, this message translates to:
  /// **'Daily goal'**
  String get homeDailyGoal;

  /// No description provided for @homeDailyProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} / {goal} today'**
  String homeDailyProgress(String done, String goal);

  /// No description provided for @homeGreeting.
  ///
  /// In en, this message translates to:
  /// **'Your language journey'**
  String get homeGreeting;

  /// No description provided for @homeOfBank.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} questions answered'**
  String homeOfBank(String done, String total);

  /// No description provided for @homeOfBankNone.
  ///
  /// In en, this message translates to:
  /// **'No questions answered yet'**
  String get homeOfBankNone;

  /// No description provided for @homePassChance.
  ///
  /// In en, this message translates to:
  /// **'Band readiness estimate'**
  String get homePassChance;

  /// No description provided for @homePassChanceNeed.
  ///
  /// In en, this message translates to:
  /// **'Answer 20 questions to see your band readiness'**
  String get homePassChanceNeed;

  /// No description provided for @homePassChanceNote.
  ///
  /// In en, this message translates to:
  /// **'Based on your accuracy and how much of the bank you covered. An estimate, not a prediction.'**
  String get homePassChanceNote;

  /// No description provided for @homeQuickBookmarks.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks'**
  String get homeQuickBookmarks;

  /// No description provided for @homeQuickDaily.
  ///
  /// In en, this message translates to:
  /// **'Question of the day'**
  String get homeQuickDaily;

  /// No description provided for @homeQuickExam.
  ///
  /// In en, this message translates to:
  /// **'Exam simulator'**
  String get homeQuickExam;

  /// No description provided for @homeQuickMissed.
  ///
  /// In en, this message translates to:
  /// **'Missed questions'**
  String get homeQuickMissed;

  /// No description provided for @homeQuickSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get homeQuickSearch;

  /// No description provided for @homeReadiness.
  ///
  /// In en, this message translates to:
  /// **'Journey progress'**
  String get homeReadiness;

  /// No description provided for @homeStreak.
  ///
  /// In en, this message translates to:
  /// **'{n}-day streak'**
  String homeStreak(String n);

  /// No description provided for @keepGoing.
  ///
  /// In en, this message translates to:
  /// **'Keep going'**
  String get keepGoing;

  /// No description provided for @langSystem.
  ///
  /// In en, this message translates to:
  /// **'Device language'**
  String get langSystem;

  /// No description provided for @legalOneOff.
  ///
  /// In en, this message translates to:
  /// **'One-time payment charged to your store account. It does not renew.'**
  String get legalOneOff;

  /// No description provided for @legalSub.
  ///
  /// In en, this message translates to:
  /// **'Weekly, monthly and yearly plans renew automatically at the price shown until you cancel. Payment is charged to your store account. If it includes a free trial, you are charged when the trial ends unless you cancel before. The store shows the trial length and the charge date before you confirm. Manage or cancel any time in your store account settings.'**
  String get legalSub;

  /// No description provided for @nextQuestion.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get nextQuestion;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @onboardingClass.
  ///
  /// In en, this message translates to:
  /// **'Focus skill'**
  String get onboardingClass;

  /// No description provided for @onboardingDone.
  ///
  /// In en, this message translates to:
  /// **'Build my plan'**
  String get onboardingDone;

  /// No description provided for @onboardingEndorsements.
  ///
  /// In en, this message translates to:
  /// **'Endorsements'**
  String get onboardingEndorsements;

  /// No description provided for @onboardingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick the skill you care about most. We will order your study plan around it.'**
  String get onboardingSubtitle;

  /// No description provided for @onboardingTitle.
  ///
  /// In en, this message translates to:
  /// **'What are you preparing for?'**
  String get onboardingTitle;

  /// No description provided for @paywallB1.
  ///
  /// In en, this message translates to:
  /// **'All questions in every section, no locks'**
  String get paywallB1;

  /// No description provided for @paywallB2.
  ///
  /// In en, this message translates to:
  /// **'Unlimited mock exams and weak-area drills'**
  String get paywallB2;

  /// No description provided for @paywallB3.
  ///
  /// In en, this message translates to:
  /// **'No ads at all'**
  String get paywallB3;

  /// No description provided for @paywallB4.
  ///
  /// In en, this message translates to:
  /// **'Everything works offline'**
  String get paywallB4;

  /// No description provided for @paywallLimitTitle.
  ///
  /// In en, this message translates to:
  /// **'This part is locked in the free plan'**
  String get paywallLimitTitle;

  /// No description provided for @paywallResultTitle.
  ///
  /// In en, this message translates to:
  /// **'Ready for the next mock exam?'**
  String get paywallResultTitle;

  /// No description provided for @paywallSub.
  ///
  /// In en, this message translates to:
  /// **'Free opens 35% of every skill. Pro opens every station and removes ads.'**
  String get paywallSub;

  /// No description provided for @paywallTitle.
  ///
  /// In en, this message translates to:
  /// **'Open the whole route'**
  String get paywallTitle;

  /// No description provided for @perMonth.
  ///
  /// In en, this message translates to:
  /// **'{price} per month'**
  String perMonth(String price);

  /// No description provided for @perWeek.
  ///
  /// In en, this message translates to:
  /// **'{price} per week'**
  String perWeek(String price);

  /// No description provided for @planLifetimeNote.
  ///
  /// In en, this message translates to:
  /// **'One payment, yours for good'**
  String get planLifetimeNote;

  /// No description provided for @planRecommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get planRecommended;

  /// No description provided for @planRenewsMonthly.
  ///
  /// In en, this message translates to:
  /// **'Renews every month until cancelled'**
  String get planRenewsMonthly;

  /// No description provided for @planRenewsWeekly.
  ///
  /// In en, this message translates to:
  /// **'Renews every week until cancelled'**
  String get planRenewsWeekly;

  /// No description provided for @plan_pro_lifetime.
  ///
  /// In en, this message translates to:
  /// **'Lifetime'**
  String get plan_pro_lifetime;

  /// No description provided for @plan_pro_monthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get plan_pro_monthly;

  /// No description provided for @plan_pro_weekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get plan_pro_weekly;

  /// No description provided for @plan_pro_yearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get plan_pro_yearly;

  /// No description provided for @plansUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Plans could not be loaded. Check your connection and try again.'**
  String get plansUnavailable;

  /// No description provided for @practiceAll.
  ///
  /// In en, this message translates to:
  /// **'All questions'**
  String get practiceAll;

  /// No description provided for @practiceMissed.
  ///
  /// In en, this message translates to:
  /// **'Previously missed'**
  String get practiceMissed;

  /// No description provided for @practiceStart.
  ///
  /// In en, this message translates to:
  /// **'Start practice'**
  String get practiceStart;

  /// No description provided for @practiceTileSub.
  ///
  /// In en, this message translates to:
  /// **'{n} questions  ·  {a}/{n} done  ·  {m} missed'**
  String practiceTileSub(String n, String a, String m);

  /// No description provided for @practiceTitle.
  ///
  /// In en, this message translates to:
  /// **'Skill stations'**
  String get practiceTitle;

  /// No description provided for @practiceUnseen.
  ///
  /// In en, this message translates to:
  /// **'Unseen only'**
  String get practiceUnseen;

  /// No description provided for @pressBackAgain.
  ///
  /// In en, this message translates to:
  /// **'Press back again to exit'**
  String get pressBackAgain;

  /// No description provided for @proActive.
  ///
  /// In en, this message translates to:
  /// **'Pro is active'**
  String get proActive;

  /// No description provided for @proUpgrade.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Pro'**
  String get proUpgrade;

  /// No description provided for @purchaseFailed.
  ///
  /// In en, this message translates to:
  /// **'The purchase did not go through. You have not been charged.'**
  String get purchaseFailed;

  /// No description provided for @questionOf.
  ///
  /// In en, this message translates to:
  /// **'Question {current} of {total}'**
  String questionOf(String current, String total);

  /// No description provided for @questionsCount.
  ///
  /// In en, this message translates to:
  /// **'{n} questions'**
  String questionsCount(String n);

  /// No description provided for @questionsEnglishNote.
  ///
  /// In en, this message translates to:
  /// **'Questions are in English, like the real test. Explanations are available in Arabic.'**
  String get questionsEnglishNote;

  /// No description provided for @quitQuiz.
  ///
  /// In en, this message translates to:
  /// **'End session?'**
  String get quitQuiz;

  /// No description provided for @quitQuizBody.
  ///
  /// In en, this message translates to:
  /// **'Your progress in this session will be lost.'**
  String get quitQuizBody;

  /// No description provided for @readAloud.
  ///
  /// In en, this message translates to:
  /// **'Read aloud'**
  String get readAloud;

  /// No description provided for @reminderAt.
  ///
  /// In en, this message translates to:
  /// **'Every day at {t}'**
  String reminderAt(String t);

  /// No description provided for @reminderBody.
  ///
  /// In en, this message translates to:
  /// **'A few IELTS questions today keep your streak going.'**
  String get reminderBody;

  /// No description provided for @reminderDenied.
  ///
  /// In en, this message translates to:
  /// **'Notifications are blocked. Allow them in system settings to use reminders.'**
  String get reminderDenied;

  /// No description provided for @reminderOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get reminderOff;

  /// No description provided for @reminderSetting.
  ///
  /// In en, this message translates to:
  /// **'Daily study reminder'**
  String get reminderSetting;

  /// No description provided for @reminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Time to study'**
  String get reminderTitle;

  /// No description provided for @restoreNone.
  ///
  /// In en, this message translates to:
  /// **'No purchases found to restore'**
  String get restoreNone;

  /// No description provided for @restoreOk.
  ///
  /// In en, this message translates to:
  /// **'Purchases restored'**
  String get restoreOk;

  /// No description provided for @restorePurchases.
  ///
  /// In en, this message translates to:
  /// **'Restore purchases'**
  String get restorePurchases;

  /// No description provided for @resultsBackHome.
  ///
  /// In en, this message translates to:
  /// **'Back to home'**
  String get resultsBackHome;

  /// No description provided for @resultsFailed.
  ///
  /// In en, this message translates to:
  /// **'Keep practicing'**
  String get resultsFailed;

  /// No description provided for @resultsNewSession.
  ///
  /// In en, this message translates to:
  /// **'New session'**
  String get resultsNewSession;

  /// No description provided for @resultsPassed.
  ///
  /// In en, this message translates to:
  /// **'Good progress'**
  String get resultsPassed;

  /// No description provided for @resultsPct.
  ///
  /// In en, this message translates to:
  /// **'{pct}%'**
  String resultsPct(String pct);

  /// No description provided for @resultsRetryMissed.
  ///
  /// In en, this message translates to:
  /// **'Retry missed'**
  String get resultsRetryMissed;

  /// No description provided for @resultsReview.
  ///
  /// In en, this message translates to:
  /// **'Review answers'**
  String get resultsReview;

  /// No description provided for @resultsScore.
  ///
  /// In en, this message translates to:
  /// **'{correct} / {total} correct'**
  String resultsScore(String correct, String total);

  /// No description provided for @resultsTime.
  ///
  /// In en, this message translates to:
  /// **'Time used: {time}'**
  String resultsTime(String time);

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @reviewBookmarks.
  ///
  /// In en, this message translates to:
  /// **'Bookmarked'**
  String get reviewBookmarks;

  /// No description provided for @reviewCleared.
  ///
  /// In en, this message translates to:
  /// **'Removed from missed after two correct answers in a row'**
  String get reviewCleared;

  /// No description provided for @reviewEmptyBookmarks.
  ///
  /// In en, this message translates to:
  /// **'No bookmarks yet. Tap the bookmark icon on any question.'**
  String get reviewEmptyBookmarks;

  /// No description provided for @reviewEmptyMissed.
  ///
  /// In en, this message translates to:
  /// **'No missed questions. Nice work.'**
  String get reviewEmptyMissed;

  /// No description provided for @reviewMissed.
  ///
  /// In en, this message translates to:
  /// **'Missed questions'**
  String get reviewMissed;

  /// No description provided for @sampleTag.
  ///
  /// In en, this message translates to:
  /// **'Sample'**
  String get sampleTag;

  /// No description provided for @searchEmpty.
  ///
  /// In en, this message translates to:
  /// **'No matches. Try another word.'**
  String get searchEmpty;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search questions, topics, rules...'**
  String get searchHint;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @settingsAbout.
  ///
  /// In en, this message translates to:
  /// **'About & disclaimer'**
  String get settingsAbout;

  /// No description provided for @settingsDailyGoal.
  ///
  /// In en, this message translates to:
  /// **'Daily goal'**
  String get settingsDailyGoal;

  /// No description provided for @settingsDailyGoalSub.
  ///
  /// In en, this message translates to:
  /// **'{n} questions per day'**
  String settingsDailyGoalSub(String n);

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get settingsPrivacy;

  /// No description provided for @settingsPrivacyBody.
  ///
  /// In en, this message translates to:
  /// **'Questions, answers and progress are stored on your phone and are not uploaded. No account is needed. The app shows ads through Google AdMob, which may use device identifiers and, where you allow it, personalized ads. In some regions you can change your ad choices when asked. Purchases are handled by the app store and RevenueCat; we do not see your payment details.'**
  String get settingsPrivacyBody;

  /// No description provided for @settingsRate.
  ///
  /// In en, this message translates to:
  /// **'Rate the app'**
  String get settingsRate;

  /// No description provided for @settingsReset.
  ///
  /// In en, this message translates to:
  /// **'Reset all progress'**
  String get settingsReset;

  /// No description provided for @settingsResetConfirm.
  ///
  /// In en, this message translates to:
  /// **'This deletes every answer, streak and exam result. Sure?'**
  String get settingsResetConfirm;

  /// No description provided for @settingsResetYes.
  ///
  /// In en, this message translates to:
  /// **'Reset everything'**
  String get settingsResetYes;

  /// No description provided for @settingsShare.
  ///
  /// In en, this message translates to:
  /// **'Share this app'**
  String get settingsShare;

  /// No description provided for @settingsTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsTheme;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @smartChallenge.
  ///
  /// In en, this message translates to:
  /// **'Challenge'**
  String get smartChallenge;

  /// No description provided for @smartChallengeBadge.
  ///
  /// In en, this message translates to:
  /// **'Challenge badge earned: 90%+ twice'**
  String get smartChallengeBadge;

  /// No description provided for @smartChallengeSub.
  ///
  /// In en, this message translates to:
  /// **'20 timed questions from your weak spots'**
  String get smartChallengeSub;

  /// No description provided for @smartDiagnostic.
  ///
  /// In en, this message translates to:
  /// **'Diagnostic test'**
  String get smartDiagnostic;

  /// No description provided for @smartDiagnosticSub.
  ///
  /// In en, this message translates to:
  /// **'30 mixed questions, timed, no feedback until the end'**
  String get smartDiagnosticSub;

  /// No description provided for @smartEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet. Answer some questions first.'**
  String get smartEmpty;

  /// No description provided for @smartHard.
  ///
  /// In en, this message translates to:
  /// **'Hard questions'**
  String get smartHard;

  /// No description provided for @smartHardSub.
  ///
  /// In en, this message translates to:
  /// **'Questions you get wrong most often'**
  String get smartHardSub;

  /// No description provided for @smartModes.
  ///
  /// In en, this message translates to:
  /// **'Shortcuts on the route'**
  String get smartModes;

  /// No description provided for @smartRandom.
  ///
  /// In en, this message translates to:
  /// **'Random 20'**
  String get smartRandom;

  /// No description provided for @smartRandomSub.
  ///
  /// In en, this message translates to:
  /// **'Mixed questions from every category'**
  String get smartRandomSub;

  /// No description provided for @smartSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved questions'**
  String get smartSaved;

  /// No description provided for @smartSavedSub.
  ///
  /// In en, this message translates to:
  /// **'Your bookmarks'**
  String get smartSavedSub;

  /// No description provided for @sourceLabel.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get sourceLabel;

  /// No description provided for @statsAccuracy.
  ///
  /// In en, this message translates to:
  /// **'Accuracy'**
  String get statsAccuracy;

  /// No description provided for @statsAnswered.
  ///
  /// In en, this message translates to:
  /// **'Answered'**
  String get statsAnswered;

  /// No description provided for @statsBestCategory.
  ///
  /// In en, this message translates to:
  /// **'Strongest topic'**
  String get statsBestCategory;

  /// No description provided for @statsByCategory.
  ///
  /// In en, this message translates to:
  /// **'Accuracy by category'**
  String get statsByCategory;

  /// No description provided for @statsExams.
  ///
  /// In en, this message translates to:
  /// **'Exam history'**
  String get statsExams;

  /// No description provided for @statsFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get statsFailed;

  /// No description provided for @statsNoExams.
  ///
  /// In en, this message translates to:
  /// **'No exams taken yet.'**
  String get statsNoExams;

  /// No description provided for @statsPassed.
  ///
  /// In en, this message translates to:
  /// **'Passed'**
  String get statsPassed;

  /// No description provided for @statsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your stats'**
  String get statsTitle;

  /// No description provided for @statsWorstCategory.
  ///
  /// In en, this message translates to:
  /// **'Needs work'**
  String get statsWorstCategory;

  /// No description provided for @suffixMissed.
  ///
  /// In en, this message translates to:
  /// **'missed'**
  String get suffixMissed;

  /// No description provided for @suffixNew.
  ///
  /// In en, this message translates to:
  /// **'new'**
  String get suffixNew;

  /// No description provided for @tabExam.
  ///
  /// In en, this message translates to:
  /// **'Exam'**
  String get tabExam;

  /// No description provided for @tabHome.
  ///
  /// In en, this message translates to:
  /// **'Journey'**
  String get tabHome;

  /// No description provided for @tabPractice.
  ///
  /// In en, this message translates to:
  /// **'Practice'**
  String get tabPractice;

  /// No description provided for @tabReview.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get tabReview;

  /// No description provided for @tabSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get tabSettings;

  /// No description provided for @tabStats.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get tabStats;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @timeLeft.
  ///
  /// In en, this message translates to:
  /// **'{time} left'**
  String timeLeft(String time);

  /// No description provided for @translatedNote.
  ///
  /// In en, this message translates to:
  /// **'The app and the explanations are translated into Arabic. Questions and answer choices stay in English, like the real test.'**
  String get translatedNote;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version {v}'**
  String version(String v);

  /// No description provided for @website.
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get website;

  /// No description provided for @welcomeB1.
  ///
  /// In en, this message translates to:
  /// **'Listening, Reading, Writing and Speaking stations'**
  String get welcomeB1;

  /// No description provided for @welcomeB2.
  ///
  /// In en, this message translates to:
  /// **'Vocabulary and grammar to build your base'**
  String get welcomeB2;

  /// No description provided for @welcomeB3.
  ///
  /// In en, this message translates to:
  /// **'Original practice questions, explained in Arabic too'**
  String get welcomeB3;

  /// No description provided for @welcomeOffer.
  ///
  /// In en, this message translates to:
  /// **'One-time welcome offer'**
  String get welcomeOffer;

  /// No description provided for @welcomeSub.
  ///
  /// In en, this message translates to:
  /// **'Four skills, one route. Short steps, clear progress, Arabic help on every question.'**
  String get welcomeSub;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Start your language journey'**
  String get welcomeTitle;

  /// No description provided for @wrongAnswer.
  ///
  /// In en, this message translates to:
  /// **'Incorrect'**
  String get wrongAnswer;

  /// No description provided for @tagline.
  ///
  /// In en, this message translates to:
  /// **'IELTS practice with Arabic explanations: vocabulary by band, reading, listening, grammar.'**
  String get tagline;

  /// No description provided for @cat_vocabulary.
  ///
  /// In en, this message translates to:
  /// **'Vocabulary'**
  String get cat_vocabulary;

  /// No description provided for @cat_reading.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get cat_reading;

  /// No description provided for @cat_grammar.
  ///
  /// In en, this message translates to:
  /// **'Grammar & Use'**
  String get cat_grammar;

  /// No description provided for @cat_listening.
  ///
  /// In en, this message translates to:
  /// **'Listening'**
  String get cat_listening;

  /// No description provided for @cat_writing.
  ///
  /// In en, this message translates to:
  /// **'Writing'**
  String get cat_writing;

  /// No description provided for @cat_speaking.
  ///
  /// In en, this message translates to:
  /// **'Speaking'**
  String get cat_speaking;

  /// No description provided for @bandTitle.
  ///
  /// In en, this message translates to:
  /// **'Band score estimator'**
  String get bandTitle;

  /// No description provided for @bandSub.
  ///
  /// In en, this message translates to:
  /// **'Pick your four section bands to see the overall band the way IELTS calculates it.'**
  String get bandSub;

  /// No description provided for @bandListening.
  ///
  /// In en, this message translates to:
  /// **'Listening'**
  String get bandListening;

  /// No description provided for @bandReading.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get bandReading;

  /// No description provided for @bandWriting.
  ///
  /// In en, this message translates to:
  /// **'Writing'**
  String get bandWriting;

  /// No description provided for @bandSpeaking.
  ///
  /// In en, this message translates to:
  /// **'Speaking'**
  String get bandSpeaking;

  /// No description provided for @bandResult.
  ///
  /// In en, this message translates to:
  /// **'Estimated overall band'**
  String get bandResult;

  /// No description provided for @bandFooter.
  ///
  /// In en, this message translates to:
  /// **'Overall band = average of the four sections, rounded to the nearest half band (an average ending in .25 rounds up to .5, and .75 rounds up to the next whole band). Source: ielts.org. This is an estimate, not an official result.'**
  String get bandFooter;

  /// No description provided for @bandEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'Band score estimator'**
  String get bandEntryTitle;

  /// No description provided for @bandEntrySub.
  ///
  /// In en, this message translates to:
  /// **'Work out your overall band from four sections'**
  String get bandEntrySub;

  /// No description provided for @freeOfTotal.
  ///
  /// In en, this message translates to:
  /// **'Free: {free} of {total} questions'**
  String freeOfTotal(String free, String total);

  /// No description provided for @lockedCount.
  ///
  /// In en, this message translates to:
  /// **'{n} locked'**
  String lockedCount(String n);

  /// No description provided for @watchAdUnlock.
  ///
  /// In en, this message translates to:
  /// **'Watch a video, open +10 questions'**
  String get watchAdUnlock;

  /// No description provided for @watchAdUnlockCat.
  ///
  /// In en, this message translates to:
  /// **'Watch a video, open +10 in this section'**
  String get watchAdUnlockCat;

  /// No description provided for @unlockAllPro.
  ///
  /// In en, this message translates to:
  /// **'Open all with Pro'**
  String get unlockAllPro;

  /// No description provided for @rewardedThanks.
  ///
  /// In en, this message translates to:
  /// **'Done. +10 questions are open now.'**
  String get rewardedThanks;

  /// No description provided for @rewardedFailed.
  ///
  /// In en, this message translates to:
  /// **'The video did not finish. Nothing was opened. Try again.'**
  String get rewardedFailed;

  /// No description provided for @adLabel.
  ///
  /// In en, this message translates to:
  /// **'Ad'**
  String get adLabel;

  /// No description provided for @discountTitle.
  ///
  /// In en, this message translates to:
  /// **'A special price for your journey'**
  String get discountTitle;

  /// No description provided for @discountSub.
  ///
  /// In en, this message translates to:
  /// **'Same Pro, lower price. You see this offer once.'**
  String get discountSub;

  /// No description provided for @plan_pro_yearly_discount.
  ///
  /// In en, this message translates to:
  /// **'Yearly - special price'**
  String get plan_pro_yearly_discount;

  /// No description provided for @plan_pro_lifetime_discount.
  ///
  /// In en, this message translates to:
  /// **'Lifetime - special price'**
  String get plan_pro_lifetime_discount;

  /// No description provided for @targetBandTitle.
  ///
  /// In en, this message translates to:
  /// **'What band do you want?'**
  String get targetBandTitle;

  /// No description provided for @targetBandSub.
  ///
  /// In en, this message translates to:
  /// **'Pick a goal. You can change it later in your plan.'**
  String get targetBandSub;

  /// No description provided for @freePlanNote.
  ///
  /// In en, this message translates to:
  /// **'Free plan: 35% of every section is open. Watch a video to open +10 more in a section.'**
  String get freePlanNote;

  /// No description provided for @searchLocked.
  ///
  /// In en, this message translates to:
  /// **'Locked in the free plan'**
  String get searchLocked;

  /// No description provided for @allOpenPro.
  ///
  /// In en, this message translates to:
  /// **'Pro: everything is open'**
  String get allOpenPro;

  /// No description provided for @openCount.
  ///
  /// In en, this message translates to:
  /// **'{n} open'**
  String openCount(String n);

  /// No description provided for @settingsRateSub.
  ///
  /// In en, this message translates to:
  /// **'Tell other students if the app helps you'**
  String get settingsRateSub;

  /// No description provided for @roidnetRate.
  ///
  /// In en, this message translates to:
  /// **'Rate the app'**
  String get roidnetRate;

  /// No description provided for @roidnetFeedback.
  ///
  /// In en, this message translates to:
  /// **'Send feedback'**
  String get roidnetFeedback;

  /// No description provided for @roidnetShare.
  ///
  /// In en, this message translates to:
  /// **'Share the app'**
  String get roidnetShare;

  /// No description provided for @roidnetShareText.
  ///
  /// In en, this message translates to:
  /// **'Try this app:'**
  String get roidnetShareText;

  /// No description provided for @roidnetApps.
  ///
  /// In en, this message translates to:
  /// **'More apps from RoidNet'**
  String get roidnetApps;

  /// No description provided for @roidnetChannel.
  ///
  /// In en, this message translates to:
  /// **'Our apps channel (WhatsApp)'**
  String get roidnetChannel;

  /// No description provided for @roidnetPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get roidnetPrivacy;

  /// No description provided for @roidnetTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get roidnetTerms;

  /// No description provided for @roidnetDev.
  ///
  /// In en, this message translates to:
  /// **'Developed by RoidNet'**
  String get roidnetDev;

  /// No description provided for @roidnetContact.
  ///
  /// In en, this message translates to:
  /// **'Contact us on WhatsApp'**
  String get roidnetContact;

  /// No description provided for @roidnetWebsite.
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get roidnetWebsite;

  /// No description provided for @roidnetVersion.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get roidnetVersion;

  /// No description provided for @journeySub.
  ///
  /// In en, this message translates to:
  /// **'Follow the route: listen, read, write, speak. One small step at a time.'**
  String get journeySub;

  /// No description provided for @baseTitle.
  ///
  /// In en, this message translates to:
  /// **'Build your base'**
  String get baseTitle;

  /// No description provided for @dailyTicket.
  ///
  /// In en, this message translates to:
  /// **'Today on your route'**
  String get dailyTicket;

  /// No description provided for @freeOpenOf.
  ///
  /// In en, this message translates to:
  /// **'Free open: {open} of {total} questions'**
  String freeOpenOf(String open, String total);

  /// No description provided for @independentNote.
  ///
  /// In en, this message translates to:
  /// **'Independent practice app. Not affiliated with IELTS, the British Council, IDP or Cambridge English.'**
  String get independentNote;

  /// No description provided for @readAloudFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not read this aloud on your device. You can still read the text.'**
  String get readAloudFailed;

  /// No description provided for @targetBandLabel.
  ///
  /// In en, this message translates to:
  /// **'Target Band {band}'**
  String targetBandLabel(String band);

  /// No description provided for @catSub_listening.
  ///
  /// In en, this message translates to:
  /// **'Transcript tasks + device voice reading'**
  String get catSub_listening;

  /// No description provided for @catSub_reading.
  ///
  /// In en, this message translates to:
  /// **'Short passages, clear questions'**
  String get catSub_reading;

  /// No description provided for @catSub_writing.
  ///
  /// In en, this message translates to:
  /// **'Task 1 and Task 2, step by step'**
  String get catSub_writing;

  /// No description provided for @catSub_speaking.
  ///
  /// In en, this message translates to:
  /// **'Parts 1 to 3, simple answers'**
  String get catSub_speaking;

  /// No description provided for @catSub_vocabulary.
  ///
  /// In en, this message translates to:
  /// **'Words by band, Arabic meanings'**
  String get catSub_vocabulary;

  /// No description provided for @catSub_grammar.
  ///
  /// In en, this message translates to:
  /// **'Simple rules, clear examples'**
  String get catSub_grammar;

  /// No description provided for @stationOpen.
  ///
  /// In en, this message translates to:
  /// **'Open station'**
  String get stationOpen;

  /// No description provided for @journeyDoneToday.
  ///
  /// In en, this message translates to:
  /// **'{done} / {goal} today · {streak}-day streak'**
  String journeyDoneToday(String done, String goal, String streak);

  /// No description provided for @journeyDoneTodayNone.
  ///
  /// In en, this message translates to:
  /// **'{done} / {goal} today'**
  String journeyDoneTodayNone(Object done, Object goal);
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['ar', 'en', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar': return AppLocalizationsAr();
    case 'en': return AppLocalizationsEn();
    case 'tr': return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
