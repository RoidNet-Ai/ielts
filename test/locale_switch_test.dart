import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ielts/core/state/app_state.dart';
import 'package:ielts/features/home/home_page.dart';
import 'package:ielts/l10n/app_localizations.dart';

void main() {
  test('every locale covers every English key (no silent fallback)', () {
    final en = arbTable()['en']!;
    for (final entry in arbTable().entries) {
      if (entry.key == 'en') continue;
      final missing =
          en.keys.where((k) => !entry.value.containsKey(k)).toList();
      expect(missing, isEmpty,
          reason: '${entry.key} missing: ${missing.take(5).join(', ')}');
    }
  });

  testWidgets('a retained page rebuilds after a language switch',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final locale = ValueNotifier<Locale>(const Locale('en'));
    const home = HomePage();
    await tester.pumpWidget(ProviderScope(
      overrides: [prefsProvider.overrideWithValue(prefs)],
      child: ValueListenableBuilder<Locale>(
        valueListenable: locale,
        builder: (context, loc, child) => MaterialApp(
          locale: loc,
          supportedLocales: const [Locale('en'), Locale('ar')],
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: child,
        ),
        child: home,
      ),
    ));
    await tester.pumpAndSettle();
    expect(find.text(arbTable()['en']!['homeGreeting']!), findsOneWidget);
    locale.value = const Locale('ar');
    await tester.pumpAndSettle();
    expect(find.text(arbTable()['ar']!['homeGreeting']!), findsOneWidget);
  });
}

Map<String, Map<String, String>> arbTable() {
  final out = <String, Map<String, String>>{};
  for (final loc in ['en', 'ar', 'tr']) {
    final raw = jsonDecode(File('lib/l10n/app_$loc.arb').readAsStringSync())
        as Map<String, dynamic>;
    out[loc] = {
      for (final e in raw.entries)
        if (!e.key.startsWith('@')) e.key: e.value as String,
    };
  }
  return out;
}
