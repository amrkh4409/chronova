import 'dart:async';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:chronova/features/subscription/domain/entities/subscription_entity.dart';
import 'package:uuid/uuid.dart';

/// Data source for Google Play Billing operations
class GooglePlayBillingDataSource {
  final InAppPurchase _inAppPurchase = InAppPurchase.instance;
  late StreamSubscription<List<PurchaseDetails>> _subscription;
  final StreamController<PurchaseDetails> _purchaseController =
      StreamController<PurchaseDetails>.broadcast();

  // Product IDs - should match Google Play Console configuration
  static const String monthlyPremiumProductId = 'monthly_premium';
  
  // Available product IDs
  static const Set<String> productIds = {monthlyPremiumProductId};

  bool _isInitialized = false;
  List<ProductDetails> _products = [];

  /// Initialize the billing client
  Future<void> initialize() async {
    if (_isInitialized) return;

    // Check if billing is available
    final bool available = await _inAppPurchase.isAvailable();
    if (!available) {
      throw Exception('Google Play Billing is not available on this device');
    }

    // Listen to purchase updates
    _subscription = _inAppPurchase.purchaseStream.listen(
      _onPurchaseUpdate,
      onDone: () => _purchaseController.close(),
      onError: (error) {
        print('❌ Purchase stream error: $error');
        _purchaseController.addError(error);
      },
    );

    // Load available products
    await _loadProducts();

    _isInitialized = true;
    print('✅ Google Play Billing initialized');
  }

  /// Load available subscription products
  Future<void> _loadProducts() async {
    final ProductDetailsResponse response =
        await _inAppPurchase.queryProductDetails(productIds);

    if (response.error != null) {
      throw Exception('Failed to load products: ${response.error!.message}');
    }

    if (response.productDetails.isEmpty) {
      print('⚠️ No products found. Make sure products are configured in Google Play Console');
    }

    _products = response.productDetails;
    print('✅ Loaded ${_products.length} products');
  }

  /// Get available products
  List<ProductDetails> getProducts() {
    return _products;
  }

  /// Get a specific product by ID
  ProductDetails? getProduct(String productId) {
    try {
      return _products.firstWhere((p) => p.id == productId);
    } catch (e) {
      return null;
    }
  }

  /// Purchase a subscription
  Future<void> purchaseSubscription(String productId) async {
    final product = getProduct(productId);
    if (product == null) {
      throw Exception('Product not found: $productId');
    }

    final PurchaseParam purchaseParam = PurchaseParam(productDetails: product);
    
    try {
      final bool success = await _inAppPurchase.buyNonConsumable(
        purchaseParam: purchaseParam,
      );

      if (!success) {
        throw Exception('Failed to initiate purchase');
      }

      print('✅ Purchase initiated for $productId');
    } catch (e) {
      print('❌ Purchase failed: $e');
      rethrow;
    }
  }

  /// Restore previous purchases
  Future<List<PurchaseDetails>> restorePurchases() async {
    try {
      await _inAppPurchase.restorePurchases();
      print('✅ Restore purchases initiated');
      // The restored purchases will come through the purchase stream
      return [];
    } catch (e) {
      print('❌ Restore purchases failed: $e');
      rethrow;
    }
  }

  /// Get past purchases (for verification)
  /// Note: Google Play Billing doesn't provide a direct query for past purchases
  /// Purchases are received through the purchase stream during restore
  Future<List<PurchaseDetails>> getPastPurchases() async {
    // This will trigger the purchase stream to emit restored purchases
    await restorePurchases();
    // Return empty list as purchases come through the stream
    return [];
  }

  /// Handle purchase updates from the stream
  void _onPurchaseUpdate(List<PurchaseDetails> purchaseDetailsList) {
    for (final PurchaseDetails purchaseDetails in purchaseDetailsList) {
      print('📦 Purchase update: ${purchaseDetails.status}');

      if (purchaseDetails.status == PurchaseStatus.pending) {
        print('⏳ Purchase pending...');
      } else if (purchaseDetails.status == PurchaseStatus.error) {
        print('❌ Purchase error: ${purchaseDetails.error}');
        _purchaseController.addError(
          purchaseDetails.error ?? Exception('Unknown purchase error'),
        );
      } else if (purchaseDetails.status == PurchaseStatus.purchased ||
          purchaseDetails.status == PurchaseStatus.restored) {
        print('✅ Purchase successful: ${purchaseDetails.productID}');
        _purchaseController.add(purchaseDetails);
      }

      // Complete the purchase (acknowledge it)
      if (purchaseDetails.pendingCompletePurchase) {
        _inAppPurchase.completePurchase(purchaseDetails);
      }
    }
  }



  // ... (inside class)

  /// Convert PurchaseDetails to SubscriptionEntity
  SubscriptionEntity purchaseToSubscription(
    PurchaseDetails purchase,
    String userId,
  ) {
    // Calculate expiry time (30 days for monthly subscription)
    final purchaseTime = purchase.transactionDate != null
        ? DateTime.fromMillisecondsSinceEpoch(
            int.parse(purchase.transactionDate!))
        : DateTime.now();
    final expiryTime = purchaseTime.add(const Duration(days: 30));

    return SubscriptionEntity(
      // Generate a new UUID for the database primary key
      id: const Uuid().v4(),
      userId: userId,
      productId: purchase.productID,
      purchaseToken: purchase.verificationData.serverVerificationData,
      // Store the Google Play Order ID in the orderId field
      orderId: purchase.purchaseID,
      purchaseTime: purchaseTime,
      expiryTime: expiryTime,
      autoRenewing: true,
      isActive: true,
      platform: 'android',
    );
  }

  /// Stream of purchase updates
  Stream<PurchaseDetails> get purchaseStream => _purchaseController.stream;

  /// Dispose resources
  void dispose() {
    _subscription.cancel();
    _purchaseController.close();
  }
}
