import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/config/app_config.dart';
import '../../core/data/question_repository.dart';
import '../../core/l10n/strings.dart';
import '../../core/state/app_state.dart';
import '../../core/widgets/language_journey_art.dart';

/// Four short steps: welcome and language, target band, test date,
/// daily goal with a plan preview. The paywall follows the disclaimer.
class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  int _step = 0;
  String _klass = '7.0';
  final Set<String> _endorsements = {};
  String _window = 'month';
  int _goal = AppConfig.defaultDailyGoal;


  static const _steps = 4;

  Future<void> _finish() async {
    final n = ref.read(progressProvider.notifier);
    await n.completeOnboarding(_klass, _endorsements);
    await n.setTestWindow(_window);
    await n.setDailyGoal(_goal);
    if (mounted) context.go('/disclaimer');
  }

  @override
  Widget build(BuildContext context) {
    final body = switch (_step) {
      0 => _welcome(context),
      1 => _classStep(context),
      2 => _dateStep(context),
      _ => _goalStep(context),
    };
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              child: Column(
                children: [
                  LinearProgressIndicator(
                    value: (_step + 1) / _steps,
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  const RouteLine(stops: 4),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [body],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
              child: Row(
                children: [
                  if (_step > 0)
                    TextButton(
                      onPressed: () => setState(() => _step--),
                      child: Text(context.tr('back')),
                    ),
                  const Spacer(),
                  FilledButton(
                    onPressed: () {
                      if (_step < _steps - 1) {
                        setState(() => _step++);
                      } else {
                        _finish();
                      }
                    },
                    child: Text(_step < _steps - 1
                        ? context.tr('continueBtn')
                        : context.tr('onboardingDone')),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _welcome(BuildContext context) {
    final theme = Theme.of(context);
    final progress = ref.watch(progressProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Center(child: SpeechGlobe(size: 190)),
        const SizedBox(height: 16),
        Text(context.tr('welcomeTitle'), style: theme.textTheme.headlineSmall),
        const SizedBox(height: 8),
        Text(context.tr('welcomeSub'), style: theme.textTheme.bodyMedium),
        const SizedBox(height: 16),
        for (final k in ['welcomeB1', 'welcomeB2', 'welcomeB3'])
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(children: [
              Icon(Icons.check_circle,
                  size: 20, color: theme.colorScheme.primary),
              const SizedBox(width: 10),
              Expanded(child: Text(context.tr(k))),
            ]),
          ),
        const SizedBox(height: 20),
        Text(context.tr('settingsLanguage'),
            style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            for (final (code, label) in [
              ('system', context.tr('langSystem')),
              ('en', 'English'),
              ('ar', 'العربية'),
              ('tr', 'Türkçe'),
            ])
              ChoiceChip(
                label: Text(label),
                selected: progress.localeCode == code,
                onSelected: (_) =>
                    ref.read(progressProvider.notifier).setLocale(code),
              ),
          ],
        ),
        const SizedBox(height: 8),
        Text(context.tr('translatedNote'), style: theme.textTheme.bodySmall),
      ],
    );
  }

  Widget _classStep(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.tr('targetBandTitle'),
            style: theme.textTheme.headlineSmall),
        const SizedBox(height: 8),
        Text(context.tr('targetBandSub'), style: theme.textTheme.bodyMedium),
        const SizedBox(height: 12),
        Center(
          child: BandRings(
            fraction: (double.tryParse(_klass.replaceAll('+', '')) ?? 7) / 9,
            label: 'Band $_klass',
            size: 132,
          ),
        ),
        const SizedBox(height: 16),
        RadioGroup<String>(
          groupValue: _klass,
          onChanged: (v) => setState(() => _klass = v ?? '7.0'),
          child: Column(
            children: [
              for (final band in ['6.0', '6.5', '7.0', '7.5+'])
                Card(
                  child: RadioListTile<String>(
                    value: band,
                    title: Text('Band $band',
                        style: theme.textTheme.titleMedium),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(context.tr('freePlanNote'),
                style: theme.textTheme.bodyMedium),
          ),
        ),
      ],
    );
  }

  Widget _dateStep(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.tr('dateTitle'), style: theme.textTheme.headlineSmall),
        const SizedBox(height: 8),
        Text(context.tr('dateSub'), style: theme.textTheme.bodyMedium),
        const SizedBox(height: 8),
        const RouteLine(stops: 4),
        const SizedBox(height: 8),
        RadioGroup<String>(
          groupValue: _window,
          onChanged: (v) => setState(() => _window = v ?? 'month'),
          child: Column(
            children: [
              for (final w in ['soon', 'month', 'later', 'none'])
                Card(
                  child: RadioListTile<String>(
                    value: w,
                    title: Text(context.tr('date_$w')),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _goalStep(BuildContext context) {
    final theme = Theme.of(context);
    final total = ref.watch(allQuestionsProvider).value?.length ?? 0;
    final days = total == 0 ? 0 : (total / _goal).ceil();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.tr('goalTitle'), style: theme.textTheme.headlineSmall),
        const SizedBox(height: 8),
        Text(context.tr('goalSub'), style: theme.textTheme.bodyMedium),
        const SizedBox(height: 8),
        const Center(child: SpeechGlobe(size: 120)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            for (final n in AppConfig.dailyGoalOptions)
              ChoiceChip(
                label: Text('$n'),
                selected: _goal == n,
                onSelected: (_) => setState(() => _goal = n),
              ),
          ],
        ),
        const SizedBox(height: 20),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              context.tr('goalPlan',
                  {'n': '$_goal', 'total': '$total', 'days': '$days'}),
              style: theme.textTheme.titleMedium,
            ),
          ),
        ),
      ],
    );
  }
}
