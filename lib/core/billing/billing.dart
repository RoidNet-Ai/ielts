import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

import '../state/app_state.dart';

/// RevenueCat public SDK keys are passed at build time, for example
/// `--dart-define=RC_ANDROID_KEY=goog_xxx --dart-define=RC_IOS_KEY=appl_xxx`.
/// Gating is fail-closed (owner rule): without a key, or when RevenueCat
/// fails, the free tier stays open and paid content stays locked. A
/// cached Pro entitlement still unlocks everything.
class BillingConfig {
  BillingConfig._();

  static const String androidKey = String.fromEnvironment('RC_ANDROID_KEY');
  static const String iosKey = String.fromEnvironment('RC_IOS_KEY');

  /// Entitlement identifier configured in RevenueCat.
  static const String entitlement = 'pro';

  /// Offering identifier of the discount offer shown when the first
  /// paywall is closed (yearly + lifetime discount products).
  static const String discountOffering = 'discount';

  static String get apiKey {
    if (kIsWeb) return '';
    return defaultTargetPlatform == TargetPlatform.iOS ? iosKey : androidKey;
  }

  /// Store product ids follow com.roidnet.ielts.`<product>`. Matching is done
  /// with "contains" because Google appends the base plan to subscription ids.
  static const String weekly = 'pro_weekly';
  static const String monthly = 'pro_monthly';
  static const String yearly = 'pro_yearly';
  static const String lifetime = 'pro_lifetime';

  /// Canonical discount kinds (UI keys). These are also the Google
  /// Play product ids, which stay unchanged.
  static const String yearlyDiscount = 'pro_yearly_discount';
  static const String lifetimeDiscount = 'pro_lifetime_discount';

  /// Apple discount product ids. The original Apple records
  /// (com.roidnet.ielts.pro_yearly_discount and
  /// com.roidnet.ielts.pro_lifetime_discount) are burned V1-only
  /// CREATED records that cannot be completed or deleted, so iOS
  /// uses these clean replacement ids. Never point iOS back at the
  /// burned ids.
  static const String yearlyDiscountIos = 'pro_yearly_offer';
  static const String lifetimeDiscountIos = 'pro_lifetime_offer';

  /// Store ids that map to the yearly discount kind on this platform.
  static List<String> get yearlyDiscountIds =>
      defaultTargetPlatform == TargetPlatform.iOS
          ? const [yearlyDiscountIos]
          : const [yearlyDiscount];

  /// Store ids that map to the lifetime discount kind on this platform.
  static List<String> get lifetimeDiscountIds =>
      defaultTargetPlatform == TargetPlatform.iOS
          ? const [lifetimeDiscountIos]
          : const [lifetimeDiscount];

  static List<String> get allProducts => [
        weekly,
        monthly,
        yearly,
        ...yearlyDiscountIds,
        lifetime,
        ...lifetimeDiscountIds,
      ];
}

class BillingState {
  const BillingState({
    this.configured = false,
    this.pro = false,
    this.current,
    this.discount,
    this.loading = false,
    this.error,
  });

  final bool configured;
  final bool pro;
  final Offering? current;
  final Offering? discount;
  final bool loading;
  final String? error;

  /// True when free-tier limits and paywalls apply. Fail-closed: an
  /// unconfigured or failed billing setup still gates paid content.
  bool get gating => !pro;

  BillingState copyWith({
    bool? configured,
    bool? pro,
    Offering? current,
    Offering? discount,
    bool? loading,
    String? error,
    bool clearError = false,
  }) =>
      BillingState(
        configured: configured ?? this.configured,
        pro: pro ?? this.pro,
        current: current ?? this.current,
        discount: discount ?? this.discount,
        loading: loading ?? this.loading,
        error: clearError ? null : (error ?? this.error),
      );
}

class BillingNotifier extends Notifier<BillingState> {
  static const _proKey = 'pro_cached';

  @override
  BillingState build() {
    final prefs = ref.watch(prefsProvider);
    Future.microtask(_init);
    return BillingState(pro: prefs.getBool(_proKey) ?? false);
  }

  Future<void> _init() async {
    final key = BillingConfig.apiKey;
    if (key.isEmpty) return;
    try {
      await Purchases.configure(PurchasesConfiguration(key));
      state = state.copyWith(configured: true);
      Purchases.addCustomerInfoUpdateListener(_apply);
      _apply(await Purchases.getCustomerInfo());
      await refreshOfferings();
    } catch (_) {
      state = state.copyWith(error: 'init');
    }
  }

  /// Subscriptions and lifetime are decided by the "pro" entitlement, which
  /// RevenueCat expires for auto-renewing subscriptions.
  void _apply(CustomerInfo info) {
    final pro = info.entitlements.active.containsKey(BillingConfig.entitlement);
    ref.read(prefsProvider).setBool(_proKey, pro);
    state = state.copyWith(pro: pro);
  }

  Future<void> refreshOfferings() async {
    if (!state.configured) return;
    state = state.copyWith(loading: true, clearError: true);
    try {
      final offerings = await Purchases.getOfferings();
      debugPrint(
          'Billing: current=${offerings.current?.availablePackages.length ?? 0} '
          'discount=${offerings.all[BillingConfig.discountOffering]?.availablePackages.length ?? 0}');
      state = state.copyWith(
        current: offerings.current,
        discount: offerings.all[BillingConfig.discountOffering],
        loading: false,
      );
    } catch (_) {
      state = state.copyWith(loading: false, error: 'offerings');
    }
  }

  /// Returns true when the purchase unlocked pro.
  Future<bool> buy(Package package) async {
    state = state.copyWith(loading: true, clearError: true);
    try {
      final result = await Purchases.purchase(PurchaseParams.package(package));
      _apply(result.customerInfo);
      state = state.copyWith(loading: false);
      return state.pro;
    } on PlatformException catch (e) {
      final code = PurchasesErrorHelper.getErrorCode(e);
      state = state.copyWith(
        loading: false,
        error: code == PurchasesErrorCode.purchaseCancelledError
            ? null
            : 'purchase',
      );
      return false;
    }
  }

  Future<bool> restore() async {
    if (!state.configured) return false;
    state = state.copyWith(loading: true, clearError: true);
    try {
      _apply(await Purchases.restorePurchases());
      state = state.copyWith(loading: false);
      return state.pro;
    } on PlatformException {
      state = state.copyWith(loading: false, error: 'restore');
      return false;
    }
  }
}

final billingProvider =
    NotifierProvider<BillingNotifier, BillingState>(BillingNotifier.new);
