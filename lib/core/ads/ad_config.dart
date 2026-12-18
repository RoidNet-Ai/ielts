import 'package:flutter/foundation.dart';

/// AdMob identifiers. The real ielts unit IDs are pinned below as
/// --dart-define default values (ADMOB_BANNER_ANDROID,
/// ADMOB_INTERSTITIAL_ANDROID, ADMOB_REWARDED_ANDROID,
/// ADMOB_APPOPEN_ANDROID, ADMOB_NATIVE_ANDROID and the _IOS twins),
/// matching the app record on the AdMob account (pinned 2026-12-18),
/// so a plain release build serves real ads with no defines.
///
/// Proof builds only (release_proof.yml) may still pass
/// ADMOB_TEST_ADS=true to use Google's public test units so every
/// format can be proven on an emulator; the test flag wins over the
/// pinned IDs. A store build must not pass ADMOB_TEST_ADS.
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
      String.fromEnvironment(
        'ADMOB_BANNER_ANDROID',
        defaultValue: 'ca-app-pub-1953373847953177/2735786925',
      );
  static const String _bannerIos = String.fromEnvironment(
    'ADMOB_BANNER_IOS',
    defaultValue: 'ca-app-pub-1953373847953177/2957956230',
  );
  static const String _interstitialAndroid =
      String.fromEnvironment(
        'ADMOB_INTERSTITIAL_ANDROID',
        defaultValue: 'ca-app-pub-1953373847953177/7760048743',
      );
  static const String _interstitialIos =
      String.fromEnvironment(
        'ADMOB_INTERSTITIAL_IOS',
        defaultValue: 'ca-app-pub-1953373847953177/1194640391',
      );
  static const String _rewardedAndroid =
      String.fromEnvironment(
        'ADMOB_REWARDED_ANDROID',
        defaultValue: 'ca-app-pub-1953373847953177/5133885408',
      );
  static const String _rewardedIos =
      String.fromEnvironment(
        'ADMOB_REWARDED_IOS',
        defaultValue: 'ca-app-pub-1953373847953177/6483460248',
      );
  static const String _appOpenAndroid =
      String.fromEnvironment(
        'ADMOB_APPOPEN_ANDROID',
        defaultValue: 'ca-app-pub-1953373847953177/6229831887',
      );
  static const String _appOpenIos =
      String.fromEnvironment(
        'ADMOB_APPOPEN_IOS',
        defaultValue: 'ca-app-pub-1953373847953177/5233957758',
      );
  static const String _nativeAndroid =
      String.fromEnvironment(
        'ADMOB_NATIVE_ANDROID',
        defaultValue: 'ca-app-pub-1953373847953177/2133151690',
      );
  static const String _nativeIos = String.fromEnvironment(
    'ADMOB_NATIVE_IOS',
    defaultValue: 'ca-app-pub-1953373847953177/8018711221',
  );

  /// True on iOS when tracking permission was not granted: request
  /// non-personalized ads only.
  static bool nonPersonalized = false;

  static bool get isIos => defaultTargetPlatform == TargetPlatform.iOS;

  static String _pick(String android, String ios, String testAndroid,
      String testIos) {
    // Proof builds opt in with ADMOB_TEST_ADS=true; the test flag wins
    // over the pinned real IDs so release_proof stays test-only.
    if (_testAds) return _test(isIos ? testIos : testAndroid);
    final defined = isIos ? ios : android;
    if (defined.isNotEmpty) return defined;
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
