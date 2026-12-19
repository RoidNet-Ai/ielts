// Screenshot generator. Run with:
//   flutter test test/screenshot_test.dart --update-goldens
// Goldens land in test/screenshots/*.png and are uploaded by CI.
// NOT part of the default test run (goldens are generated, not compared).

import 'dart:convert';
import 'dart:io';

import 'package:ielts/features/exam/exam_page.dart';
import 'package:ielts/features/home/home_page.dart';
import 'package:ielts/features/band/band_page.dart';
import 'package:ielts/features/quiz/quiz_page.dart';
import 'package:ielts/features/quiz/session.dart';
import 'package:ielts/features/stats/stats_page.dart';
import 'package:ielts/features/practice/practice_page.dart';
import 'package:ielts/features/search/search_page.dart';
import 'package:ielts/features/settings/settings_page.dart';
import 'package:ielts/features/onboarding/onboarding_page.dart';
import 'package:ielts/core/models/question.dart';
import 'package:ielts/core/data/question_repository.dart';
import 'package:ielts/core/state/app_state.dart';
import 'package:ielts/core/theme/app_theme.dart';
import 'package:ielts/l10n/app_localizations.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _loadFonts() async {
  Future<ByteData> b(String path) =>
      Future.value(File(path).readAsBytesSync().buffer.asByteData());
  final roboto = FontLoader('Roboto')
    ..addFont(b('test/fonts/Roboto-Regular.ttf'))
    ..addFont(b('test/fonts/Roboto-Medium.ttf'))
    ..addFont(b('test/fonts/Roboto-Bold.ttf'));
  await roboto.load();
  final naskh = FontLoader('NotoNaskh')
    ..addFont(b('test/fonts/NotoNaskhArabic-Regular.ttf'))
    ..addFont(b('test/fonts/NotoNaskhArabic-Bold.ttf'));
  await naskh.load();
  final icons = File(
      '${Platform.environment['FLUTTER_ROOT']}/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf');
  if (icons.existsSync()) {
    final l = FontLoader('MaterialIcons')
      ..addFont(Future.value(icons.readAsBytesSync().buffer.asByteData()));
    await l.load();
  }
}

ThemeData _withArabic(ThemeData t) => t.copyWith(
      textTheme: t.textTheme.apply(
        fontFamily: 'Roboto',
        fontFamilyFallback: const ['NotoNaskh'],
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: t.filledButtonTheme.style?.copyWith(
          textStyle: const WidgetStatePropertyAll(
            TextStyle(
              fontFamily: 'Roboto',
              fontFamilyFallback: ['NotoNaskh'],
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );

String _lang = 'en';
Brightness _bright = Brightness.light;

// Which surface to render. SHOT_SIZE=ipad draws the 12.9-inch iPad set;
// anything else draws the 6.7-inch phone set. Both are physical pixel sizes
// the App Store accepts.
final bool _ipad = Platform.environment['SHOT_SIZE'] == 'ipad';
final String _surfaceDir = _ipad ? '/ipad' : '';

Future<void> _pumpScreen(
  WidgetTester tester,
  Widget child,
  SharedPreferences prefs,
) async {
  // Phone: 390x844 dp at 3x (1170x2532). iPad: 1024x1366 dp at 2x
  // (2048x2732). Both render store-frame text at a real device density.
  tester.view.physicalSize =
      _ipad ? const Size(2048, 2732) : const Size(1170, 2532);
  tester.view.devicePixelRatio = _ipad ? 2.0 : 3.0;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [prefsProvider.overrideWithValue(prefs)],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: _withArabic(AppTheme.build(_bright)),
        locale: Locale(_lang),
        supportedLocales: const [Locale('en'), Locale('ar')],
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: child,
      ),
    ),
  );
  // The bank is parsed off the main isolate and the home counts come from
  // FutureProviders, so a single wait is not enough: pump a few async cycles
  // until those futures have completed, otherwise the frames show
  // "0 of 0 questions".
  for (var i = 0; i < 12; i++) {
    await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 300)));
    await tester.pumpAndSettle();
  }
  await tester.pump(const Duration(milliseconds: 100));
}


void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('generate store screenshots', (tester) async {
    await _loadFonts();
    // Seed realistic progress so the home screenshot shows a live app.
    final today = DateTime.now().toIso8601String().substring(0, 10);
    final demoAttempts = <String, int>{
      for (var i = 1; i <= 22; i++)
        'v${i.toString().padLeft(3, '0')}': 1,
      'gr001': 1, 'gr002': 1, 'm003': 1, 'm004': 1,
    };
    final demoCorrect = <String, int>{
      for (var i = 1; i <= 18; i++)
        'v${i.toString().padLeft(3, '0')}': 1,
      'ab-001': 1, 'ab-002': 1,
    };
    SharedPreferences.setMockInitialValues({
      // Store frames show the app unlocked: a locked screen puts the free-tier
      // line ("Free: 42 of 120 questions") on the store art, which the store
      // image rules forbid.
      'pro_cached': true,
      'progress_v1': jsonEncode({
        'attempts': demoAttempts,
        'correct': demoCorrect,
        'missedStreak': {'v020': 0, 'v021': 0},
        'bookmarks': <String>[],
        'exams': <dynamic>[
          {
            'categoryId': 'mixed',
            'correct': 42,
            'total': 50,
            'passed': true,
            'secondsUsed': 1500,
            'dateIso': today,
          },
        ],
        'daily': {today: 14},
        'themeCode': 'system',
        'dailyGoal': 20,
        'onboarded': true,
        'targetClass': '7.0',
        'endorsements': <String>[],
        'disclaimerAccepted': true,
        'lastCategory': 'vocabulary',
      }),
    });
    final prefs = (await tester.runAsync(SharedPreferences.getInstance))!;

    final repo = QuestionRepository(debugShuffleSeed: 42);
    final general = (await tester.runAsync(() => repo.questionsFor('vocabulary')))!;
    final hazmat = (await tester.runAsync(() => repo.questionsFor('grammar')))!;

    Future<void> shot(String name) => expectLater(
          find.byType(MaterialApp),
          matchesGoldenFile('screenshots/$_lang$_surfaceDir/$name.png'),
        );

    Future<void> answered(List<Question> qs, String cat, bool right) async {
      final q = qs.first;
      final pick = right ? q.answerIndex : (q.answerIndex + 1) % q.choices.length;
      await tester.tap(find.text(q.choices[pick]));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(FilledButton));
      await tester.pumpAndSettle();
    }

    // Warm the question cache so the first screen renders loaded data.
    await _pumpScreen(tester, const HomePage(), prefs);
    await _pumpScreen(tester, const HomePage(), prefs);

    for (final lang in ['en', 'ar']) {
      _lang = lang;
      _bright = Brightness.light;
      await _pumpScreen(tester, const HomePage(), prefs);
      await shot('01_home');

      final qs = general.take(5).toList();
      final quiz = QuizConfig(
        title: 'Vocabulary',
        questions: qs,
        mode: QuizMode.practice,
        categoryId: 'vocabulary',
      );
      await _pumpScreen(tester, QuizPage(config: quiz), prefs);
      await answered(qs, 'vocabulary', false);
      await shot('02_quiz');
      await _pumpScreen(tester, const BandPage(), prefs);
      await shot('03_band');
      await _pumpScreen(tester, const ExamPage(), prefs);
      await shot('04_exam');
      await _pumpScreen(tester, const StatsPage(), prefs);
      await shot('05_stats');
      await _pumpScreen(tester, const PracticePage(), prefs);
      await shot('06_practice');

      _bright = Brightness.dark;
      final hq = hazmat.take(5).toList();
      await _pumpScreen(
          tester,
          QuizPage(
              config: QuizConfig(
                  title: 'Grammar',
                  questions: hq,
                  mode: QuizMode.practice,
                  categoryId: 'grammar')),
          prefs);
      await answered(hq, 'grammar', true);
      await shot('07_dark_quiz');
      await _pumpScreen(tester, const HomePage(), prefs);
      await shot('08_dark_home');

      _bright = Brightness.light;
      await _pumpScreen(tester, const SearchPage(), prefs);
      await tester.enterText(find.byType(TextField), 'ubiquitous');
      await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 400)));
      await tester.pumpAndSettle();
      await shot('09_search');
      await _pumpScreen(tester, const SettingsPage(), prefs);
      await shot('10_settings');

      await _pumpScreen(tester, const OnboardingPage(), prefs);
      await shot('11_onboarding');
    }
  }, skip: Platform.environment['STORE_SHOTS'] != '1');
}
