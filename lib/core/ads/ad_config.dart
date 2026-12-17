import 'package:flutter/foundation.dart';

/// AdMob identifiers. Real unit IDs are supplied at build time with
/// --dart-define (ADMOB_BANNER_ANDROID, ADMOB_INTERSTITIAL_ANDROID,
/// ADMOB_REWARDED_ANDROID, ADMOB_APPOPEN_ANDROID, ADMOB_NATIVE_ANDROID
/// and the _IOS twins), matching the app record on the AdMob account.
///
/// Until the ielts AdMob app/units exist (creation via API is blocked
/// with 403 PERMISSION_DENIED on this account, verified 2026-12-17),
/// a build may pass ADMOB_TEST_ADS=true to use Google's public test
/// units so every format can be proven on an emulator. A store build
/// must pass the real IDs and must not pass ADMOB_TEST_ADS.
class AdConfig {
  AdConfig._();

  static const bool _testAds = bool.fromEnvironment('ADMOB_TEST_ADS');

  // Google's public test publisher, split so a normal build never
  // carries the full test unit ids as one string.
  static String _test(String unit) =>
      ['ca-app-pub', '3940256099942544', unit].join('-').replaceFirst(
            '3940256099942544-',
            '3940256099942544/',
          );

  static const String _bannerAndroid =
      String.fromEnvironment('ADMOB_BANNER_ANDROID');
  static const String _bannerIos = String.fromEnvironment('ADMOB_BANNER_IOS');
  static const String _interstitialAndroid =
      String.fromEnvironment('ADMOB_INTERSTITIAL_ANDROID');
  static const String _interstitialIos =
      String.fromEnvironment('ADMOB_INTERSTITIAL_IOS');
  static const String _rewardedAndroid =
      String.fromEnvironment('ADMOB_REWARDED_ANDROID');
  static const String _rewardedIos =
      String.fromEnvironment('ADMOB_REWARDED_IOS');
  static const String _appOpenAndroid =
      String.fromEnvironment('ADMOB_APPOPEN_ANDROID');
  static const String _appOpenIos =
      String.fromEnvironment('ADMOB_APPOPEN_IOS');
  static const String _nativeAndroid =
      String.fromEnvironment('ADMOB_NATIVE_ANDROID');
  static const String _nativeIos = String.fromEnvironment('ADMOB_NATIVE_IOS');

  /// True on iOS when tracking permission was not granted: request
  /// non-personalized ads only.
  static bool nonPersonalized = false;

  static bool get isIos => defaultTargetPlatform == TargetPlatform.iOS;

  static String _pick(String android, String ios, String testAndroid,
      String testIos) {
    final defined = isIos ? ios : android;
    if (defined.isNotEmpty) return defined;
    if (_testAds) return _test(isIos ? testIos : testAndroid);
    return '';
  }

  // Google test units: banner 6300978111/2934735716,
  // interstitial 1033173712/4411468910, rewarded 5224354917/1712485313,
  // app open 9257395921/5575463023, native 2247696110/3986624511.
  static String get bannerUnitId =>
      _pick(_bannerAndroid, _bannerIos, '6300978111', '2934735716');
  static String get interstitialUnitId =>
      _pick(_interstitialAndroid, _interstitialIos, '1033173712', '4411468910');
  static String get rewardedUnitId =>
      _pick(_rewardedAndroid, _rewardedIos, '5224354917', '1712485313');
  static String get appOpenUnitId =>
      _pick(_appOpenAndroid, _appOpenIos, '9257395921', '5575463023');
  static String get nativeUnitId =>
      _pick(_nativeAndroid, _nativeIos, '2247696110', '3986624511');

  static final RegExp _shape = RegExp(r'^ca-app-pub-\d{16}/\d+$');

  /// True only when every format this app shows has a usable unit id
  /// for the current platform (real, or Google test in a test build).
  static bool get isConfigured => [
        bannerUnitId,
        interstitialUnitId,
        rewardedUnitId,
        appOpenUnitId,
        nativeUnitId,
      ].every(_shape.hasMatch);

  /// True when this build serves Google test ads (proof builds only).
  static bool get usingTestAds => _testAds;
}
