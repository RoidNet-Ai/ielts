// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'رحلة الباند IELTS';

  @override
  String get back => 'رجوع';

  @override
  String get bookmark => 'حفظ';

  @override
  String get bookmarked => 'محفوظ';

  @override
  String get cancel => 'إلغاء';

  @override
  String get checkAnswer => 'تحقق';

  @override
  String get classA => 'المفردات';

  @override
  String get classADesc => 'كلمات حسب المستوى مع معانيها بالعربية';

  @override
  String get classB => 'القراءة';

  @override
  String get classBDesc => 'نصوص مؤقتة مع أسئلة';

  @override
  String get classC => 'الاستماع والقواعد';

  @override
  String get classCDesc => 'مهام نصية مكتوبة والاستخدام اللغوي';

  @override
  String get close => 'إغلاق';

  @override
  String get comingSoon => 'قريباً';

  @override
  String get contactWhatsapp => 'واتساب';

  @override
  String get continueBtn => 'متابعة';

  @override
  String get correctAnswer => 'صحيح';

  @override
  String get ctaContinue => 'متابعة';

  @override
  String get ctaTrial => 'ابدأ التجربة المجانية';

  @override
  String get customAppPitch => 'اطلب تطبيق جوال مخصصاً لنشاطك';

  @override
  String get dateSub => 'نستخدم ذلك لضبط وتيرة دراستك.';

  @override
  String get dateTitle => 'متى اختبارك؟';

  @override
  String get date_later => 'بعد شهر إلى 3 أشهر';

  @override
  String get date_month => 'خلال شهر';

  @override
  String get date_none => 'لا موعد بعد';

  @override
  String get date_soon => 'خلال أسبوعين';

  @override
  String get developedBy => 'تطوير RoidNet';

  @override
  String get disclaimerAccept => 'فهمت';

  @override
  String get disclaimerBody => 'يحتوي رحلة الباند IELTS على أسئلة تدريب أصلية كتبتها RoidNet بأسلوب اختبار IELTS. ليست أسئلة IELTS رسمية. IELTS علامة تجارية مسجلة للمجلس الثقافي البريطاني وIDP: IELTS Australia وCambridge English، وهي جهات لا تدعم هذا التطبيق ولا تنتسب إليه. تفاصيل صيغة الاختبار تتغير؛ تحقق دائمًا من الصيغة الحالية على ielts.org. مهام الاستماع مبنية على نص مكتوب، ولا توجد تسجيلات صوتية. يمكن لصوت جهازك قراءة الأسئلة بصوت عالٍ.';

  @override
  String get disclaimerTitle => 'حول التطبيق وإخلاء المسؤولية';

  @override
  String get done => 'تم';

  @override
  String doneN(String n) {
    return 'أُنجز $n';
  }

  @override
  String get emptyCategoryBody => 'أسئلة هذا القسم قيد الكتابة وستصدر في تحديث.';

  @override
  String get endSession => 'إنهاء الجلسة';

  @override
  String get examAllMixed => 'كل الأقسام مختلطة';

  @override
  String examMinutes(String n) {
    return '~$n دقيقة';
  }

  @override
  String examQuestions(String n) {
    return '$n سؤالاً';
  }

  @override
  String get examStart => 'ابدأ الاختبار';

  @override
  String get examSubtitle => 'مؤقّت، بلا تصحيح حتى النهاية. الخطة المجانية تستخدم أسئلتك المفتوحة.';

  @override
  String get examSuffix => 'اختبار';

  @override
  String get examTitle => 'بوابة الاختبار التجريبي';

  @override
  String get explanation => 'الشرح';

  @override
  String get finishQuiz => 'إنهاء';

  @override
  String goalPlan(String n, String total, String days) {
    return '$n سؤالاً يومياً تغطي كل الأسئلة وعددها $total في نحو $days يوماً.';
  }

  @override
  String get goalSub => 'عادة يومية صغيرة أفضل من مذاكرة اللحظة الأخيرة.';

  @override
  String get goalTitle => 'اختر هدفاً يومياً';

  @override
  String get homeCategories => 'طريق المهارات';

  @override
  String get homeContinue => 'متابعة';

  @override
  String get homeDailyGoal => 'الهدف اليومي';

  @override
  String homeDailyProgress(String done, String goal) {
    return '$done / $goal اليوم';
  }

  @override
  String get homeGreeting => 'رحلتك في اللغة';

  @override
  String homeOfBank(String done, String total) {
    return 'أجبت عن $done من $total سؤالاً';
  }

  @override
  String get homeOfBankNone => 'لم تحل أي سؤال بعد';

  @override
  String get homePassChance => 'تقدير الجاهزية للدرجة';

  @override
  String get homePassChanceNeed => 'أجب عن 20 سؤالًا لترى تقدير جاهزيتك';

  @override
  String get homePassChanceNote => 'يعتمد على دقتك ومقدار ما غطيته من بنك الأسئلة. تقدير وليس توقعاً.';

  @override
  String get homeQuickBookmarks => 'المحفوظة';

  @override
  String get homeQuickDaily => 'سؤال اليوم';

  @override
  String get homeQuickExam => 'محاكي الاختبار';

  @override
  String get homeQuickMissed => 'الأسئلة الخاطئة';

  @override
  String get homeQuickSearch => 'بحث';

  @override
  String get homeReadiness => 'تقدم الرحلة';

  @override
  String homeStreak(String n) {
    return 'سلسلة $n يوماً';
  }

  @override
  String get keepGoing => 'واصل';

  @override
  String get langSystem => 'لغة الجهاز';

  @override
  String get legalOneOff => 'دفعة واحدة تُخصم من حسابك في المتجر. لا تتجدد.';

  @override
  String get legalSub => 'تتجدد الاشتراكات الأسبوعية والشهرية والسنوية تلقائياً بالسعر المعروض حتى تلغيها، ويُخصم المبلغ من حسابك في المتجر. وإذا تضمّن تجربة مجانية فسيُخصم المبلغ عند انتهائها ما لم تلغِ قبل ذلك. يعرض المتجر مدة التجربة وتاريخ الخصم قبل أن تؤكد. يمكنك الإدارة أو الإلغاء في أي وقت من إعدادات حسابك في المتجر.';

  @override
  String get nextQuestion => 'التالي';

  @override
  String get ok => 'حسناً';

  @override
  String get onboardingClass => 'مهارة التركيز';

  @override
  String get onboardingDone => 'أنشئ خطتي';

  @override
  String get onboardingEndorsements => 'الشهادات الإضافية';

  @override
  String get onboardingSubtitle => 'اختر المهارة الأهم لك. سنرتب خطة مذاكرتك حولها.';

  @override
  String get onboardingTitle => 'لأي رخصة تستعد؟';

  @override
  String get paywallB1 => 'كل الأسئلة في كل قسم، بلا أقفال';

  @override
  String get paywallB2 => 'اختبارات تجريبية وتدريب نقاط ضعف بلا حد';

  @override
  String get paywallB3 => 'بلا إعلانات أبدًا';

  @override
  String get paywallB4 => 'كل شيء يعمل دون اتصال';

  @override
  String get paywallLimitTitle => 'هذا الجزء مقفل في الخطة المجانية';

  @override
  String get paywallResultTitle => 'هل أنت جاهز للاختبار التجريبي التالي؟';

  @override
  String get paywallSub => 'المجاني يفتح 35% من كل مهارة. وPro يفتح كل المحطات ويزيل الإعلانات.';

  @override
  String get paywallTitle => 'افتح الطريق كاملًا';

  @override
  String perMonth(String price) {
    return '$price شهرياً';
  }

  @override
  String perWeek(String price) {
    return '$price أسبوعياً';
  }

  @override
  String get planLifetimeNote => 'دفعة واحدة، وهو لك للأبد';

  @override
  String get planRecommended => 'موصى به';

  @override
  String get planRenewsMonthly => 'يتجدد كل شهر حتى تلغيه';

  @override
  String get planRenewsWeekly => 'يتجدد كل أسبوع حتى تلغيه';

  @override
  String get plan_pro_lifetime => 'مدى الحياة';

  @override
  String get plan_pro_monthly => 'شهري';

  @override
  String get plan_pro_weekly => 'أسبوعي';

  @override
  String get plan_pro_yearly => 'سنوي';

  @override
  String get plansUnavailable => 'تعذّر تحميل الخطط. تحقق من اتصالك وحاول مرة أخرى.';

  @override
  String get practiceAll => 'كل الأسئلة';

  @override
  String get practiceMissed => 'التي أخطأت فيها سابقاً';

  @override
  String get practiceStart => 'ابدأ التدريب';

  @override
  String practiceTileSub(String n, String a, String m) {
    return '$n سؤالاً  ·  أُنجز $a/$n  ·  $m خاطئة';
  }

  @override
  String get practiceTitle => 'محطات المهارات';

  @override
  String get practiceUnseen => 'غير المعروضة فقط';

  @override
  String get pressBackAgain => 'اضغط رجوع مرة أخرى للخروج';

  @override
  String get proActive => 'Pro مفعّل';

  @override
  String get proUpgrade => 'الترقية إلى Pro';

  @override
  String get purchaseFailed => 'لم تكتمل عملية الشراء. لم يُخصم منك شيء.';

  @override
  String questionOf(String current, String total) {
    return 'السؤال $current من $total';
  }

  @override
  String questionsCount(String n) {
    return '$n سؤالاً';
  }

  @override
  String get questionsEnglishNote => 'الأسئلة بالإنجليزية كما في الاختبار الحقيقي. الشروح متوفرة بالعربية.';

  @override
  String get quitQuiz => 'إنهاء الجلسة؟';

  @override
  String get quitQuizBody => 'سيضيع تقدمك في هذه الجلسة.';

  @override
  String get readAloud => 'اقرأ بصوت عالٍ';

  @override
  String reminderAt(String t) {
    return 'كل يوم الساعة $t';
  }

  @override
  String get reminderBody => 'بضعة أسئلة IELTS اليوم تحافظ على سلسلتك.';

  @override
  String get reminderDenied => 'الإشعارات محظورة. اسمح بها من إعدادات النظام لاستخدام التذكيرات.';

  @override
  String get reminderOff => 'متوقف';

  @override
  String get reminderSetting => 'تذكير الدراسة اليومي';

  @override
  String get reminderTitle => 'حان وقت الدراسة';

  @override
  String get restoreNone => 'لا توجد مشتريات لاستعادتها';

  @override
  String get restoreOk => 'تمت استعادة المشتريات';

  @override
  String get restorePurchases => 'استعادة المشتريات';

  @override
  String get resultsBackHome => 'العودة إلى الرئيسية';

  @override
  String get resultsFailed => 'واصل التدريب';

  @override
  String get resultsNewSession => 'جلسة جديدة';

  @override
  String get resultsPassed => 'تقدم جيد';

  @override
  String resultsPct(String pct) {
    return '$pct%';
  }

  @override
  String get resultsRetryMissed => 'أعد الخاطئة';

  @override
  String get resultsReview => 'مراجعة الإجابات';

  @override
  String resultsScore(String correct, String total) {
    return '$correct / $total صحيحة';
  }

  @override
  String resultsTime(String time) {
    return 'الوقت المستغرق: $time';
  }

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get reviewBookmarks => 'المحفوظة';

  @override
  String get reviewCleared => 'يُزال من الخاطئة بعد إجابتين صحيحتين متتاليتين';

  @override
  String get reviewEmptyBookmarks => 'لا توجد أسئلة محفوظة بعد. اضغط على أيقونة الحفظ في أي سؤال.';

  @override
  String get reviewEmptyMissed => 'لا توجد أسئلة خاطئة. عمل ممتاز.';

  @override
  String get reviewMissed => 'الأسئلة الخاطئة';

  @override
  String get sampleTag => 'عيّنة';

  @override
  String get searchEmpty => 'لا نتائج. جرّب كلمة أخرى.';

  @override
  String get searchHint => 'ابحث في الأسئلة والمواضيع والقواعد...';

  @override
  String get seeAll => 'عرض الكل';

  @override
  String get settingsAbout => 'حول التطبيق وإخلاء المسؤولية';

  @override
  String get settingsDailyGoal => 'الهدف اليومي';

  @override
  String settingsDailyGoalSub(String n) {
    return '$n سؤالاً يومياً';
  }

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get settingsPrivacy => 'الخصوصية';

  @override
  String get settingsPrivacyBody => 'تُحفظ الأسئلة والإجابات والتقدم على هاتفك ولا تُرفع. لا حاجة إلى حساب. يعرض التطبيق إعلانات عبر Google AdMob، وقد يستخدم معرّفات الجهاز وإعلانات مخصصة إذا سمحت بذلك. في بعض المناطق يمكنك تغيير خيارات الإعلانات عند الطلب. تتولى المشتريات متجر التطبيقات وRevenueCat، ولا نطّلع على بيانات الدفع.';

  @override
  String get settingsRate => 'قيّم التطبيق';

  @override
  String get settingsReset => 'مسح كل التقدم';

  @override
  String get settingsResetConfirm => 'سيحذف هذا كل الإجابات والسلسلة ونتائج الاختبارات. هل أنت متأكد؟';

  @override
  String get settingsResetYes => 'امسح كل شيء';

  @override
  String get settingsShare => 'شارك التطبيق';

  @override
  String get settingsTheme => 'المظهر';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get smartChallenge => 'التحدي';

  @override
  String get smartChallengeBadge => 'نلت شارة التحدي: 90% أو أكثر مرتين';

  @override
  String get smartChallengeSub => '20 سؤالاً بوقت محدد من نقاط ضعفك';

  @override
  String get smartDiagnostic => 'اختبار تشخيصي';

  @override
  String get smartDiagnosticSub => '30 سؤالاً متنوعاً بوقت محدد ودون عرض الإجابات حتى النهاية';

  @override
  String get smartEmpty => 'لا شيء هنا بعد. أجب عن بعض الأسئلة أولاً.';

  @override
  String get smartHard => 'الأسئلة الصعبة';

  @override
  String get smartHardSub => 'الأسئلة التي تخطئ فيها أكثر';

  @override
  String get smartModes => 'اختصارات على الطريق';

  @override
  String get smartRandom => 'عشوائي 20';

  @override
  String get smartRandomSub => 'أسئلة متنوعة من كل الأقسام';

  @override
  String get smartSaved => 'الأسئلة المحفوظة';

  @override
  String get smartSavedSub => 'إشاراتك المرجعية';

  @override
  String get sourceLabel => 'المصدر';

  @override
  String get statsAccuracy => 'الدقة';

  @override
  String get statsAnswered => 'المُجاب عنها';

  @override
  String get statsBestCategory => 'أقوى موضوع';

  @override
  String get statsByCategory => 'الدقة حسب القسم';

  @override
  String get statsExams => 'سجل الاختبارات';

  @override
  String get statsFailed => 'رسوب';

  @override
  String get statsNoExams => 'لم تؤدِّ أي اختبار بعد.';

  @override
  String get statsPassed => 'نجاح';

  @override
  String get statsTitle => 'إحصاءاتك';

  @override
  String get statsWorstCategory => 'يحتاج إلى جهد';

  @override
  String get suffixMissed => 'خاطئة';

  @override
  String get suffixNew => 'جديدة';

  @override
  String get tabExam => 'الاختبار';

  @override
  String get tabHome => 'رحلتي';

  @override
  String get tabPractice => 'التدريب';

  @override
  String get tabReview => 'المراجعة';

  @override
  String get tabSettings => 'الإعدادات';

  @override
  String get tabStats => 'الإحصاءات';

  @override
  String get themeDark => 'داكن';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeSystem => 'النظام';

  @override
  String timeLeft(String time) {
    return 'المتبقي $time';
  }

  @override
  String get translatedNote => 'التطبيق والشروح مترجمة إلى العربية. الأسئلة والخيارات تبقى بالإنجليزية كما في الاختبار الحقيقي.';

  @override
  String version(String v) {
    return 'الإصدار $v';
  }

  @override
  String get website => 'الموقع';

  @override
  String get welcomeB1 => 'محطات الاستماع والقراءة والكتابة والتحدث';

  @override
  String get welcomeB2 => 'مفردات وقواعد لبناء أساسك';

  @override
  String get welcomeB3 => 'أسئلة تدريب أصلية مع شرح بالعربية';

  @override
  String get welcomeOffer => 'عرض ترحيبي لمرة واحدة';

  @override
  String get welcomeSub => 'أربع مهارات في طريق واحد. خطوات قصيرة وتقدم واضح وشرح بالعربية لكل سؤال.';

  @override
  String get welcomeTitle => 'ابدأ رحلتك في اللغة';

  @override
  String get wrongAnswer => 'خطأ';

  @override
  String get tagline => 'تدريب IELTS مع شروح بالعربية: مفردات حسب المستوى وقراءة واستماع وقواعد.';

  @override
  String get cat_vocabulary => 'المفردات';

  @override
  String get cat_reading => 'القراءة';

  @override
  String get cat_grammar => 'القواعد والاستخدام';

  @override
  String get cat_listening => 'الاستماع';

  @override
  String get cat_writing => 'الكتابة';

  @override
  String get cat_speaking => 'التحدث';

  @override
  String get bandTitle => 'مقدّر درجة الباند';

  @override
  String get bandSub => 'اختر درجات الأقسام الأربعة لترى الدرجة الكلية بالطريقة التي يحسبها بها IELTS.';

  @override
  String get bandListening => 'الاستماع';

  @override
  String get bandReading => 'القراءة';

  @override
  String get bandWriting => 'الكتابة';

  @override
  String get bandSpeaking => 'التحدث';

  @override
  String get bandResult => 'الدرجة الكلية المقدّرة';

  @override
  String get bandFooter => 'الدرجة الكلية = متوسط الأقسام الأربعة مقرّبًا إلى أقرب نصف درجة (المتوسط المنتهي بـ 0.25 يُقرَّب إلى 0.5، والمنتهي بـ 0.75 يُقرَّب إلى الدرجة الصحيحة التالية). المصدر: ielts.org. هذا تقدير وليس نتيجة رسمية.';

  @override
  String get bandEntryTitle => 'مقدّر درجة الباند';

  @override
  String get bandEntrySub => 'احسب درجتك الكلية من الأقسام الأربعة';

  @override
  String freeOfTotal(String free, String total) {
    return 'المجاني: $free من $total سؤال';
  }

  @override
  String lockedCount(String n) {
    return '$n مقفل';
  }

  @override
  String get watchAdUnlock => 'شاهد فيديو وافتح +10 أسئلة';

  @override
  String get watchAdUnlockCat => 'شاهد فيديو وافتح +10 في هذا القسم';

  @override
  String get unlockAllPro => 'افتح الكل مع Pro';

  @override
  String get rewardedThanks => 'تم. فُتحت +10 أسئلة الآن.';

  @override
  String get rewardedFailed => 'لم يكتمل الفيديو. لم يُفتح شيء. حاول مرة أخرى.';

  @override
  String get adLabel => 'إعلان';

  @override
  String get discountTitle => 'سعر خاص لرحلتك';

  @override
  String get discountSub => 'نفس Pro بسعر أقل. ترى هذا العرض مرة واحدة.';

  @override
  String get plan_pro_yearly_discount => 'سنوي - سعر خاص';

  @override
  String get plan_pro_lifetime_discount => 'مدى الحياة - سعر خاص';

  @override
  String get targetBandTitle => 'ما الدرجة التي تريدها؟';

  @override
  String get targetBandSub => 'اختر هدفًا. يمكنك تغييره لاحقًا في خطتك.';

  @override
  String get freePlanNote => 'الخطة المجانية: 35% من كل قسم مفتوح. شاهد فيديو لتفتح +10 إضافية في قسم.';

  @override
  String get searchLocked => 'مقفل في الخطة المجانية';

  @override
  String get allOpenPro => 'Pro: كل شيء مفتوح';

  @override
  String openCount(String n) {
    return '$n مفتوح';
  }

  @override
  String get settingsRateSub => 'أخبر طلابًا آخرين إن ساعدك التطبيق';

  @override
  String get roidnetRate => 'قيّم التطبيق';

  @override
  String get roidnetFeedback => 'أرسل ملاحظاتك';

  @override
  String get roidnetShare => 'شارك التطبيق';

  @override
  String get roidnetShareText => 'جرّب هذا التطبيق:';

  @override
  String get roidnetApps => 'المزيد من تطبيقات رويد نت';

  @override
  String get roidnetChannel => 'قناة تطبيقاتنا (واتساب)';

  @override
  String get roidnetPrivacy => 'سياسة الخصوصية';

  @override
  String get roidnetTerms => 'شروط الاستخدام';

  @override
  String get roidnetDev => 'تطوير RoidNet';

  @override
  String get roidnetContact => 'تواصل معنا عبر واتساب';

  @override
  String get roidnetWebsite => 'الموقع الإلكتروني';

  @override
  String get roidnetVersion => 'الإصدار';

  @override
  String get journeySub => 'اتبع الطريق: استمع، اقرأ، اكتب، تحدث. خطوة صغيرة في كل مرة.';

  @override
  String get baseTitle => 'ابنِ أساسك';

  @override
  String get dailyTicket => 'اليوم على طريقك';

  @override
  String freeOpenOf(String open, String total) {
    return 'المفتوح مجانًا: $open من $total سؤال';
  }

  @override
  String get independentNote => 'تطبيق تدريب مستقل. لا ينتمي إلى IELTS أو المجلس الثقافي البريطاني أو IDP أو Cambridge English.';

  @override
  String get readAloudFailed => 'لم يستطع جهازك قراءة هذا بصوت عالٍ. يمكنك قراءة النص بنفسك.';

  @override
  String targetBandLabel(String band) {
    return 'الهدف Band $band';
  }

  @override
  String get catSub_listening => 'مهام نص مكتوب + قراءة بصوت الجهاز';

  @override
  String get catSub_reading => 'نصوص قصيرة وأسئلة واضحة';

  @override
  String get catSub_writing => 'المهمة 1 والمهمة 2 خطوة بخطوة';

  @override
  String get catSub_speaking => 'الأجزاء 1 إلى 3 وإجابات بسيطة';

  @override
  String get catSub_vocabulary => 'كلمات حسب المستوى ومعانيها بالعربية';

  @override
  String get catSub_grammar => 'قواعد بسيطة وأمثلة واضحة';

  @override
  String get stationOpen => 'افتح المحطة';

  @override
  String journeyDoneToday(String done, String goal, String streak) {
    return 'اليوم: $done من $goal · سلسلة $streak يوم';
  }

  @override
  String journeyDoneTodayNone(Object done, Object goal) {
    return 'اليوم: $done من $goal';
  }
}
