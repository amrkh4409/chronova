import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chronova/features/subscription/domain/repositories/subscription_repository.dart';
import 'package:chronova/features/subscription/presentation/cubit/subscription_state.dart';

/// Cubit for managing subscription state
class SubscriptionCubit extends Cubit<SubscriptionState> {
  final ISubscriptionRepository _repository;

  SubscriptionCubit({required ISubscriptionRepository repository})
      : _repository = repository,
        super(const SubscriptionInitial()) {
    _listenToPurchaseUpdates();
  }

  /// Listen to purchase updates from repository
  void _listenToPurchaseUpdates() {
    _repository.purchaseUpdates.listen(
      (subscription) {
        if (subscription != null) {
          emit(SubscriptionPurchased(subscription));
          // Reload subscription after purchase
          loadSubscription();
        }
      },
      onError: (error) {
        emit(SubscriptionError('Purchase failed: $error'));
      },
    );
  }

  /// Initialize subscription system
  Future<void> initialize() async {
    try {
      emit(const SubscriptionLoading());
      await _repository.initialize();
      await loadSubscription();
    } catch (e) {
      emit(SubscriptionError('Failed to initialize: $e'));
    }
  }

  /// Load current subscription status
  Future<void> loadSubscription() async {
    try {
      emit(const SubscriptionLoading());

      // Get active subscription
      final subscription = await _repository.getActiveSubscription();
      final hasActive = subscription != null && subscription.isValid;

      emit(SubscriptionLoaded(
        subscription: subscription,
        hasActiveSubscription: hasActive,
      ));

      print('✅ Subscription loaded: ${hasActive ? "Active" : "None"}');
    } catch (e) {
      print('❌ Failed to load subscription: $e');
      
      // Try to load from cache
      try {
        final cachedSubscription = await _repository.getCachedSubscription();
        emit(SubscriptionLoaded(
          subscription: cachedSubscription,
          hasActiveSubscription: cachedSubscription?.isValid ?? false,
        ));
      } catch (cacheError) {
        emit(SubscriptionError('Failed to load subscription: $e'));
      }
    }
  }

  /// Purchase a subscription
  Future<void> purchaseSubscription(String productId) async {
    try {
      emit(SubscriptionPurchasing(productId));
      
      final subscription = await _repository.purchaseSubscription(productId);
      
      emit(SubscriptionPurchased(subscription));
      
      // Reload to get updated status
      await loadSubscription();
      
      print('✅ Purchase completed: ${subscription.productId}');
    } catch (e) {
      print('❌ Purchase failed: $e');
      
      // Get current subscription for error state
      final currentSubscription = await _repository.getCachedSubscription();
      
      emit(SubscriptionError(
        'Purchase failed: ${e.toString()}',
        subscription: currentSubscription,
      ));
      
      // Reload subscription after error
      await loadSubscription();
    }
  }

  /// Restore previous purchases
  Future<void> restorePurchases() async {
    try {
      emit(const SubscriptionRestoring());
      
      final subscriptions = await _repository.restorePurchases();
      
      emit(SubscriptionRestored(subscriptions));
      
      // Reload to get updated status
      await loadSubscription();
      
      print('✅ Restored ${subscriptions.length} purchases');
    } catch (e) {
      print('❌ Restore failed: $e');
      emit(SubscriptionError('Failed to restore purchases: $e'));
      
      // Reload subscription after error
      await loadSubscription();
    }
  }

  /// Sync with Supabase
  Future<void> syncWithSupabase() async {
    try {
      await _repository.syncWithSupabase();
      await loadSubscription();
      print('✅ Synced with Supabase');
    } catch (e) {
      print('❌ Sync failed: $e');
      // Don't emit error, just log it
    }
  }

  /// Check if user has active subscription
  Future<bool> hasActiveSubscription() async {
    return await _repository.hasActiveSubscription();
  }

  /// Cancel subscription
  Future<void> cancelSubscription(String subscriptionId) async {
    try {
      emit(const SubscriptionLoading());
      
      await _repository.cancelSubscription(subscriptionId);
      
      // Reload to show updated status
      await loadSubscription();
      
      print('✅ Subscription cancelled');
    } catch (e) {
      print('❌ Cancel failed: $e');
      emit(SubscriptionError('Failed to cancel subscription: $e'));
      
      // Reload subscription after error
      await loadSubscription();
    }
  }

  @override
  Future<void> close() {
    _repository.dispose();
    return super.close();
  }
}
