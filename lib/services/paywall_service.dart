import 'package:purchases_flutter/purchases_flutter.dart';

/// Paywall / RevenueCat — prosty wrapper
class PaywallService {
  Future<void> init(String apiKey) async {
    await Purchases.configure(PurchasesConfiguration(apiKey));
  }

  Future<bool> isPro() async {
    final info = await Purchases.getCustomerInfo();
    return info.entitlements.active.containsKey('pro');
  }

  Future<Offerings> getOfferings() => Purchases.getOfferings();

  Future<CustomerInfo> purchasePackage(Package p) => Purchases.purchasePackage(p);
}
