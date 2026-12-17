import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/access/free_tier.dart';
import '../../core/ads/native_ad_tile.dart';
import '../../core/ads/rewarded_unlock_button.dart';
import '../../core/billing/billing.dart';
import '../paywall/paywall_page.dart';
import '../../core/data/question_repository.dart';
import '../../core/l10n/strings.dart';
import '../../core/models/question.dart';
import '../../core/state/app_state.dart';
import '../../core/config/app_config.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/language_journey_art.dart';
import '../quiz/session.dart';

/// Category list with per-category mode choice (all / unseen / missed).
class PracticePage extends ConsumerWidget {
  const PracticePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cats = ref.watch(categoriesProvider).value ?? const <QuizCategory>[];
    return Scaffold(
      appBar: AppBar(title: Text(context.tr('practiceTitle'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const RouteLine(stops: 6),
          const _SmartModes(),
          const NativeAdTile(),
          const SizedBox(height: 8),
          for (final c in cats) _PracticeTile(category: c),
        ],
      ),
    );
  }
}

class _PracticeTile extends ConsumerWidget {
  const _PracticeTile({required this.category});
  final QuizCategory category;

  void _start(
    BuildContext context,
    WidgetRef ref,
    List<Question> pool,
    String suffix,
  ) {
    if (pool.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.tr('emptyCategoryBody'))));
      return;
    }
    ref.read(progressProvider.notifier).setLastCategory(category.id);
    context.push(
      '/quiz',
      extra: QuizConfig(
        title:
            '${context.cat(category.id, context.cat(category.id, category.title))}$suffix',
        questions: List.of(pool)..shuffle(),
        mode: QuizMode.practice,
        categoryId: category.id,
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final questions =
        ref.watch(categoryQuestionsProvider(category.id)).value ?? const [];
    final progress = ref.watch(progressProvider);
    if (questions.isEmpty) {
      return Card(
        child: ListTile(
          title: Text(context.cat(category.id, category.title)),
          subtitle: Text(context.tr('comingSoon')),
          enabled: false,
        ),
      );
    }
    final pro = ref.watch(billingProvider).pro;
    final openPool =
        FreeTier.openQuestions(questions, progress: progress, pro: pro);
    final open = openPool.length;
    final unseen = openPool
        .where((q) => !progress.attempts.containsKey(q.id))
        .toList();
    final missed = openPool
        .where((q) => progress.missed.contains(q.id))
        .toList();
    final answered =
        questions.where((q) => progress.attempts.containsKey(q.id)).length;

    final motif = switch (category.id) {
      'listening' => SkillMotif.waves,
      'reading' => SkillMotif.passage,
      'writing' => SkillMotif.writing,
      'speaking' => SkillMotif.speech,
      'vocabulary' => SkillMotif.words,
      _ => SkillMotif.grammar,
    };
    return Card(
      child: ExpansionTile(
        leading: SkillMotifArt(
          motif: motif,
          color: category.id == 'writing' || category.id == 'grammar'
              ? AppColors.brick
              : AppColors.ocean,
        ),
        title: Text(context.cat(category.id, category.title),
            style: Theme.of(context).textTheme.titleMedium),
        subtitle: Text(
          pro
              ? context.tr('allOpenPro')
              : '${context.tr('freeOfTotal', {
                      'free': '$open',
                      'total': '${questions.length}'
                    })}  ·  ${context.tr('lockedCount', {
                      'n': '${questions.length - open}'
                    })}',
        ),
        childrenPadding: const EdgeInsets.only(left: 16, right: 16, bottom: 12),
        children: [
          Row(
            children: [
              Expanded(
                child: LinearProgressIndicator(
                  value: questions.isEmpty ? 0 : answered / questions.length,
                  minHeight: 6,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              FilledButton.tonal(
                onPressed: () => _start(context, ref, openPool, ''),
                child: Text(context.tr('practiceAll')),
              ),
              OutlinedButton(
                onPressed: unseen.isEmpty
                    ? null
                    : () => _start(
                        context,
                        ref,
                        unseen,
                        ' · ${context.tr('suffixNew')}',
                      ),
                child: Text(
                  '${context.tr('practiceUnseen')} (${unseen.length})',
                ),
              ),
              OutlinedButton(
                onPressed: missed.isEmpty
                    ? null
                    : () => _start(
                        context,
                        ref,
                        missed,
                        ' · ${context.tr('suffixMissed')}',
                      ),
                child: Text(
                  '${context.tr('practiceMissed')} (${missed.length})',
                ),
              ),
            ],
          ),
          if (!pro && open < questions.length) ...[
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                RewardedUnlockButton(
                  categoryId: category.id,
                  total: questions.length,
                  open: open,
                ),
                OutlinedButton.icon(
                  icon: const Icon(Icons.lock_open_outlined),
                  label: Text(context.tr('unlockAllPro')),
                  onPressed: () => context.push('/paywall',
                      extra: const PaywallArgs(source: PaywallSource.limit)),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// Cross-category study modes: random, hard, saved, diagnostic.
class _SmartModes extends ConsumerWidget {
  const _SmartModes();

  void _go(
    BuildContext context,
    String title,
    List<Question> pool, {
    QuizMode mode = QuizMode.practice,
    int? timeLimitSec,
    String categoryId = 'mixed',
    bool proOnly = false,
  }) {
    if (pool.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(context.tr('smartEmpty'))));
      return;
    }
    context.push(
      '/quiz',
      extra: QuizConfig(
        title: title,
        questions: pool,
        mode: mode,
        categoryId: categoryId,
        timeLimitSec: timeLimitSec,
        proOnly: proOnly,
      ),
    );
  }

  List<Question> _take(List<Question> pool, int n) {
    final copy = List<Question>.of(pool)..shuffle();
    return copy.take(n).toList();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref.watch(progressProvider);
    final all = FreeTier.openAcross(
      FreeTier.groupByCategory(
          ref.watch(allQuestionsProvider).value ?? const <Question>[]),
      progress: progress,
      pro: ref.watch(billingProvider).pro,
    );

    List<Question> hard() {
      final scored = <Question>[
        for (final q in all)
          if ((progress.attempts[q.id] ?? 0) > 0 &&
              (progress.correct[q.id] ?? 0) / progress.attempts[q.id]! < 0.7)
            q,
      ];
      scored.sort((a, b) {
        final ra = (progress.correct[a.id] ?? 0) / progress.attempts[a.id]!;
        final rb = (progress.correct[b.id] ?? 0) / progress.attempts[b.id]!;
        return ra.compareTo(rb);
      });
      return scored.take(20).toList()..shuffle();
    }

    // Challenge: 20 timed questions from the user's weak spots (missed or
    // under 70% accuracy), padded with unseen questions.
    List<Question> challenge() {
      final weak = <Question>[
        for (final q in all)
          if (progress.missed.contains(q.id) ||
              ((progress.attempts[q.id] ?? 0) > 0 &&
                  (progress.correct[q.id] ?? 0) / progress.attempts[q.id]! <
                      0.7))
            q,
      ]..shuffle();
      final out = weak.take(20).toList();
      if (out.length < 20) {
        final unseen = [
          for (final q in all)
            if ((progress.attempts[q.id] ?? 0) == 0) q,
        ]..shuffle();
        out.addAll(unseen.take(20 - out.length));
      }
      return out..shuffle();
    }

    final badge =
        progress.exams
            .where(
              (e) =>
                  e.categoryId == 'challenge' &&
                  e.total > 0 &&
                  e.correct / e.total >= 0.9,
            )
            .length >=
        2;

    Widget tile(IconData icon, String title, String sub, VoidCallback onTap) {
      return SizedBox(
        width: 168,
        child: Card(
          child: InkWell(
            borderRadius: BorderRadius.circular(24),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(icon, color: AppColors.brick, size: 30),
                  const SizedBox(height: 8),
                  Text(title,
                      style: Theme.of(context).textTheme.titleSmall),
                  const SizedBox(height: 4),
                  Text(sub, style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.tr('smartModes'),
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
        tile(
          Icons.shuffle,
          context.tr('smartRandom'),
          context.tr('smartRandomSub'),
          () => _go(context, context.tr('smartRandom'), _take(all, 20)),
        ),
        const SizedBox(width: 10),
        tile(
          Icons.whatshot_outlined,
          context.tr('smartHard'),
          context.tr('smartHardSub'),
          () => _go(context, context.tr('smartHard'), hard()),
        ),
        const SizedBox(width: 10),
        tile(
          Icons.bookmark_outline,
          context.tr('smartSaved'),
          context.tr('smartSavedSub'),
          () => _go(
            context,
            context.tr('smartSaved'),
            (all.where((q) => progress.bookmarks.contains(q.id)).toList()
              ..shuffle()),
          ),
        ),
        const SizedBox(width: 10),
        tile(
          badge ? Icons.military_tech : Icons.bolt_outlined,
          context.tr('smartChallenge'),
          context.tr(badge ? 'smartChallengeBadge' : 'smartChallengeSub'),
          () => _go(
            context,
            context.tr('smartChallenge'),
            challenge(),
            mode: QuizMode.exam,
            categoryId: 'challenge',
            timeLimitSec: 20 * AppConfig.examTimePerQuestionSec,
          ),
        ),
        const SizedBox(width: 10),
        tile(
          Icons.fact_check_outlined,
          context.tr('smartDiagnostic'),
          context.tr('smartDiagnosticSub'),
          () => _go(
            context,
            context.tr('smartDiagnostic'),
            _take(all, 30),
            mode: QuizMode.exam,
            timeLimitSec: 30 * AppConfig.examTimePerQuestionSec,
          ),
        ),
            ],
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
