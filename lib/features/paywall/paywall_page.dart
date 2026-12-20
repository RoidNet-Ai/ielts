import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

import '../../core/billing/billing.dart';
import '../../core/l10n/strings.dart';
import '../../core/state/app_state.dart';
import '../../core/widgets/language_journey_art.dart';

/// Where the paywall was opened from. Only used to pick the headline.
enum PaywallSource { onboarding, limit, settings }

class PaywallArgs {
  const PaywallArgs({this.source = PaywallSource.settings, this.discount = false});
  final PaywallSource source;
  final bool discount;
}

class PaywallPage extends ConsumerStatefulWidget {
  const PaywallPage({super.key, required this.args});
  final PaywallArgs args;

  @override
  ConsumerState<PaywallPage> createState() => _PaywallPageState();
}

class _PaywallPageState extends ConsumerState<PaywallPage> {
  String? _selected;

  static const _order = [
    BillingConfig.weekly,
    BillingConfig.monthly,
    BillingConfig.yearly,
    BillingConfig.lifetime,
  ];

  static const _discountOrder = [
    BillingConfig.yearlyDiscount,
    BillingConfig.lifetimeDiscount,
  ];

  String? _kind(Package p) {
    final id = p.storeProduct.identifier;
    // Discount ids contain the base ids, so check them first. The
    // discount store ids differ per platform (Apple uses the clean
    // pro_yearly_offer / pro_lifetime_offer ids; Play keeps the
    // pro_yearly_discount / pro_lifetime_discount ids), and both map
    // to the canonical discount kinds used for titles and order.
    for (final storeId in BillingConfig.yearlyDiscountIds) {
      if (id.contains(storeId)) return BillingConfig.yearlyDiscount;
    }
    for (final storeId in BillingConfig.lifetimeDiscountIds) {
      if (id.contains(storeId)) return BillingConfig.lifetimeDiscount;
    }
    for (final k in _order) {
      if (id.contains(k)) return k;
    }
    return null;
  }

  Map<String, Package> _packages(Offering? o) {
    final out = <String, Package>{};
    if (o == null) return out;
    for (final p in o.availablePackages) {
      final k = _kind(p);
      if (k != null) out[k] = p;
    }
    return out;
  }

  String _defaultKind(Map<String, Package> pk) {
    final w = ref.read(progressProvider).testWindow;
    if ((w == 'soon' || w == 'month') && pk.containsKey(BillingConfig.monthly)) {
      return BillingConfig.monthly;
    }
    if (pk.containsKey(BillingConfig.yearly)) return BillingConfig.yearly;
    return pk.keys.isEmpty ? '' : pk.keys.first;
  }

  Future<void> _close() async {
    final progress = ref.read(progressProvider);
    final notifier = ref.read(progressProvider.notifier);
    // Owner rule: closing the first paywall immediately shows the
    // discount offer with real discount products/prices. Closing the
    // discount offer goes home. The discount is shown once.
    if (!widget.args.discount && !progress.welcomeShown) {
      await notifier.markPaywall(welcome: true);
      if (!mounted) return;
      context.pushReplacement('/paywall',
          extra: PaywallArgs(source: widget.args.source, discount: true));
      return;
    }
    if (mounted) context.go('/home');
  }

  String _perWeek(BuildContext context, Package p) {
    final sp = p.storeProduct;
    return context.tr('perWeek',
        {'price': '${sp.currencyCode} ${(sp.price / 52).toStringAsFixed(2)}'});
  }

  String _perMonth(BuildContext context, Package p) {
    final sp = p.storeProduct;
    return context.tr('perMonth',
        {'price': '${sp.currencyCode} ${(sp.price / 12).toStringAsFixed(2)}'});
  }

  @override
  Widget build(BuildContext context) {
    final billing = ref.watch(billingProvider);
    final offering = widget.args.discount ? billing.discount : billing.current;
    final pk = _packages(offering);
    final theme = Theme.of(context);
    if (billing.pro) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted && context.canPop()) context.pop();
      });
    }
    if (_selected == null || !pk.containsKey(_selected)) {
      _selected = _defaultKind(pk);
    }
    final sel = pk[_selected];
    final headline = widget.args.discount
        ? context.tr('discountTitle')
        : switch (widget.args.source) {
            PaywallSource.limit => context.tr('paywallLimitTitle'),
            _ => context.tr('paywallTitle'),
          };

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _close();
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            tooltip: context.tr('close'),
            icon: const Icon(Icons.close),
            onPressed: _close,
          ),
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            children: [
              const Center(child: SpeechGlobe(size: 150)),
              const RouteLine(stops: 4),
              const SizedBox(height: 8),
              if (widget.args.discount)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Chip(label: Text(context.tr('welcomeOffer'))),
                ),
              Text(headline, style: theme.textTheme.headlineSmall),
              const SizedBox(height: 6),
              Text(
                  context.tr(
                      widget.args.discount ? 'discountSub' : 'paywallSub'),
                  style: theme.textTheme.bodyMedium),
              const SizedBox(height: 16),
              for (final k in [
                'paywallB1',
                'paywallB2',
                'paywallB3',
                'paywallB4',
              ])
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      Icon(Icons.check_circle,
                          color: theme.colorScheme.primary, size: 20),
                      const SizedBox(width: 10),
                      Expanded(child: Text(context.tr(k))),
                    ],
                  ),
                ),
              const SizedBox(height: 16),
              if (pk.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: Center(
                    child: billing.loading
                        ? const CircularProgressIndicator()
                        : Column(
                            children: [
                              Text(context.tr('plansUnavailable'),
                                  textAlign: TextAlign.center),
                              const SizedBox(height: 8),
                              OutlinedButton(
                                onPressed: () => ref
                                    .read(billingProvider.notifier)
                                    .refreshOfferings(),
                                child: Text(context.tr('retry')),
                              ),
                            ],
                          ),
                  ),
                )
              else
                for (final k in widget.args.discount ? _discountOrder : _order)
                  if (pk.containsKey(k))
                    _PlanCard(
                      selected: _selected == k,
                      onTap: () => setState(() => _selected = k),
                      title: context.tr('plan_$k'),
                      price: pk[k]!.storeProduct.priceString,
                      note: switch (k) {
                        BillingConfig.yearly ||
                        BillingConfig.yearlyDiscount =>
                          '${_perWeek(context, pk[k]!)}  ·  ${_perMonth(context, pk[k]!)}',
                        BillingConfig.lifetime ||
                        BillingConfig.lifetimeDiscount =>
                          context.tr('planLifetimeNote'),
                        BillingConfig.weekly => context.tr('planRenewsWeekly'),
                        _ => context.tr('planRenewsMonthly'),
                      },
                      badge: k == BillingConfig.yearly ||
                              k == BillingConfig.yearlyDiscount
                          ? context.tr('planRecommended')
                          : null,
                    ),
              const SizedBox(height: 12),
              if (sel != null)
                FilledButton(
                  onPressed: billing.loading
                      ? null
                      : () async {
                          final ok =
                              await ref.read(billingProvider.notifier).buy(sel);
                          if (ok && context.mounted && context.canPop()) context.pop();
                        },
                  child: Text(
                    (_kind(sel) == BillingConfig.yearly ||
                                _kind(sel) == BillingConfig.yearlyDiscount) &&
                            sel.storeProduct.introductoryPrice != null
                        ? context.tr('ctaTrial')
                        : context.tr('ctaContinue'),
                  ),
                ),
              if (billing.error == 'purchase' || billing.error == 'restore')
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(context.tr('purchaseFailed'),
                      style: TextStyle(color: theme.colorScheme.error)),
                ),
              TextButton(
                onPressed: billing.loading
                    ? null
                    : () => ref.read(billingProvider.notifier).restore(),
                child: Text(context.tr('restorePurchases')),
              ),
              const SizedBox(height: 10),
              Text(context.tr('independentNote'),
                  style: theme.textTheme.bodySmall),
              const SizedBox(height: 6),
              Text(
                sel != null &&
                        _kind(sel) != BillingConfig.lifetime &&
                        _kind(sel) != BillingConfig.lifetimeDiscount
                    ? context.tr('legalSub')
                    : context.tr('legalOneOff'),
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  const _PlanCard({
    required this.selected,
    required this.onTap,
    required this.title,
    required this.price,
    required this.note,
    this.badge,
  });
  final bool selected;
  final VoidCallback onTap;
  final String title;
  final String price;
  final String note;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: selected ? cs.primaryContainer : cs.surfaceContainerHighest,
        shape: RoundedRectangleBorder(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(26),
            topRight: Radius.circular(10),
            bottomLeft: Radius.circular(10),
            bottomRight: Radius.circular(26),
          ),
          side: BorderSide(
              color: selected ? cs.primary : Colors.transparent, width: 2),
        ),
        child: InkWell(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(26),
            topRight: Radius.circular(10),
            bottomLeft: Radius.circular(10),
            bottomRight: Radius.circular(26),
          ),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Icon(selected ? Icons.radio_button_checked : Icons.radio_button_off,
                    color: cs.primary),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        Flexible(
                            child: Text(title,
                                style: Theme.of(context).textTheme.titleMedium)),
                        if (badge != null) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                                color: cs.primary,
                                borderRadius: BorderRadius.circular(8)),
                            child: Text(badge!,
                                style: TextStyle(
                                    color: cs.onPrimary,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ]),
                      const SizedBox(height: 2),
                      Text(note, style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),
                ),
                Text(price, style: Theme.of(context).textTheme.titleMedium),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
