import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../billing/billing.dart';
import '../config/app_config.dart';
import '../l10n/strings.dart';
import '../state/app_state.dart';
import 'rewarded_ad.dart';

/// Visible rewarded entry: watch a video, open +10 questions in one
/// section. Shown before the free quota is exhausted (home, practice
/// and category tiles), never to Pro users, and collapses when the
/// section is already fully open.
class RewardedUnlockButton extends ConsumerStatefulWidget {
  const RewardedUnlockButton({
    super.key,
    required this.categoryId,
    required this.total,
    required this.open,
    this.compact = false,
  });

  final String categoryId;
  final int total;
  final int open;
  final bool compact;

  @override
  ConsumerState<RewardedUnlockButton> createState() =>
      _RewardedUnlockButtonState();
}

class _RewardedUnlockButtonState extends ConsumerState<RewardedUnlockButton> {
  bool _busy = false;

  Future<void> _watch() async {
    if (_busy) return;
    setState(() => _busy = true);
    final earned = await ref.read(rewardedAdRunnerProvider)();
    if (!mounted) return;
    setState(() => _busy = false);
    if (earned) {
      await ref
          .read(progressProvider.notifier)
          .addRewardedUnlock(
              widget.categoryId, AppConfig.rewardedUnlockCount);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.tr('rewardedThanks'))),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.tr('rewardedFailed'))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (ref.watch(billingProvider).pro) return const SizedBox.shrink();
    if (widget.open >= widget.total) return const SizedBox.shrink();
    final label = context.tr(
        widget.compact ? 'watchAdUnlock' : 'watchAdUnlockCat');
    return FilledButton.tonalIcon(
      onPressed: _busy ? null : _watch,
      icon: _busy
          ? const SizedBox(
              width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
          : const Icon(Icons.play_circle_outline),
      label: Text(label),
    );
  }
}
