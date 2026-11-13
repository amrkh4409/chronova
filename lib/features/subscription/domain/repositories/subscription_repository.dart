import 'package:chronova/features/subscription/domain/entities/subscription_entity.dart';

/// Abstract repository interface for subscription operations
abstract class ISubscriptionRepository {
  /// Initialize the billing client and load available products
  Future<void> initialize();

  /// Get the current active subscription for the user
  Future<SubscriptionEntity?> getActiveSubscription();

  /// Purchase a subscription with the given product ID
  Future<SubscriptionEntity> purchaseSubscription(String productId);

  /// Restore previous purchases from Google Play
  Future<List<SubscriptionEntity>> restorePurchases();

  /// Sync subscription data with Supabase backend
  Future<void> syncWithSupabase();

  /// Check if user has an active subscription
  Future<bool> hasActiveSubscription();

  /// Get subscription status from cache (offline support)
  Future<SubscriptionEntity?> getCachedSubscription();

  /// Cancel/deactivate a subscription
  Future<void> cancelSubscription(String subscriptionId);

  /// Listen to purchase updates
  Stream<SubscriptionEntity?> get purchaseUpdates;

  /// Dispose resources
  void dispose();
}
