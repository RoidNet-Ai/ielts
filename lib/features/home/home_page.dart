import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import '../../core/ui/category_icons.dart';

import '../../core/access/free_tier.dart';
import '../../core/ads/native_ad_tile.dart';
import '../../core/ads/rewarded_unlock_button.dart';
import '../../core/billing/billing.dart';
import '../../core/config/app_config.dart';
import '../../core/data/question_repository.dart';
import '../../core/l10n/strings.dart';
import '../../core/models/question.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/language_journey_art.dart';
import '../quiz/session.dart';

/// Home is a language-journey route, not a generic category list:
/// a speech-globe hero with band rings, four skill stations with
/// different shapes and painted motifs, a daily ticket, then the
/// vocabulary/grammar base.
class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  static const _skillOrder = ['listening', 'reading', 'writing', 'speaking'];
  static const _baseOrder = ['vocabulary', 'grammar'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref.watch(progressProvider);
    final cats = ref.watch(categoriesProvider).value ?? const <QuizCategory>[];
    final all = ref.watch(allQuestionsProvider).value ?? const <Question>[];
    final pro = ref.watch(billingProvider).pro;
    QuizCategory? byId(String id) {
      for (final c in cats) {
        if (c.id == id) return c;
      }
      return null;
    }

    final skills = [for (final id in _skillOrder) if (byId(id) != null) byId(id)!];
    final base = [for (final id in _baseOrder) if (byId(id) != null) byId(id)!];
    final openTotal = FreeTier.openAcross(
      FreeTier.groupByCategory(all),
      progress: progress,
      pro: pro,
    ).length;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    context.tr('appName'),
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () => context.push('/search'),
                ),
                IconButton(
                  icon: const Icon(Icons.bar_chart),
                  onPressed: () => context.push('/stats'),
                ),
              ],
            ),
            _JourneyHero(
              total: all.length,
              openTotal: openTotal,
              progress: progress,
              pro: pro,
              firstSkill: skills.isEmpty ? null : skills.first,
            ),
            const SizedBox(height: 18),
            // Daily habit first: the ticket (daily question / mock exam /
            // missed queue) sat below all skill stations and the native
            // ad, so returning learners rarely reached it.
            _DailyTicket(all: all, progress: progress, pro: pro),
            const SizedBox(height: 18),
            Text(context.tr('homeCategories'),
                style: Theme.of(context).textTheme.titleLarge),
            const RouteLine(stops: 4),
            const SizedBox(height: 4),
            for (var i = 0; i < skills.length; i++) ...[
              _SkillStation(category: skills[i], index: i),
              const SizedBox(height: 12),
            ],
            const NativeAdTile(),
            const SizedBox(height: 18),
            Text(context.tr('baseTitle'),
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < base.length; i++) ...[
                  if (i > 0) const SizedBox(width: 10),
                  Expanded(child: _BaseCard(category: base[i], index: i)),
                ],
              ],
            ),
            const SizedBox(height: 14),
            _BandCard(progress: progress, total: all.length),
            const SizedBox(height: 14),
            Text(
              context.tr('independentNote'),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

class _JourneyHero extends ConsumerWidget {
  const _JourneyHero({
    required this.total,
    required this.openTotal,
    required this.progress,
    required this.pro,
    required this.firstSkill,
  });
  final int total;
  final int openTotal;
  final ProgressData progress;
  final bool pro;
  final QuizCategory? firstSkill;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final fraction = total == 0 ? 0.0 : progress.answeredCount / total;
    final target = double.tryParse(progress.targetClass.replaceAll('+', ''));
    final firstQuestions = firstSkill == null
        ? const <Question>[]
        : ref.watch(categoryQuestionsProvider(firstSkill!.id)).value ??
            const <Question>[];
    final firstOpen = firstSkill == null
        ? 0
        : FreeTier.openCount(
            total: firstQuestions.length,
            categoryId: firstSkill!.id,
            progress: progress,
            pro: pro,
          );
    return Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(36),
          topRight: Radius.circular(14),
          bottomLeft: Radius.circular(14),
          bottomRight: Radius.circular(36),
        ),
        gradient: const LinearGradient(
          colors: [AppColors.deepOcean, AppColors.ocean, AppColors.sky],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.tr('homeGreeting'),
                      style: theme.textTheme.headlineSmall
                          ?.copyWith(color: Colors.white),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      context.tr('journeySub'),
                      style: theme.textTheme.bodyMedium
                          ?.copyWith(color: Colors.white),
                    ),
                    const SizedBox(height: 10),
                    if (target != null)
                      Chip(
                        avatar: const Icon(Icons.flag_outlined, size: 18),
                        label: Text(context.tr('targetBandLabel',
                            {'band': progress.targetClass})),
                      ),
                  ],
                ),
              ),
              const SpeechGlobe(size: 118, dark: true),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              BandRings(
                fraction: fraction,
                label: '${(fraction * 100).round()}%',
                size: 104,
                labelColor: Colors.white,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.tr('homeReadiness'),
                      style: theme.textTheme.titleMedium
                          ?.copyWith(color: Colors.white),
                    ),
                    Text(
                      progress.answeredCount == 0
                          ? context.tr('homeOfBankNone')
                          : context.tr('homeOfBank', {
                              'done': '${progress.answeredCount}',
                              'total': '$total',
                            }),
                      style: theme.textTheme.bodyMedium
                          ?.copyWith(color: Colors.white),
                    ),
                    Text(
                      progress.streak == 0
                          ? context.tr('journeyDoneTodayNone', {
                              'done': '${progress.todayCount}',
                              'goal': '${progress.dailyGoal}',
                            })
                          : context.tr('journeyDoneToday', {
                              'done': '${progress.todayCount}',
                              'goal': '${progress.dailyGoal}',
                              'streak': '${progress.streak}',
                            }),
                      style: theme.textTheme.bodyMedium
                          ?.copyWith(color: Colors.white),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      pro
                          ? context.tr('allOpenPro')
                          : context.tr('freeOpenOf',
                              {'open': '$openTotal', 'total': '$total'}),
                      style: theme.textTheme.titleSmall
                          ?.copyWith(color: Colors.white),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (!pro && firstSkill != null) ...[
            const SizedBox(height: 12),
            // Rewarded entry, visible before the free quota runs out.
            RewardedUnlockButton(
              categoryId: firstSkill!.id,
              total: firstQuestions.length,
              open: firstOpen,
            ),
          ],
        ],
      ),
    );
  }
}

({SkillMotif motif, IconData icon, Color fill, Color ink}) _skillStyle(
    BuildContext context, String id, String iconName, int index) {
  final dark = Theme.of(context).brightness == Brightness.dark;
  // The glyph comes from the content's own icon name. The id still chooses the
  // card's motif and palette; it no longer chooses the picture, because the two
  // had drifted apart (grammar fell to the default while the content named
  // edit_note for it).
  final icon = categoryIcon(iconName);
  return switch (id) {
    'listening' => (
        motif: SkillMotif.waves,
        icon: icon,
        fill: dark ? AppColors.deepOcean : AppColors.paleSky,
        ink: dark ? AppColors.sky : AppColors.ocean,
      ),
    'reading' => (
        motif: SkillMotif.passage,
        icon: icon,
        fill: dark ? const Color(0xFF134E4A) : Colors.white,
        ink: dark ? const Color(0xFF5EEAD4) : const Color(0xFF0F766E),
      ),
    'writing' => (
        motif: SkillMotif.writing,
        icon: icon,
        fill: dark ? const Color(0xFF7C2D12) : AppColors.paleBrick,
        ink: dark ? const Color(0xFFFDBA74) : AppColors.brick,
      ),
    'speaking' => (
        motif: SkillMotif.speech,
        icon: icon,
        fill: AppColors.deepOcean,
        ink: Colors.white,
      ),
    'vocabulary' => (
        motif: SkillMotif.words,
        icon: icon,
        fill: dark ? AppColors.deepOcean : AppColors.paleSky,
        ink: dark ? AppColors.sky : AppColors.ocean,
      ),
    _ => (
        motif: SkillMotif.grammar,
        icon: icon,
        fill: dark ? const Color(0xFF7C2D12) : AppColors.paleBrick,
        ink: dark ? const Color(0xFFFDBA74) : AppColors.brick,
      ),
  };
}

void _startCategory(
  BuildContext context,
  WidgetRef ref,
  QuizCategory category,
  List<Question> questions,
  ProgressData progress,
  bool pro,
) {
  if (questions.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.tr('emptyCategoryBody'))));
    return;
  }
  ref.read(progressProvider.notifier).setLastCategory(category.id);
  context.push(
    '/quiz',
    extra: QuizConfig(
      title: context.cat(category.id, category.title),
      questions: FreeTier.openQuestions(questions, progress: progress, pro: pro)
        ..shuffle(),
      mode: QuizMode.practice,
      categoryId: category.id,
    ),
  );
}

String _counts(BuildContext context, bool pro, int open, int total, int answered) {
  if (pro) return context.tr('allOpenPro');
  final base =
      '${context.tr('freeOfTotal', {'free': '$open', 'total': '$total'})} · '
      '${context.tr('lockedCount', {'n': '${total - open}'})}';
  return answered > 0
      ? '$base · ${context.tr('doneN', {'n': '$answered'})}'
      : base;
}

/// One skill station. Shape alternates along the route and each skill
/// carries its own painted motif, so stations are not copies.
class _SkillStation extends ConsumerWidget {
  const _SkillStation({required this.category, required this.index});
  final QuizCategory category;
  final int index;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final questions =
        ref.watch(categoryQuestionsProvider(category.id)).value ?? const [];
    final progress = ref.watch(progressProvider);
    final pro = ref.watch(billingProvider).pro;
    final open = FreeTier.openCount(
      total: questions.length,
      categoryId: category.id,
      progress: progress,
      pro: pro,
    );
    final answered =
        questions.where((q) => progress.attempts.containsKey(q.id)).length;
    final style = _skillStyle(context, category.id, category.icon, index);
    final onDark = category.id == 'speaking';
    final textColor = onDark ? Colors.white : null;
    final radius = index.isEven
        ? const BorderRadius.only(
            topLeft: Radius.circular(34),
            topRight: Radius.circular(12),
            bottomLeft: Radius.circular(12),
            bottomRight: Radius.circular(34),
          )
        : const BorderRadius.only(
            topLeft: Radius.circular(12),
            topRight: Radius.circular(34),
            bottomLeft: Radius.circular(34),
            bottomRight: Radius.circular(12),
          );
    return Padding(
      padding: EdgeInsetsDirectional.only(start: index.isOdd ? 26 : 0, end: index.isEven ? 26 : 0),
      child: Material(
        color: style.fill,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(
            color: Theme.of(context).colorScheme.outlineVariant,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () =>
              _startCategory(context, ref, category, questions, progress, pro),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
            child: Row(
              children: [
                Column(
                  children: [
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: style.ink.withValues(alpha: onDark ? 0.25 : 0.14),
                      child: Icon(style.icon, color: style.ink, size: 26),
                    ),
                    const SizedBox(height: 6),
                    Text('${index + 1}',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, color: style.ink)),
                  ],
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.cat(category.id, category.title),
                        style: Theme.of(context)
                            .textTheme
                            .titleLarge
                            ?.copyWith(color: textColor),
                      ),
                      Text(
                        context.tr('catSub_${category.id}'),
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(color: textColor),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _counts(context, pro, open, questions.length, answered),
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(
                                color: textColor, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                Column(
                  children: [
                    SkillMotifArt(motif: style.motif, color: style.ink),
                    Icon(Icons.arrow_forward, color: style.ink),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BaseCard extends ConsumerWidget {
  const _BaseCard({required this.category, required this.index});
  final QuizCategory category;
  final int index;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final questions =
        ref.watch(categoryQuestionsProvider(category.id)).value ?? const [];
    final progress = ref.watch(progressProvider);
    final pro = ref.watch(billingProvider).pro;
    final open = FreeTier.openCount(
      total: questions.length,
      categoryId: category.id,
      progress: progress,
      pro: pro,
    );
    final answered =
        questions.where((q) => progress.attempts.containsKey(q.id)).length;
    final style = _skillStyle(context, category.id, category.icon, index);
    return Material(
      color: style.fill,
      shape: RoundedRectangleBorder(
        borderRadius: index == 0
            ? const BorderRadius.only(
                topLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
                topRight: Radius.circular(10),
                bottomLeft: Radius.circular(10),
              )
            : const BorderRadius.only(
                topRight: Radius.circular(30),
                bottomLeft: Radius.circular(30),
                topLeft: Radius.circular(10),
                bottomRight: Radius.circular(10),
              ),
        side: BorderSide(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () =>
            _startCategory(context, ref, category, questions, progress, pro),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SkillMotifArt(motif: style.motif, color: style.ink),
              const SizedBox(height: 8),
              Text(context.cat(category.id, category.title),
                  style: Theme.of(context).textTheme.titleMedium),
              Text(context.tr('catSub_${category.id}'),
                  style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: 6),
              Text(
                _counts(context, pro, open, questions.length, answered),
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Boarding-pass style ticket: daily question, mock exam, missed queue.
class _DailyTicket extends ConsumerWidget {
  const _DailyTicket({required this.all, required this.progress, required this.pro});
  final List<Question> all;
  final ProgressData progress;
  final bool pro;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    Widget stub(IconData icon, String label, VoidCallback onTap) {
      return Expanded(
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
            child: Column(
              children: [
                Icon(icon, color: AppColors.brick, size: 28),
                const SizedBox(height: 6),
                Text(label,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.labelLarge),
              ],
            ),
          ),
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Row(
              children: [
                const Icon(Icons.flight_takeoff, color: AppColors.ocean),
                const SizedBox(width: 8),
                Text(context.tr('dailyTicket'),
                    style: theme.textTheme.titleMedium),
              ],
            ),
          ),
          Row(
            children: [
              stub(Icons.wb_sunny_outlined, context.tr('homeQuickDaily'), () {
                final open = FreeTier.openAcross(
                  FreeTier.groupByCategory(all),
                  progress: progress,
                  pro: pro,
                );
                if (open.isEmpty) return;
                final now = DateTime.now();
                final day = DateTime(now.year, now.month, now.day)
                        .millisecondsSinceEpoch ~/
                    86400000;
                final q = open[(day * 7919) % open.length];
                context.push('/quiz',
                    extra: QuizConfig(
                      title: context.tr('homeQuickDaily'),
                      questions: [q],
                      mode: QuizMode.practice,
                      categoryId: 'daily',
                    ));
              }),
              _perforation(theme),
              stub(Icons.timer_outlined, context.tr('homeQuickExam'),
                  () => context.push('/exam')),
              _perforation(theme),
              stub(Icons.replay_outlined, context.tr('homeQuickMissed'),
                  () => context.push('/review')),
            ],
          ),
        ],
      ),
    );
  }

  Widget _perforation(ThemeData theme) {
    return Column(
      children: [
        for (var i = 0; i < 6; i++)
          Container(
            width: 2,
            height: 7,
            margin: const EdgeInsets.symmetric(vertical: 2),
            color: theme.colorScheme.outlineVariant,
          ),
      ],
    );
  }
}

class _BandCard extends StatelessWidget {
  const _BandCard({required this.progress, required this.total});
  final ProgressData progress;
  final int total;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    String estimate;
    double fraction;
    if (progress.answeredCount < 20 || total == 0) {
      estimate = context.tr('homePassChanceNeed');
      fraction = total == 0 ? 0 : progress.answeredCount / total;
    } else {
      final acc = progress.accuracy;
      final p = 1 / (1 + math.exp(-(acc - AppConfig.passScore) * 12));
      final coverage = math.min(1.0, progress.answeredCount / (total * 0.5));
      final pct = math.min(99, (p * coverage * 100).round());
      estimate = '${context.tr('homePassChance')}: $pct%';
      fraction = pct / 100;
    }
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(28),
        onTap: () => context.push('/band'),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              BandRings(fraction: fraction, label: 'Band', size: 92),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(context.tr('bandEntryTitle'),
                        style: theme.textTheme.titleMedium),
                    Text(context.tr('bandEntrySub'),
                        style: theme.textTheme.bodyMedium),
                    const SizedBox(height: 6),
                    Text(estimate,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
