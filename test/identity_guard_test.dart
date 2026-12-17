import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Distinct-identity guard: this app must not drift back to the generic
/// sibling template, and the non-affiliation disclaimer must stay.
void main() {
  test('language-journey identity is present', () {
    final home = File('lib/features/home/home_page.dart').readAsStringSync();
    expect(home, contains('SpeechGlobe'));
    expect(home, contains('BandRings'));
    expect(home, contains("'listening', 'reading', 'writing', 'speaking'"));
    final art =
        File('lib/core/widgets/language_journey_art.dart').readAsStringSync();
    for (final name in ['SkillMotif.waves', 'SkillMotif.writing', 'RouteLine']) {
      expect(art, contains(name), reason: name);
    }
    final theme = File('lib/core/theme/app_theme.dart').readAsStringSync();
    expect(theme, contains('0xFF0284C7')); // sky
    expect(theme, contains('0xFFC2410C')); // light brick
  });

  test('non-affiliation disclaimer stays in app and listing', () {
    final en = File('lib/l10n/app_en.arb').readAsStringSync();
    expect(en, contains('not affiliated'));
    expect(en, contains('NOT official IELTS questions'));
    final listing =
        File('store/fastlane/metadata/android/en-US/full_description.txt')
            .readAsStringSync();
    expect(listing, contains('do not endorse and are not affiliated'));
  });

  test('read-aloud outcomes are separated', () {
    final tts = File('lib/core/tts/read_aloud.dart').readAsStringSync();
    for (final outcome in ['played', 'interrupted', 'failed']) {
      expect(tts, contains(outcome), reason: outcome);
    }
    expect(tts, isNot(contains('/paywall')));
  });
}
