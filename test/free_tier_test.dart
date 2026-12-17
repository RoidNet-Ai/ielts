import 'package:flutter_test/flutter_test.dart';
import 'package:ielts/core/access/free_tier.dart';
import 'package:ielts/core/state/app_state.dart';

void main() {
  test('free tier is 35% per section, capped at 100', () {
    expect(FreeTier.freeCount(60), 21);
    expect(FreeTier.freeCount(120), 42); // current bank: 120 per section
    expect(FreeTier.freeCount(100), 35);
    expect(FreeTier.freeCount(1000), 100);
    expect(FreeTier.freeCount(0), 0);
  });

  test('rewarded unlock adds 10, pro opens all, never over total', () {
    const progress = ProgressData(rewardedUnlocks: {'vocabulary': 10});
    expect(
      FreeTier.openCount(
          total: 60,
          categoryId: 'vocabulary',
          progress: progress,
          pro: false),
      31,
    );
    expect(
      FreeTier.openCount(
          total: 60,
          categoryId: 'reading',
          progress: progress,
          pro: false),
      21,
    );
    expect(
      FreeTier.openCount(
          total: 60,
          categoryId: 'vocabulary',
          progress: progress,
          pro: true),
      60,
    );
    const many = ProgressData(rewardedUnlocks: {'vocabulary': 100});
    expect(
      FreeTier.openCount(
          total: 60, categoryId: 'vocabulary', progress: many, pro: false),
      60,
    );
  });
}
