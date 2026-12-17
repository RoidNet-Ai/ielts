import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/foundation.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'core/ads/ads_init.dart';
import 'core/ads/fullscreen_ads.dart';
import 'core/config/app_config.dart';
import 'core/reminders/reminders.dart';
import 'core/state/app_state.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();

  // Smart review prompt: on the 2nd open, 3 seconds after launch.
  final opens = (prefs.getInt('open_count') ?? 0) + 1;
  await prefs.setInt('open_count', opens);
  if (opens == 2) {
    Future.delayed(const Duration(seconds: 3), () async {
      try {
        final r = InAppReview.instance;
        if (await r.isAvailable()) await r.requestReview();
      } catch (_) {
        // Review prompt is best-effort only.
      }
    });
  }

  // Re-apply the opt-in study reminder (follows time-zone changes). Best effort.
  try {
    await Reminders.refresh(prefs);
  } catch (_) {}

  if (AppConfig.adsEnabled && !kIsWeb) {
    // Consent (UMP) + iOS ATT first, then the ads SDK. Never blocks
    // app start; every failure is a logged AdsState, not a silent no-op.
    AdsInit.start().then((_) => FullScreenAds.start());
  }

  runApp(ProviderScope(
    overrides: [prefsProvider.overrideWithValue(prefs)],
    child: const IeltsPrepApp(),
  ));
}
