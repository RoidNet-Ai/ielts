import '../config/app_config.dart';
import '../models/question.dart';
import '../state/app_state.dart';

/// Free-tier access, per section (owner rule): 35% of each section is
/// open, capped at 100 questions per section. A rewarded ad opens 10
/// more in that section (stored in [ProgressData.rewardedUnlocks]).
/// Pro opens everything. Access is by bank order, so the open set is
/// stable and the counts shown in the UI are exact.
class FreeTier {
  FreeTier._();

  static int freeCount(int total) {
    final byFraction = (total * AppConfig.freeFraction).floor();
    return byFraction > AppConfig.freeCapPerSection
        ? AppConfig.freeCapPerSection
        : byFraction;
  }

  /// How many questions of a section are open for this user.
  static int openCount({
    required int total,
    required String categoryId,
    required ProgressData progress,
    required bool pro,
  }) {
    if (pro) return total;
    final open = freeCount(total) + (progress.rewardedUnlocks[categoryId] ?? 0);
    return open > total ? total : open;
  }

  static bool isOpenIndex({
    required int index,
    required int total,
    required String categoryId,
    required ProgressData progress,
    required bool pro,
  }) =>
      index <
      openCount(
        total: total,
        categoryId: categoryId,
        progress: progress,
        pro: pro,
      );

  /// The open questions of one section, in bank order.
  static List<Question> openQuestions(
    List<Question> questions, {
    required ProgressData progress,
    required bool pro,
  }) {
    if (questions.isEmpty) return const [];
    final n = openCount(
      total: questions.length,
      categoryId: questions.first.categoryId,
      progress: progress,
      pro: pro,
    );
    return questions.take(n).toList();
  }

  /// Open questions across sections. [byCategory] maps category id to
  /// its bank-ordered questions.
  static List<Question> openAcross(
    Map<String, List<Question>> byCategory, {
    required ProgressData progress,
    required bool pro,
  }) {
    final out = <Question>[];
    for (final entry in byCategory.entries) {
      out.addAll(openQuestions(entry.value, progress: progress, pro: pro));
    }
    return out;
  }

  static Map<String, List<Question>> groupByCategory(List<Question> all) {
    final map = <String, List<Question>>{};
    for (final q in all) {
      map.putIfAbsent(q.categoryId, () => []).add(q);
    }
    return map;
  }
}
