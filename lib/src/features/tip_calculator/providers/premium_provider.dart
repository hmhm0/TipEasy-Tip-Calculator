import 'dart:async';
import 'package:flutter/foundation.dart'; // Added for debugPrint
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:tipeasy/src/shared/persistence/persistence_service.dart';
import 'package:tipeasy/src/features/tip_calculator/providers/tip_provider.dart';
import 'package:tipeasy/src/shared/constants.dart';

part 'premium_provider.g.dart';

@Riverpod(keepAlive: true)
class PremiumNotifier extends _$PremiumNotifier {
  late StreamSubscription<List<PurchaseDetails>> _subscription;

  @override
  bool build() {
    _init();
    ref.onDispose(() => _subscription.cancel());
    return false;
  }

  Future<void> _init() async {
    final service = await ref.read(prefsProvider.future);
    final persistence = PersistenceService(service);
    state = persistence.isPremium();

    final Stream<List<PurchaseDetails>> purchaseUpdated =
        InAppPurchase.instance.purchaseStream;

    _subscription = purchaseUpdated.listen(
      (purchaseDetailsList) {
        _handlePurchaseUpdates(purchaseDetailsList);
      },
      onDone: () {
        _subscription.cancel();
      },
      onError: (error) {
        // Handle BillingClient connection drops or stream errors gracefully
        debugPrint('Billing Stream Error: $error');
      },
    );
  }

  void _handlePurchaseUpdates(List<PurchaseDetails> purchases) {
    for (var purchase in purchases) {
      if (purchase.status == PurchaseStatus.error) {
        // Handle error
      } else if (purchase.status == PurchaseStatus.purchased ||
          purchase.status == PurchaseStatus.restored) {
        // CRITICAL: Only unlock if state is fully PURCHASED, not PENDING
        if (purchase.status == PurchaseStatus.purchased ||
            purchase.status == PurchaseStatus.restored) {
          _completePurchase();
        }

        if (purchase.pendingCompletePurchase) {
          InAppPurchase.instance.completePurchase(purchase);
        }
      }
    }
  }

  Future<void> purchaseRemoveAds() async {
    final bool available = await InAppPurchase.instance.isAvailable();
    if (!available) return;

    const Set<String> ids = {AppConstants.premiumProductId};
    final ProductDetailsResponse response = await InAppPurchase.instance
        .queryProductDetails(ids);

    if (response.productDetails.isNotEmpty) {
      final PurchaseParam purchaseParam = PurchaseParam(
        productDetails: response.productDetails.first,
      );
      await InAppPurchase.instance.buyNonConsumable(
        purchaseParam: purchaseParam,
      );
    }
  }

  Future<void> _completePurchase() async {
    final service = await ref.read(prefsProvider.future);
    final persistence = PersistenceService(service);
    await persistence.setPremium(true);
    state = true;
  }

  Future<void> restorePurchases() async {
    try {
      await InAppPurchase.instance.restorePurchases();
    } catch (e) {
      debugPrint('Restore failed: $e');
    }
  }
}
