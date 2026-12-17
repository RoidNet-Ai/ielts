import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:material_ui/material_ui.dart';

import '../billing/billing.dart';
import '../config/app_config.dart';
import 'ad_config.dart';
import 'ads_init.dart';

/// Adaptive banner for the bottom of a screen. Collapses to nothing when ads
/// are disabled, unsupported (web) or while no ad has loaded, so the layout
/// never shows an empty box.
class BannerAdBar extends ConsumerStatefulWidget {
  const BannerAdBar({super.key});

  @override
  ConsumerState<BannerAdBar> createState() => _BannerAdBarState();
}

class _BannerAdBarState extends ConsumerState<BannerAdBar> {
  BannerAd? _ad;
  bool _loaded = false;
  bool _requested = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_requested || !AppConfig.adsEnabled || kIsWeb || !AdConfig.isConfigured) return;
    _requested = true;
    // Consent first: wait until the consent flow lets ads start.
    AdsInit.whenReady().then((_) {
      if (mounted && !_loaded) _load();
    });
  }

  Future<void> _load() async {
    // Fixed banner size: large adaptive returned a tall box with black
    // bars around a 320x50 creative on the emulator proof.
    const size = AdSize.banner;
    final ad = BannerAd(
      adUnitId: AdConfig.bannerUnitId,
      size: size,
      request: AdRequest(nonPersonalizedAds: AdConfig.nonPersonalized ? true : null),
      listener: BannerAdListener(
        onAdLoaded: (_) {
          debugPrint('${AdsInit.logTag}: banner loaded');
          if (mounted) setState(() => _loaded = true);
        },
        onAdFailedToLoad: (ad, error) {
          debugPrint(
              '${AdsInit.logTag}: banner failed ${error.code} ${error.message}');
          ad.dispose();
        },
      ),
    );
    _ad = ad;
    await ad.load();
  }

  @override
  void dispose() {
    _ad?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (ref.watch(billingProvider).pro) return const SizedBox.shrink();
    final ad = _ad;
    if (!_loaded || ad == null) return const SizedBox.shrink();
    return SafeArea(
      top: false,
      child: Center(
        child: SizedBox(
          width: ad.size.width.toDouble(),
          height: ad.size.height.toDouble(),
          child: AdWidget(ad: ad),
        ),
      ),
    );
  }
}
