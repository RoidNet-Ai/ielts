// Store capture on a real emulator: full app, Pro seed, 10 distinct screens.
// Locale via --dart-define=CAPTURE_LOCALE=en|ar|tr ; size label via CAPTURE_SIZE.
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ielts/app.dart';
import 'package:ielts/core/data/question_repository.dart';
import 'package:ielts/core/state/app_state.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _locale = String.fromEnvironment('CAPTURE_LOCALE', defaultValue: 'en');
const _size = String.fromEnvironment('CAPTURE_SIZE', defaultValue: 'phone');

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('capture store screens', (tester) async {
    final prefs = await SharedPreferences.getInstance();
    final repo = QuestionRepository(debugShuffleSeed: 42);
    final bank = await repo.allQuestions();
    final attempts = <String, int>{};
    final correct = <String, int>{};
    final missed = <String, int>{};
    for (var i = 0; i < 50; i++) {
      final q = bank[(i * bank.length) ~/ 50];
      if (attempts.containsKey(q.id)) continue;
      attempts[q.id] = 1;
      if (attempts.length % 6 == 0) {
        missed[q.id] = 0;
      } else {
        correct[q.id] = 1;
      }
    }
    final today = DateTime.now().toIso8601String().substring(0, 10);
    Map<String, dynamic> progress(String theme) => {
          'attempts': attempts,
          'correct': correct,
          'missedStreak': missed,
          'bookmarks': <String>[],
          'exams': [
            {
              'categoryId': 'mixed',
              'correct': 42,
              'total': 50,
              'passed': true,
              'secondsUsed': 1500,
              'dateIso': '2026-12-18',
            }
          ],
          'daily': {today: 14},
          'themeCode': theme,
          'dailyGoal': 20,
          'onboarded': true,
          'targetClass': '7.0',
          'endorsements': <String>[],
          'disclaimerAccepted': true,
          'lastCategory': 'vocabulary',
          'localeCode': _locale,
          'firstPaywallShown': true,
          'resultPaywallShown': true,
          'welcomeShown': true,
        };
    await prefs.setBool('pro_cached', true);
    await prefs.setInt('open_count', 9);
    await prefs.setString('progress_v1', jsonEncode(progress('light')));

    final container = ProviderContainer(
        overrides: [prefsProvider.overrideWithValue(prefs)]);
    await tester.pumpWidget(UncontrolledProviderScope(
        container: container, child: const IeltsPrepApp()));
    await tester.pumpAndSettle(const Duration(milliseconds: 100), EnginePhase.sendSemanticsUpdate, const Duration(seconds: 20));

    final shots = <String, String>{};
    var surfaceConverted = false;
    Future<void> shot(String name) async {
      await tester.pumpAndSettle(const Duration(milliseconds: 100), EnginePhase.sendSemanticsUpdate, const Duration(seconds: 20));
      await Future<void>.delayed(const Duration(milliseconds: 700));
      await tester.pump();
      if (!surfaceConverted) {
        await binding.convertFlutterSurfaceToImage();
        surfaceConverted = true;
        await tester.pump();
      }
      final bytes = await binding.takeScreenshot(name);
      shots['$_locale-$_size-$name'] = base64Encode(bytes);
      final ob = progress('light');
    ob['onboarded'] = false;
    ob['disclaimerAccepted'] = false;
    await prefs.setString('progress_v1', jsonEncode(ob));
    container.invalidate(progressProvider);
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 400));
    }
    // Onboarding animates forever; shot() pumpAndSettle would hang.
    final obBytes = await binding.takeScreenshot('06_onboarding');
    shots['$_locale-$_size-06_onboarding'] = base64Encode(obBytes);
    binding.reportData = {'shots': shots};
    print('CAPTURED 06_onboarding ${obBytes.length}');
    binding.reportData = {'shots': shots};
      // ignore: avoid_print
      print('CAPTURED $name ${bytes.length}');
    }

    IconData variantOf(IconData icon) {
      if (icon == Icons.public_outlined) return Icons.public;
      if (icon == Icons.alt_route_outlined) return Icons.alt_route;
      if (icon == Icons.flight_takeoff_outlined) return Icons.flight_takeoff;
      if (icon == Icons.bookmark_outline) return Icons.bookmark;
      return icon;
    }

    Future<void> tapIcon(IconData icon) async {
      bool present() =>
          find.byIcon(icon).evaluate().isNotEmpty ||
          find.byIcon(variantOf(icon)).evaluate().isNotEmpty;
      for (var i = 0; i < 4 && !present(); i++) {
        final b = find.byIcon(Icons.arrow_back);
        if (b.evaluate().isNotEmpty) {
          await tester.tap(b.first);
        } else {
          await binding.handlePopRoute();
        }
        await tester.pumpAndSettle(const Duration(milliseconds: 100), EnginePhase.sendSemanticsUpdate, const Duration(seconds: 20));
        if (find.byType(AlertDialog).evaluate().isNotEmpty) {
          await tester.tap(find.byType(FilledButton).last);
          await tester.pumpAndSettle(const Duration(milliseconds: 100), EnginePhase.sendSemanticsUpdate, const Duration(seconds: 20));
        }
      }
      final target = find.byIcon(icon).evaluate().isNotEmpty
          ? find.byIcon(icon).first
          : find.byIcon(variantOf(icon)).first;
      await tester.tap(target);
      await tester.pumpAndSettle(const Duration(milliseconds: 100), EnginePhase.sendSemanticsUpdate, const Duration(seconds: 20));
    }

    Future<void> back() async {
      final backBtn = find.byIcon(Icons.arrow_back);
      if (backBtn.evaluate().isNotEmpty) {
        await tester.tap(backBtn.first);
      } else {
        await binding.handlePopRoute();
      }
      await tester.pumpAndSettle(const Duration(milliseconds: 100), EnginePhase.sendSemanticsUpdate, const Duration(seconds: 20));
      if (find.byType(AlertDialog).evaluate().isNotEmpty) {
        await tester.tap(find.byType(FilledButton).last);
        await tester.pumpAndSettle(const Duration(milliseconds: 100), EnginePhase.sendSemanticsUpdate, const Duration(seconds: 20));
      }
    }

    // 01 home
    await shot('01_home');
    // 05 practice, 06 exam, 10 review via bottom nav (icons, locale-free)
    await tapIcon(Icons.alt_route_outlined);
    await tester.drag(find.byType(ListView).first, const Offset(0, -90));
    await tester.pumpAndSettle(const Duration(milliseconds: 100), EnginePhase.sendSemanticsUpdate, const Duration(seconds: 20));
    await shot('05_practice');
    await tapIcon(Icons.flight_takeoff_outlined);
    await shot('06_exam');
    await tapIcon(Icons.bookmark_outline);
    await tester.drag(find.byType(ListView).first, const Offset(0, -140));
    await tester.pumpAndSettle(const Duration(milliseconds: 100), EnginePhase.sendSemanticsUpdate, const Duration(seconds: 20));
    await shot('10_review');
    await tapIcon(Icons.public_outlined);
    // 04 stats via home app-bar icon
    final statsIcon = find.byIcon(Icons.bar_chart);
    if (statsIcon.evaluate().isNotEmpty) {
      await tester.tap(statsIcon.first);
      await tester.pumpAndSettle(const Duration(milliseconds: 100), EnginePhase.sendSemanticsUpdate, const Duration(seconds: 20));
      await shot('04_stats');
      await back();
    }
    // 07 search
    await tapIcon(Icons.search);
    await tester.enterText(find.byType(TextField).first, 'ubiquitous');
    await tester.pumpAndSettle(const Duration(milliseconds: 100), EnginePhase.sendSemanticsUpdate, const Duration(seconds: 20));
    await Future<void>.delayed(const Duration(milliseconds: 800));
    await tester.pump();
    await shot('07_search');
    await back();
    // 03 band: scroll home until band card visible, tap it
    final bandTitles = {
      'en': 'Band score estimator',
      'ar': 'مقدّر درجة الباند',
      'tr': 'Band puanı hesaplayıcı',
    };
    // Band entry title may differ; scroll to bottom area then tap chevron card
    // containing 'Band' text.
    for (var i = 0; i < 10; i++) {
      if (find.text(bandTitles[_locale]!).evaluate().isNotEmpty) break;
      await tester.drag(find.byType(ListView).first, const Offset(0, -500));
      await tester.pumpAndSettle(const Duration(milliseconds: 100), EnginePhase.sendSemanticsUpdate, const Duration(seconds: 20));
    }
    final bandText = find.text(bandTitles[_locale]!);
    if (bandText.evaluate().isNotEmpty) {
      await tester.ensureVisible(bandText.last);
      await tester.pumpAndSettle(const Duration(milliseconds: 100), EnginePhase.sendSemanticsUpdate, const Duration(seconds: 20));
      await tester.tap(bandText.last);
      await tester.pumpAndSettle(const Duration(milliseconds: 100), EnginePhase.sendSemanticsUpdate, const Duration(seconds: 20));
      await shot('03_band');
      await back();
    }
    // 02 quiz: practice -> Random shortcut is first tonal/filled; use home
    // station instead: go practice, expand first category, tap first button.
    await tapIcon(Icons.alt_route_outlined);
    final expansions = find.byType(ExpansionTile);
    if (expansions.evaluate().isNotEmpty) {
      await tester.tap(expansions.first);
      await tester.pumpAndSettle(const Duration(milliseconds: 100), EnginePhase.sendSemanticsUpdate, const Duration(seconds: 20));
    }
    final startBtns = find.byType(FilledButton);
    if (startBtns.evaluate().isNotEmpty) {
      await tester.ensureVisible(startBtns.first);
      await tester.tap(startBtns.first);
      await tester.pumpAndSettle(const Duration(milliseconds: 100), EnginePhase.sendSemanticsUpdate, const Duration(seconds: 20));
      // Answer first choice, then check.
      final choiceB = find.text('B');
      if (choiceB.evaluate().isNotEmpty) {
        await tester.tap(choiceB.first);
        await tester.pumpAndSettle(const Duration(milliseconds: 100), EnginePhase.sendSemanticsUpdate, const Duration(seconds: 20));
      }
      final check = find.byType(FilledButton);
      if (check.evaluate().isNotEmpty) {
        await tester.tap(check.last);
        await tester.pumpAndSettle(const Duration(milliseconds: 100), EnginePhase.sendSemanticsUpdate, const Duration(seconds: 20));
      }
      await shot('02_quiz');
      await back();
    }
    // Dark: 09 dark home, 08 dark quiz (same entry)
    await prefs.setString('progress_v1', jsonEncode(progress('dark')));
    container.invalidate(progressProvider);
    await tester.pumpAndSettle(const Duration(milliseconds: 100), EnginePhase.sendSemanticsUpdate, const Duration(seconds: 20));
    await tapIcon(Icons.public_outlined);
    await shot('09_dark_home');
    await tapIcon(Icons.alt_route_outlined);
    final exp2 = find.byType(ExpansionTile);
    if (exp2.evaluate().isNotEmpty) {
      await tester.tap(exp2.first);
      await tester.pumpAndSettle(const Duration(milliseconds: 100), EnginePhase.sendSemanticsUpdate, const Duration(seconds: 20));
    }
    final start2 = find.byType(FilledButton);
    if (start2.evaluate().isNotEmpty) {
      await tester.ensureVisible(start2.first);
      await tester.tap(start2.first);
      await tester.pumpAndSettle(const Duration(milliseconds: 100), EnginePhase.sendSemanticsUpdate, const Duration(seconds: 20));
      final choiceB = find.text('B');
      if (choiceB.evaluate().isNotEmpty) {
        await tester.tap(choiceB.first);
        await tester.pumpAndSettle(const Duration(milliseconds: 100), EnginePhase.sendSemanticsUpdate, const Duration(seconds: 20));
      }
      final check = find.byType(FilledButton);
      if (check.evaluate().isNotEmpty) {
        await tester.tap(check.last);
        await tester.pumpAndSettle(const Duration(milliseconds: 100), EnginePhase.sendSemanticsUpdate, const Duration(seconds: 20));
      }
      await shot('08_dark_quiz');
    }
    // ignore: avoid_print
    final ob = progress('light');
    ob['onboarded'] = false;
    ob['disclaimerAccepted'] = false;
    await prefs.setString('progress_v1', jsonEncode(ob));
    container.invalidate(progressProvider);
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 400));
    }
    // Onboarding animates forever; shot() pumpAndSettle would hang.
    final obBytes = await binding.takeScreenshot('06_onboarding');
    shots['$_locale-$_size-06_onboarding'] = base64Encode(obBytes);
    binding.reportData = {'shots': shots};
    print('CAPTURED 06_onboarding ${obBytes.length}');
    binding.reportData = {'shots': shots};
    print('CAPTURE_DONE $_locale $_size ${shots.length}');
  });
}
