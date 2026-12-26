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
  // A missing icon font is fatal, not skipped. A capture that quietly draws
  // every icon as an empty box still passes, and the set it uploads is boxes.
  // The path comes from the SDK that is running the test, never from one
  // machine's /tmp.
  final root = Platform.environment['FLUTTER_ROOT'];
  final icons = root == null || root.isEmpty
      ? null
      : File('$root/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf');
  if (icons == null || !icons.existsSync()) {
    throw StateError('MaterialIcons font not found under FLUTTER_ROOT: $root');
  }
  final l = FontLoader('MaterialIcons')
    ..addFont(Future.value(icons.readAsBytesSync().buffer.asByteData()));
  await l.load();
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

Future<void> _pumpScreen(
  WidgetTester tester,
  Widget child,
  SharedPreferences prefs,
) async {
  // Phone logical size (390x844 dp) at 3x so store-frame text reads
  // like a real phone, not a tablet.
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3.0;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [prefsProvider.overrideWithValue(prefs)],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: _withArabic(AppTheme.build(_bright)),
        locale: Locale(_lang),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: child,
      ),
    ),
  );
  await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 900)));
  await tester.pumpAndSettle();
  await tester.pump(const Duration(milliseconds: 100));
}


void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('generate store screenshots', (tester) async {
    await _loadFonts();
    // The exam below says 42 of 50, and the app writes an attempt for every
    // question an exam asked before it writes the result. So the seed answers
    // 50 real questions - spread across the bank, so the per-category accuracy
    // is a real table - and 42 of them are right. A result with no attempts
    // behind it is a state no user can be in, and a correct map holding ids the
    // attempt map has never seen is an accuracy the app cannot compute.
    final today = DateTime.now().toIso8601String().substring(0, 10);
    final repo = QuestionRepository(debugShuffleSeed: 42);
    final bank = (await tester.runAsync(() => repo.allQuestions()))!;
    final demoAttempts = <String, int>{};
    final demoCorrect = <String, int>{};
    final demoMissed = <String, int>{};
    const answeredCount = 50;
    const rightCount = 42;
    for (var i = 0; i < answeredCount; i++) {
      final q = bank[(i * bank.length) ~/ answeredCount];
      if (demoAttempts.containsKey(q.id)) continue;
      demoAttempts[q.id] = 1;
      // A miss every sixth answer, not the last eight in a row: in bank order
      // the last eight questions are all one category, so taking the misses off
      // the end seeded a learner with five categories at 100% and one at 0%.
      // That is a number that adds up and a person who does not exist.
      if (demoAttempts.length % 6 == 0) {
        demoMissed[q.id] = 0;
      } else {
        demoCorrect[q.id] = 1;
      }
    }
    SharedPreferences.setMockInitialValues({
      // The store set may not carry a free claim, so the frames are drawn with
      // everything open. The app reads this from billingProvider.pro, which is
      // prefs 'pro_cached' - the same flag a device has once the learner has
      // bought. It is a seed, not a purchase: nothing here touches billing.
      'pro_cached': true,
      'progress_v1': jsonEncode({
        'attempts': demoAttempts,
        'correct': demoCorrect,
        'missedStreak': demoMissed,
        'bookmarks': <String>[],
        'exams': <dynamic>[
          {
            'categoryId': 'mixed',
            'correct': rightCount,
            'total': answeredCount,
            'passed': true,
            'secondsUsed': 1500,
            // A fixed past day, not today: the exam in the history row is one
            // the learner already sat, and seeding it as today made the frame
            // move with the clock for no reason a reader could see.
            'dateIso': '2026-12-18',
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

    // The proof that the set is a function of the seed rather than of the taps.
    // A two-run diff does not catch this: a deterministic tap sequence produces
    // the same wrong picture twice.
    final seededStore = <String, String>{};
    for (final k in prefs.getKeys()) {
      final v = prefs.get(k);
      if (v != null) seededStore[k] = v.toString();
    }

    final general = (await tester.runAsync(() => repo.questionsFor('vocabulary')))!;
    final hazmat = (await tester.runAsync(() => repo.questionsFor('grammar')))!;

    Future<void> shot(String name) => expectLater(
          find.byType(MaterialApp),
          matchesGoldenFile('screenshots/$_lang/$name.png'),
        );

    var walkAnswers = 0;
    Future<void> answered(List<Question> qs, String cat, bool right) async {
      walkAnswers++;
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

    for (final lang in AppLocalizations.supportedLocales.map((l) => l.languageCode)) {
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
      // A store frame of the search screen has to show a search that found
      // something. One result left the card almost empty and read as a screen
      // that failed to load; 'sentence' matches 31 questions in the bank.
      await tester.enterText(find.byType(TextField), 'sentence');
      await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 400)));
      await tester.pumpAndSettle();
      await shot('09_search');
      await _pumpScreen(tester, const SettingsPage(), prefs);
      await shot('10_settings');

      await _pumpScreen(tester, const OnboardingPage(), prefs);
      await shot('11_onboarding');
    }
      // The guard's claim is that the frames are the seed plus the walk, not
      // the seed plus whatever the harness did on the way. It used to demand
      // that nothing change at all, which cannot hold: the walk answers
      // questions and the app records them. It now says what it means - every
      // seeded key the walk does not write is untouched, and the progress
      // table only gains, by no more than the answers the walk made.
      for (final k in seededStore.keys) {
        if (k == 'progress_v1') continue;
        expect(prefs.get(k).toString(), seededStore[k],
            reason: 'the capture changed $k: seeded ${seededStore[k]}, stored '
                '${prefs.get(k)}. The frame shows the taps rather than the seed; '
                'run with --dart-define=CAPTURE_MODE=true.');
      }
      final seededProgress =
          jsonDecode(seededStore['progress_v1']!) as Map<String, dynamic>;
      final afterProgress = jsonDecode(prefs.getString('progress_v1')!)
          as Map<String, dynamic>;
      final seededAttempts =
          (seededProgress['attempts'] as Map).cast<String, dynamic>();
      final afterAttempts =
          (afterProgress['attempts'] as Map).cast<String, dynamic>();
      for (final id in {...seededAttempts.keys, ...afterAttempts.keys}) {
        final before = (seededAttempts[id] as num?) ?? 0;
        final after = (afterAttempts[id] as num?) ?? 0;
        expect(after, greaterThanOrEqualTo(before),
            reason: 'question $id went backwards');
      }
      final gained = afterAttempts.values
              .fold<num>(0, (a, b) => a + (b as num)) -
          seededAttempts.values.fold<num>(0, (a, b) => a + (b as num));
      expect(gained, lessThanOrEqualTo(walkAnswers),
          reason: 'the progress table gained $gained attempts for '
              '$walkAnswers answers: something other than the walk recorded');
}, skip: Platform.environment['STORE_SHOTS'] != '1');
}
