// Screenshot generator. Run with:
//   STORE_SHOTS=1 flutter test --no-pub test/screenshot_test.dart
//   STORE_LAYOUT=ipad|play7|play10 (default: phone); STORE_LANG selects one locale.
// Raw captures land in build/store-raw/ and are never committed.
// NOT part of the default test run (goldens are generated, not compared).

import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';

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
import 'package:ielts/core/l10n/explanation_text.dart';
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
  await (FontLoader(
    'Ahem',
  )..addFont(b('test/fonts/Roboto-Regular.ttf'))).load();
  final naskh = FontLoader('NotoNaskh')
    ..addFont(b('test/fonts/NotoNaskhArabic-Regular.ttf'))
    ..addFont(b('test/fonts/NotoNaskhArabic-Bold.ttf'));
  await naskh.load();
  final icons = File(
    '${Platform.environment['FLUTTER_ROOT']}/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
  );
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

final _layout = Platform.environment['STORE_LAYOUT'] ?? 'phone';
final _width = switch (_layout) {
  'ipad' => 1032,
  'play7' => 600,
  'play10' => 800,
  _ => 440,
};
final _height = switch (_layout) {
  'ipad' => 1376,
  'play7' => 960,
  'play10' => 1280,
  _ => 956,
};
final _captureKey = GlobalKey();
late QuestionRepository _repo;
String _lang = 'en';
Brightness _bright = Brightness.light;

Future<void> _pumpScreen(
  WidgetTester tester,
  Widget child,
  SharedPreferences prefs,
) async {
  // Phone logical size (390x844 dp) at 3x so store-frame text reads
  // like a real phone, not a tablet.
  tester.view.physicalSize = Size(_width * 2, _height * 2);
  tester.view.devicePixelRatio = 2.0;
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pumpWidget(
    RepaintBoundary(
      key: _captureKey,
      child: ProviderScope(
        overrides: [
          prefsProvider.overrideWithValue(prefs),
          questionRepositoryProvider.overrideWithValue(_repo),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: _withArabic(AppTheme.build(_bright)),
          locale: Locale(_lang),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: child,
        ),
      ),
    ),
  );
  await tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 150)),
  );
  await tester.pumpAndSettle();
  await tester.pump(const Duration(milliseconds: 100));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('generate store screenshots', (tester) async {
    addTearDown(tester.view.reset);
    await _loadFonts();
    // Seed realistic progress so the home screenshot shows a live app.
    final today = DateTime.now().toIso8601String().substring(0, 10);
    final repo = QuestionRepository(debugShuffleSeed: 42);
    _repo = repo;
    final categories = (await tester.runAsync(repo.categories))!;
    final demoQuestions = <Question>[];
    for (final category in categories) {
      final items = (await tester.runAsync(
        () => repo.questionsFor(category.id),
      ))!;
      demoQuestions.addAll(items.take(5));
    }
    final demoAttempts = {for (final q in demoQuestions) q.id: 1};
    final demoCorrect = {
      for (var i = 0; i < demoQuestions.length; i++)
        if (i % 5 != 1) demoQuestions[i].id: 1,
    };
    SharedPreferences.setMockInitialValues({
      'progress_v1': jsonEncode({
        'attempts': demoAttempts,
        'correct': demoCorrect,
        'missedStreak': {demoQuestions[1].id: 0, demoQuestions[6].id: 0},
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

    final general = (await tester.runAsync(
      () => repo.questionsFor('vocabulary'),
    ))!;
    final hazmat = (await tester.runAsync(() => repo.questionsFor('grammar')))!;

    Future<void> shot(String name) async {
      final boundary =
          _captureKey.currentContext!.findRenderObject()!
              as RenderRepaintBoundary;
      await tester.runAsync(() async {
        final image = await boundary.toImage(pixelRatio: 2);
        try {
          final bytes = (await image.toByteData(
            format: ui.ImageByteFormat.png,
          ))!;
          final file = File('build/store-raw/$_layout/$_lang/$name.png');
          file.parent.createSync(recursive: true);
          file.writeAsBytesSync(bytes.buffer.asUint8List());
        } finally {
          image.dispose();
        }
      });
    }

    Future<void> answered(List<Question> qs, String cat, bool right) async {
      final q = qs.first;
      final pick = right
          ? q.answerIndex
          : (q.answerIndex + 1) % q.choices.length;
      await tester.ensureVisible(find.text(q.choices[pick]));
      await tester.tap(find.text(q.choices[pick]));
      await tester.pumpAndSettle();
      final check = find.byType(FilledButton);
      if (check.hitTestable().evaluate().length == 1) {
        final button = tester.widget<FilledButton>(check.hitTestable());
        if (button.child is Text &&
            (button.child! as Text).data ==
                lookupAppLocalizations(Locale(_lang)).checkAnswer) {
          await tester.tap(check.hitTestable());
        }
      }
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 120)),
      );
      await tester.pumpAndSettle();
    }

    // Warm the question cache so the first screen renders loaded data.
    await _pumpScreen(tester, const HomePage(), prefs);
    await _pumpScreen(tester, const HomePage(), prefs);

    for (final lang in ['en', 'ar', 'tr'].where(
      (lang) =>
          Platform.environment['STORE_LANG'] == null ||
          Platform.environment['STORE_LANG'] == lang,
    )) {
      _lang = lang;
      _bright = Brightness.light;
      Future<void> search() async {
        _bright = Brightness.light;
        await _pumpScreen(tester, const SearchPage(), prefs);
        await tester.enterText(find.byType(TextField), 'word');
        await tester.pump(const Duration(milliseconds: 410));
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 420)),
        );
        FocusManager.instance.primaryFocus?.unfocus();
        await tester.pump(const Duration(milliseconds: 350));
        expect(find.byType(ListTile), findsAtLeastNWidgets(3));
        await shot('09_search');
      }

      if (Platform.environment['STORE_ONLY_SEARCH'] == '1') {
        await search();
        continue;
      }
      await _pumpScreen(tester, const HomePage(), prefs);
      await shot('01_home');

      final qs = general.take(5).toList();
      final quiz = QuizConfig(
        title: lookupAppLocalizations(Locale(lang)).cat_vocabulary,
        questions: qs,
        mode: QuizMode.practice,
        categoryId: 'vocabulary',
      );
      await _pumpScreen(tester, QuizPage(config: quiz), prefs);
      if (Platform.environment['STORE_ONLY_EXPLANATION'] != '1') {
        await shot('02_quiz');
      }
      final example = lang == 'en'
          ? qs
          : [hazmat.firstWhere((q) => q.id == 'gr071'), ...hazmat.take(4)];
      if (lang != 'en') {
        await _pumpScreen(
          tester,
          QuizPage(
            config: QuizConfig(
              title: lookupAppLocalizations(Locale(lang)).cat_grammar,
              questions: example,
              mode: QuizMode.practice,
              categoryId: 'grammar',
            ),
          ),
          prefs,
        );
      }
      final scope = ProviderScope.containerOf(
        tester.element(find.byType(QuizPage)),
      );
      final localized = (await tester.runAsync(
        () => scope.read(explanationsProvider(lang).future),
      ))!;
      await tester.pumpAndSettle();
      await answered(example, lang == 'en' ? 'vocabulary' : 'grammar', true);
      await tester.drag(find.byType(ListView).last, const Offset(0, -380));
      await tester.pumpAndSettle();
      if (lang != 'en') {
        final translated = localized[example.first.id];
        expect(translated, isNotNull);
        expect(find.text(translated!), findsOneWidget);
        if (lang == 'ar') {
          expect(RegExp(r'[A-Za-z]').hasMatch(translated), isFalse);
        }
      }
      await shot('12_explanation');
      if (Platform.environment['STORE_ONLY_EXPLANATION'] == '1') continue;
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
            title: lookupAppLocalizations(Locale(lang)).cat_grammar,
            questions: hq,
            mode: QuizMode.practice,
            categoryId: 'grammar',
          ),
        ),
        prefs,
      );
      await answered(hq, 'grammar', true);
      await shot('07_dark_quiz');
      await _pumpScreen(tester, const HomePage(), prefs);
      await shot('08_dark_home');

      await search();
      await _pumpScreen(tester, const SettingsPage(), prefs);
      await shot('10_settings');

      await _pumpScreen(tester, const OnboardingPage(), prefs);
      await shot('11_onboarding');
    }
  }, skip: Platform.environment['STORE_SHOTS'] != '1');
}
