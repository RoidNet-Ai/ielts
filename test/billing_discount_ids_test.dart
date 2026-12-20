// Guard: Apple discount products use the clean replacement ids.
// The original Apple records com.roidnet.ielts.pro_yearly_discount
// and com.roidnet.ielts.pro_lifetime_discount are burned V1-only
// CREATED records (cannot be completed, deleted, or recreated), so
// the iOS path must never reference them. Google Play keeps its
// pro_yearly_discount / pro_lifetime_discount ids unchanged.
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ielts/core/billing/billing.dart';

void main() {
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  test('iOS discount ids are the clean offer ids, never the burned ones', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    expect(BillingConfig.yearlyDiscountIos, 'pro_yearly_offer');
    expect(BillingConfig.lifetimeDiscountIos, 'pro_lifetime_offer');
    expect(BillingConfig.yearlyDiscountIds, ['pro_yearly_offer']);
    expect(BillingConfig.lifetimeDiscountIds, ['pro_lifetime_offer']);
    expect(BillingConfig.allProducts, contains('pro_yearly_offer'));
    expect(BillingConfig.allProducts, contains('pro_lifetime_offer'));
    expect(BillingConfig.allProducts, isNot(contains('pro_yearly_discount')));
    expect(
        BillingConfig.allProducts, isNot(contains('pro_lifetime_discount')));
  });

  test('Android discount ids stay the Play discount ids', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    expect(BillingConfig.yearlyDiscountIds, ['pro_yearly_discount']);
    expect(BillingConfig.lifetimeDiscountIds, ['pro_lifetime_discount']);
    expect(BillingConfig.allProducts, contains('pro_yearly_discount'));
    expect(BillingConfig.allProducts, contains('pro_lifetime_discount'));
    expect(BillingConfig.allProducts, isNot(contains('pro_yearly_offer')));
    expect(BillingConfig.allProducts, isNot(contains('pro_lifetime_offer')));
  });
}
