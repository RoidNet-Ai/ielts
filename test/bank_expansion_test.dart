import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Guards the expanded bank: 720 original questions, 120 per section,
/// Arabic explanation for every question, no exact-duplicate question
/// text, and balanced answer slots per section.
void main() {
  test('bank is 720 questions, 120 per section, Arabic complete', () {
    final ar = jsonDecode(
        File('assets/questions/i18n/ar.json').readAsStringSync()) as Map;
    final tr = jsonDecode(
        File('assets/questions/i18n/tr.json').readAsStringSync()) as Map;
    var total = 0;
    final seenText = <String>{};
    for (final cat in [
      'vocabulary',
      'reading',
      'grammar',
      'listening',
      'writing',
      'speaking',
    ]) {
      final data = jsonDecode(
          File('assets/questions/$cat.json').readAsStringSync()) as Map;
      final qs = data['questions'] as List;
      expect(qs.length, 120, reason: '$cat should have 120 questions');
      final slots = <int, int>{};
      for (final raw in qs) {
        final q = raw as Map;
        total++;
        expect(ar.containsKey(q['id']), isTrue,
            reason: '${q['id']} missing Arabic explanation');
        final text = (q['q'] as String).trim().toLowerCase();
        expect(seenText.add(text), isTrue,
            reason: '${q['id']} duplicates another question text');
        slots[q['answer'] as int] = (slots[q['answer'] as int] ?? 0) + 1;
        expect((q['explanation'] as String).length, greaterThan(20),
            reason: '${q['id']} explanation too thin');
      }
      final maxSlot = slots.values.reduce((a, b) => a > b ? a : b);
      expect(maxSlot / qs.length, lessThanOrEqualTo(0.45),
          reason: '$cat answer slots skewed: $slots');
    }
    expect(total, 720);
    expect(ar.length, 720);
    expect(tr.length, greaterThanOrEqualTo(536));
  });
}
