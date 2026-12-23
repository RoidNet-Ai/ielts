import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'core/ads/banner_ad_bar.dart';
import 'core/ads/fullscreen_ads.dart';
import 'core/l10n/strings.dart';
import 'core/layout/tablet_column.dart';
import 'l10n/app_localizations.dart';
import 'core/state/app_state.dart';
import 'core/theme/app_theme.dart';
import 'features/about/disclaimer_page.dart';
import 'features/exam/exam_page.dart';
import 'features/home/home_page.dart';
import 'features/onboarding/onboarding_page.dart';
import 'features/band/band_page.dart';
import 'features/paywall/paywall_page.dart';
import 'core/billing/billing.dart';
import 'features/practice/practice_page.dart';
import 'features/quiz/quiz_page.dart';
import 'features/quiz/results_page.dart';
import 'features/quiz/session.dart';
import 'features/review/review_page.dart';
import 'features/search/search_page.dart';
import 'features/settings/settings_page.dart';
import 'features/stats/stats_page.dart';

final _router = GoRouter(
  initialLocation: '/home',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) => _Shell(shell: shell),
      branches: [
        StatefulShellBranch(routes: [
          GoRoute(path: '/home', builder: (_, _) => HomePage()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/practice', builder: (_, _) => PracticePage()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/exam', builder: (_, _) => ExamPage()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/review', builder: (_, _) => ReviewPage()),
        ]),
        StatefulShellBranch(routes: [
          GoRoute(path: '/settings', builder: (_, _) => SettingsPage()),
        ]),
      ],
    ),
    GoRoute(
      path: '/quiz',
      builder: (_, state) => QuizPage(config: state.extra as QuizConfig),
    ),
    GoRoute(
      path: '/results',
      builder: (_, state) => ResultsPage(outcome: state.extra as QuizOutcome),
    ),
    GoRoute(
      path: '/onboarding',
      builder: (_, _) => const OnboardingPage(),
    ),
    GoRoute(
      path: '/paywall',
      builder: (_, state) => PaywallPage(
          args: state.extra as PaywallArgs? ?? const PaywallArgs()),
    ),
    GoRoute(
      path: '/disclaimer',
      builder: (_, _) => const DisclaimerPage(),
    ),
    GoRoute(
      path: '/band',
      builder: (_, _) => const BandPage(),
    ),
    GoRoute(
      path: '/search',
      builder: (_, _) => const SearchPage(),
    ),
    GoRoute(
      path: '/stats',
      builder: (_, _) => const StatsPage(),
    ),
  ],
);

class IeltsPrepApp extends ConsumerWidget {
  const IeltsPrepApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref.watch(progressProvider);
    final billing = ref.watch(billingProvider);
    FullScreenAds.premium = billing.pro;
    FullScreenAds.canShowAppOpen = () =>
        progress.onboarded && progress.disclaimerAccepted;
    final mode = switch (progress.themeCode) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
    return MaterialApp.router(
      routerConfig: _router,
      onGenerateTitle: (ctx) => ctx.tr('appName'),
      debugShowCheckedModeBanner: false,
      theme: AppTheme.build(Brightness.light),
      darkTheme: AppTheme.build(Brightness.dark),
      themeMode: mode,
      locale: progress.localeCode == 'system'
          ? null
          : Locale(progress.localeCode),
      supportedLocales: const [Locale('en'), Locale('ar'), Locale('tr')],
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      builder: (context, child) => _FirstRunGate(
        child: TabletColumn(child: child!),
      ),
    );
  }
}

/// Routes a first-time user through onboarding and the disclaimer once.
class _FirstRunGate extends ConsumerWidget {
  const _FirstRunGate({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref.watch(progressProvider);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final router = _router;
      final loc =
          router.routeInformationProvider.value.uri.path;
      if (!progress.onboarded && loc != '/onboarding') {
        router.go('/onboarding');
      } else if (progress.onboarded &&
          !progress.disclaimerAccepted &&
          loc != '/disclaimer' &&
          loc != '/onboarding') {
        router.go('/disclaimer');
      }
    });
    return child;
  }
}

class _Shell extends StatefulWidget {
  const _Shell({required this.shell});
  final StatefulNavigationShell shell;

  @override
  State<_Shell> createState() => _ShellState();
}

class _ShellState extends State<_Shell> {
  DateTime? _lastBack;
  StatefulNavigationShell get shell => widget.shell;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (shell.currentIndex != 0) {
          shell.goBranch(0);
          return;
        }
        final now = DateTime.now();
        if (_lastBack != null &&
            now.difference(_lastBack!) < const Duration(seconds: 2)) {
          SystemNavigator.pop();
          return;
        }
        _lastBack = now;
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            duration: const Duration(seconds: 2),
            content: Text(context.tr('pressBackAgain'))));
      },
      child: Scaffold(
        body: shell,
        // Banner sits fully above the slim bottom bar and collapses
        // to nothing while loading, on no-fill, or for Pro users.
        bottomNavigationBar: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const BannerAdBar(),
            NavigationBar(
              height: 62,
              labelBehavior:
                  NavigationDestinationLabelBehavior.alwaysShow,
          selectedIndex: shell.currentIndex,
          onDestinationSelected: (i) =>
              shell.goBranch(i, initialLocation: i == shell.currentIndex),
          destinations: [
            NavigationDestination(
                icon: const Icon(Icons.public_outlined),
                selectedIcon: const Icon(Icons.public),
                label: context.tr('tabHome')),
            NavigationDestination(
                icon: const Icon(Icons.alt_route_outlined),
                selectedIcon: const Icon(Icons.alt_route),
                label: context.tr('tabPractice')),
            NavigationDestination(
                icon: const Icon(Icons.flight_takeoff_outlined),
                selectedIcon: const Icon(Icons.flight_takeoff),
                label: context.tr('tabExam')),
            NavigationDestination(
                icon: const Icon(Icons.bookmark_outline),
                selectedIcon: const Icon(Icons.bookmark),
                label: context.tr('tabReview')),
            NavigationDestination(
                icon: const Icon(Icons.settings_outlined),
                selectedIcon: const Icon(Icons.settings),
                label: context.tr('tabSettings')),
            ],
            ),
          ],
        ),
      ),
    );
  }
}
