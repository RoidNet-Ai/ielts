import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:ielts/core/ads/ad_config.dart';
import 'package:ielts/core/ads/ads_init.dart';

/// All five ad formats must be wired with a real platform factory for
/// native (MediaView), and the bootstrap must end in a named state.
void main() {
  test('native factory uses a real MediaView on both platforms', () {
    final kt = File(
            'android/app/src/main/kotlin/com/roidnet/ielts/ListTileNativeAdFactory.kt')
        .readAsStringSync();
    expect(kt, contains('MediaView'));
    expect(kt, contains('mediaContent'));
    final layout =
        File('android/app/src/main/res/layout/native_ad_list_tile.xml')
            .readAsStringSync();
    expect(layout, contains('com.google.android.gms.ads.nativead.MediaView'));
    expect(layout, contains('android:text="Ad"'));
    final swift = File('ios/Runner/AppDelegate.swift').readAsStringSync();
    expect(swift, contains('MediaView()'));
    expect(swift, contains('mediaContent'));
  });

  test('every format has a unit id slot and a show path', () {
    final config = File('lib/core/ads/ad_config.dart').readAsStringSync();
    for (final name in [
      'bannerUnitId',
      'interstitialUnitId',
      'rewardedUnitId',
      'appOpenUnitId',
      'nativeUnitId',
    ]) {
      expect(config, contains(name), reason: name);
    }
    final fullscreen =
        File('lib/core/ads/fullscreen_ads.dart').readAsStringSync();
    expect(fullscreen, contains('InterstitialAd.load'));
    expect(fullscreen, contains('AppOpenAd.load'));
    final rewarded = File('lib/core/ads/rewarded_ad.dart').readAsStringSync();
    expect(rewarded, contains('RewardedAd.load'));
    final banner = File('lib/core/ads/banner_ad_bar.dart').readAsStringSync();
    expect(banner, contains('BannerAd('));
    expect(banner, contains('SizedBox.shrink'));
    final native = File('lib/core/ads/native_ad_tile.dart').readAsStringSync();
    expect(native, contains('NativeAd('));
    expect(native, contains("factoryId: 'listTile'"));
  });

  test('ads bootstrap refuses an unconfigured build', () async {
    final state = await AdsInit.start(configured: false);
    expect(state, AdsState.unconfigured);
    expect(AdsInit.adsReady.value, isFalse);
  });

  test('proguard keeps WorkManager and Room', () {
    final rules = File('android/app/proguard-rules.pro').readAsStringSync();
    expect(rules, contains('androidx.work'));
    expect(rules, contains('androidx.room'));
  });

  test('test ads are opt-in only', () {
    // Without ADMOB_TEST_ADS and without real unit defines, the build
    // is unconfigured rather than silently serving test ads.
    expect(AdConfig.usingTestAds, isFalse);
  });
}
