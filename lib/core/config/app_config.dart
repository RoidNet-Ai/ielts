import '../ads/ad_config.dart';

/// Central app configuration. All app-wide values flow through here;
/// nothing is hardcoded in widgets.
class AppConfig {
  AppConfig._();

  // Identity
  static const String packageName = 'com.roidnet.ielts';
  static const String packageSuffix = 'ielts';
  static const String appName = 'IELTS Band Journey';
  static const String appNameAr = 'رحلة الباند IELTS';
  static const String storeTitle = 'IELTS Band Journey: Arabic';
  static const String developerName = 'RoidNet';

  // Monetization (owner rules): free tier opens 35% of every section,
  // capped at 100 open questions per section. A rewarded ad opens 10
  // more questions in one section. Pro opens everything, no ads.
  static const double freeFraction = 0.35;
  static const int freeCapPerSection = 100;
  static const int rewardedUnlockCount = 10;
  static bool get adsEnabled => AdConfig.isConfigured;
  static const bool iapEnabled = true;

  // Target US prices from the competitor study in docs/competitor-study.md.
  // The stores are the source of truth; these are the prices to create.
  static const String priceWeekly = '2.99';
  static const String priceMonthly = '6.99';
  static const String priceYearly = '29.99';
  static const String priceYearlyDiscount = '19.99';
  static const String priceLifetime = '49.99';
  static const String priceLifetimeDiscount = '34.99';

  // IELTS has no pass mark; scores are bands 0-9. 60% is a band-6-style
  // study target, shown as such in the app.
  static const double passScore = 0.60;
  static const int examTimePerQuestionSec = 60; // practice pacing

  // Daily goal options (questions/day)
  static const List<int> dailyGoalOptions = [10, 20, 30];
  static const int defaultDailyGoal = 20;

  // Standard RoidNet settings/contact config (skills: roidnet-standards).
  // One Syrian WhatsApp number, kept here only and never shown as text.
  static const bool isReligiousApp = false;
  static const String feedbackCollection = 'feedback';
  static String get privacyPolicyUrl =>
      'https://roidnet.com/links/app-privacy.html?utm_source=$packageSuffix';
  static String get termsOfUseUrl =>
      'https://roidnet.com/links/app-terms.html?utm_source=$packageSuffix';
  static String get iqraUrl =>
      'https://roidnet.com/links/iqra.html?utm_source=$packageSuffix';
  static String get ourAppsUrl =>
      'https://roidnet.com/links/apps.html?utm_source=$packageSuffix';
  static String get whatsappChannelUrl =>
      'https://roidnet.com/l/wa-channel/?utm_source=$packageSuffix';
  static const String roidnetUrl = 'https://roidnet.com/';
  static const String supportEmail = 'info@roidnet.com';
  static const String whatsappNumber = '+963933025098';
  static String getWhatsappUrl(String languageCode) {
    final isArabic = languageCode == 'ar';
    final name = isArabic ? appNameAr : appName;
    // A branch per language the app declares. This had two, for three.
    final message = switch (languageCode) {
      'ar' => 'السلام عليكم، أنا قادم من تطبيق ($name) وأرغب في الاستفسار عن خدمات تطوير التطبيقات مخصصة.',
      'tr' => 'Merhaba, ($name) uygulamasından yazıyorum ve özel uygulama geliştirme hizmetleriniz hakkında bilgi almak istiyorum.',
      _ => 'Hello, I am coming from ($name) app and I want to inquire about custom app development services.',
    };
    return 'https://wa.me/${whatsappNumber.replaceAll('+', '').replaceAll(' ', '')}?text=${Uri.encodeComponent(message)}';
  }

  static const String playStoreUrl =
      'https://play.google.com/store/apps/details?id=$packageName&utm_source=$packageSuffix';
  static const String ieltsUrl = 'https://ielts.org';
}
