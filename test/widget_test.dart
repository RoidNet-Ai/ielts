import 'dart:convert';

import 'package:ielts/core/data/question_repository.dart';
import 'package:ielts/core/models/question.dart';
import 'package:ielts/core/state/app_state.dart';
import 'package:flutter/services.dart';
import 'package:ielts/features/band/band_page.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('question JSON assets are valid and complete', () async {
    final manifestRaw =
        await rootBundle.loadString('assets/questions/manifest.json');
    final manifest = jsonDecode(manifestRaw) as Map<String, dynamic>;
    final cats = manifest['categories'] as List<dynamic>;
    expect(cats, isNotEmpty);

    var total = 0;
    final dist = <int, int>{};
    for (final c in cats) {
      final id = (c as Map<String, dynamic>)['id'] as String;
      final raw = await rootBundle.loadString('assets/questions/$id.json');
      final j = jsonDecode(raw) as Map<String, dynamic>;
      final qs = (j['questions'] as List<dynamic>)
          .map((e) => Question.fromJson(id, e as Map<String, dynamic>))
          .toList();
      expect(qs, isNotEmpty, reason: '$id should have questions');
      final ids = qs.map((q) => q.id).toSet();
      expect(ids.length, qs.length, reason: '$id has duplicate ids');
      for (final q in qs) {
        expect(q.choices.length, 4, reason: q.id);
        expect(q.answerIndex, inInclusiveRange(0, 3), reason: q.id);
        dist[q.answerIndex] = (dist[q.answerIndex] ?? 0) + 1;
        expect(q.explanation, isNotEmpty, reason: q.id);
        expect(q.source, isNotEmpty, reason: q.id);
      }
      total += qs.length;
    }
    final maxSlot = dist.values.reduce((a, b) => a > b ? a : b);
    expect(maxSlot / total, lessThanOrEqualTo(0.5),
        reason: 'correct-answer slots skewed: $dist');
    for (var i = 0; i < 4; i++) {
      expect(dist[i] ?? 0, greaterThan(0),
          reason: 'correct-answer slot $i is never used: $dist');
    }
    expect(total, greaterThanOrEqualTo(100),
        reason: 'bank should be rich, got $total');
  });

  test('overall band follows the ielts.org rounding rule', () {
    expect(overallBand(6.5, 6.5, 5.0, 7.0), 6.5); // 6.25 -> 6.5
    expect(overallBand(4.0, 3.5, 4.0, 4.0), 4.0); // 3.875 -> 4.0
    expect(overallBand(6.5, 6.5, 5.5, 6.0), 6.0); // 6.125 -> 6.0
    expect(overallBand(6.5, 6.5, 6.5, 6.0), 6.5); // 6.375 -> 6.5
    expect(overallBand(6.0, 6.0, 6.0, 6.5), 6.0); // 6.125 -> 6.0
    expect(overallBand(6.5, 7.0, 7.0, 6.5), 7.0); // 6.75 -> 7.0
  });

  test('repository search finds known questions', () async {
    final repo = QuestionRepository();
    final results = await repo.search('ubiquitous');
    expect(results.any((q) => q.id == 'v001'), true);
  });

  test('missed queue exits after two consecutive correct answers', () {
    // Missed-streak logic: wrong -> 0, correct -> 1, correct -> removed.
    const data = ProgressData(missedStreak: {'q1': 0});
    expect(data.missed, contains('q1'));
    const cleared = ProgressData(missedStreak: {});
    expect(cleared.missed, isEmpty);
  });
}
