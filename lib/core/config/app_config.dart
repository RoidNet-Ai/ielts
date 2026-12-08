/// Central app configuration. All app-wide values flow through here;
/// nothing is hardcoded in widgets.
class AppConfig {
  AppConfig._();

  // Identity
  static const String packageName = 'com.roidnet.ielts';
  static const String packageSuffix = 'ielts';
  static const String appName = 'IELTS Prep';
  static const String storeTitle = 'IELTS Prep: Practice Test 2027';
  static const String developerName = 'RoidNet';

  // Monetization: AdMob banner on Home and Practice. IAP stays off until
  // the owner's RevenueCat keys are passed at build time.
  /// Free tier: full mock exams per day. Applies only when billing is
  /// configured (RevenueCat keys passed at build time).
  static const int freeMocksPerDay = 1;
  static const bool adsEnabled = true; // banner only; IDs in core/ads/ad_config.dart
  static const bool iapEnabled = false;

  // Links (all external links carry UTM tracking).
  static const String website =
      'https://roidnet.com/?utm_source=$packageSuffix';
  static const String whatsapp =
      'https://wa.me/963933025098?utm_source=$packageSuffix';
  static const String playStoreUrl =
      'https://play.google.com/store/apps/details?id=$packageName&utm_source=$packageSuffix';
  static const String ieltsUrl = 'https://ielts.org';

  // IELTS has no pass mark; scores are bands 0-9. 60% is a band-6-style
  // study target, shown as such in the app.
  static const double passScore = 0.60;
  static const int examTimePerQuestionSec = 60; // practice pacing

  // Daily goal options (questions/day)
  static const List<int> dailyGoalOptions = [10, 20, 30];
  static const int defaultDailyGoal = 20;
}
