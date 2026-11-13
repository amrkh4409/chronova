import 'dart:async';
import 'package:chronova/features/subscription/domain/entities/subscription_entity.dart';
import 'package:chronova/features/subscription/domain/repositories/subscription_repository.dart';
import 'package:chronova/features/subscription/data/datasources/google_play_billing_datasource.dart';
import 'package:chronova/features/subscription/data/datasources/supabase_subscription_datasource.dart';
import 'package:chronova/features/subscription/data/datasources/local_subscription_datasource.dart';
import 'package:chronova/core/enums/auth_enums.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// Implementation of subscription repository
class SubscriptionRepositoryImpl implements ISubscriptionRepository {
  final GooglePlayBillingDataSource _billingDataSource;
  final SupabaseSubscriptionDataSource _supabaseDataSource;
  final LocalSubscriptionDataSource _localDataSource;

  final StreamController<SubscriptionEntity?> _purchaseUpdateController =
      StreamController<SubscriptionEntity?>.broadcast();

  SubscriptionRepositoryImpl({
    required GooglePlayBillingDataSource billingDataSource,
    required SupabaseSubscriptionDataSource supabaseDataSource,
    required LocalSubscriptionDataSource localDataSource,
  })  : _billingDataSource = billingDataSource,
        _supabaseDataSource = supabaseDataSource,
        _localDataSource = localDataSource {
    _listenToPurchaseUpdates();
  }

  /// Listen to purchase updates from billing data source
  void _listenToPurchaseUpdates() {
    _billingDataSource.purchaseStream.listen((purchaseDetails) async {
      try {
        final userId = FirebaseAuth.instance.currentUser?.uid;
        if (userId == null) {
          print('⚠️ No user logged in, skipping purchase processing');
          return;
        }

        // Check if subscription is already linked to another user
        final purchaseToken = purchaseDetails.verificationData.serverVerificationData;
        final existingOwnerId = await _supabaseDataSource.getSubscriptionOwner(purchaseToken);
        
        if (existingOwnerId != null && existingOwnerId != userId) {
          print('❌ Subscription already linked to another user: $existingOwnerId');
          _purchaseUpdateController.addError(
            Exception('This subscription is already used by another account.'),
          );
          return;
        }

        // Convert purchase to subscription entity
        final subscription = _billingDataSource.purchaseToSubscription(
          purchaseDetails,
          userId,
        );

        // Save to Supabase
        await _supabaseDataSource.saveSubscription(subscription);

        // Update user subscription type
        await _supabaseDataSource.updateUserSubscriptionType(
          userId,
          SubscriptionType.premium.toValue(),
          subscription.purchaseTime,
          subscription.expiryTime,
        );

        // Cache locally
        await _localDataSource.cacheSubscription(subscription);

        // Notify listeners
        _purchaseUpdateController.add(subscription);

        print('✅ Purchase processed successfully');
      } catch (e) {
        print('❌ Failed to process purchase: $e');
        _purchaseUpdateController.addError(e);
      }
    });
  }

  @override
  Future<void> initialize() async {
    try {
      await _billingDataSource.initialize();
      print('✅ Subscription repository initialized');
    } catch (e) {
      print('❌ Failed to initialize subscription repository: $e');
      rethrow;
    }
  }

  @override
  Future<SubscriptionEntity?> getActiveSubscription() async {
    try {
      final userId = FirebaseAuth.instance.currentUser?.uid;
      if (userId == null) {
        print('⚠️ No user logged in');
        return null;
      }

      // Try to get from Supabase first
      try {
        final subscription = await _supabaseDataSource.getActiveSubscription(userId);
        
        if (subscription != null) {
          // Deactivate if expired
          if (subscription.isExpired) {
            await _supabaseDataSource.updateSubscriptionStatus(
              subscription.id,
              false,
            );
            await _supabaseDataSource.updateUserSubscriptionType(
              userId,
              SubscriptionType.free.toValue(),
              null,
              null,
            );
            await _localDataSource.clearCache();
            return null;
          }

          // Cache it
          await _localDataSource.cacheSubscription(subscription);
          return subscription;
        }
      } catch (e) {
        print('⚠️ Failed to get from Supabase, trying cache: $e');
      }

      // Fallback to cache
      final cachedSubscription = await _localDataSource.getCachedSubscription();
      if (cachedSubscription != null && cachedSubscription.isValid) {
        return cachedSubscription;
      }

      return null;
    } catch (e) {
      print('❌ Failed to get active subscription: $e');
      return null;
    }
  }

  @override
  Future<SubscriptionEntity> purchaseSubscription(String productId) async {
    try {
      final userId = FirebaseAuth.instance.currentUser?.uid;
      if (userId == null) {
        throw Exception('User must be logged in to purchase');
      }

      // Initiate purchase
      await _billingDataSource.purchaseSubscription(productId);

      // Wait for purchase to complete (listen to stream)
      final subscription = await _purchaseUpdateController.stream.first
          .timeout(const Duration(seconds: 60));

      if (subscription == null) {
        throw Exception('Purchase failed or was cancelled');
      }

      return subscription;
    } catch (e) {
      print('❌ Purchase failed: $e');
      rethrow;
    }
  }

  @override
  Future<List<SubscriptionEntity>> restorePurchases() async {
    try {
      final userId = FirebaseAuth.instance.currentUser?.uid;
      if (userId == null) {
        throw Exception('User must be logged in to restore purchases');
      }

      // Get past purchases from Google Play
      final pastPurchases = await _billingDataSource.getPastPurchases();
      
      final subscriptions = <SubscriptionEntity>[];

      for (final purchase in pastPurchases) {
        try {
          // Convert to subscription entity
          final subscription = _billingDataSource.purchaseToSubscription(
            purchase,
            userId,
          );

          // Check if already exists in Supabase
          final existingOwnerId = await _supabaseDataSource.getSubscriptionOwner(
            subscription.purchaseToken,
          );

          if (existingOwnerId != null && existingOwnerId != userId) {
            print('❌ Subscription ${subscription.productId} belongs to another user: $existingOwnerId');
            continue; // Skip this subscription
          }

          if (existingOwnerId == null) {
            // Save to Supabase (link to current user)
            await _supabaseDataSource.saveSubscription(subscription);
          }

          // If active, update user subscription type
          if (subscription.isValid) {
            await _supabaseDataSource.updateUserSubscriptionType(
              userId,
              SubscriptionType.premium.toValue(),
              subscription.purchaseTime,
              subscription.expiryTime,
            );

            // Cache locally
            await _localDataSource.cacheSubscription(subscription);
          }

          subscriptions.add(subscription);
        } catch (e) {
          print('⚠️ Failed to process purchase: $e');
        }
      }

      print('✅ Restored ${subscriptions.length} purchases');
      return subscriptions;
    } catch (e) {
      print('❌ Failed to restore purchases: $e');
      rethrow;
    }
  }

  @override
  Future<void> syncWithSupabase() async {
    try {
      final userId = FirebaseAuth.instance.currentUser?.uid;
      if (userId == null) {
        print('⚠️ No user logged in, skipping sync');
        return;
      }

      // Get active subscription from Supabase
      final subscription = await _supabaseDataSource.getActiveSubscription(userId);

      if (subscription != null) {
        // Cache it locally
        await _localDataSource.cacheSubscription(subscription);
        
        // Deactivate if expired
        if (subscription.isExpired) {
          await _supabaseDataSource.updateSubscriptionStatus(
            subscription.id,
            false,
          );
          await _supabaseDataSource.updateUserSubscriptionType(
            userId,
            SubscriptionType.free.toValue(),
            null,
            null,
          );
          await _localDataSource.clearCache();
        }
      } else {
        // No active subscription, clear cache
        await _localDataSource.clearCache();
      }

      // Update sync time
      await _localDataSource.updateSyncTime();

      print('✅ Subscription synced with Supabase');
    } catch (e) {
      print('❌ Failed to sync with Supabase: $e');
      rethrow;
    }
  }

  @override
  Future<bool> hasActiveSubscription() async {
    final subscription = await getActiveSubscription();
    return subscription != null && subscription.isValid;
  }

  @override
  Future<SubscriptionEntity?> getCachedSubscription() async {
    return await _localDataSource.getCachedSubscription();
  }

  @override
  Future<void> cancelSubscription(String subscriptionId) async {
    try {
      final userId = FirebaseAuth.instance.currentUser?.uid;
      if (userId == null) {
        throw Exception('User must be logged in');
      }

      // Deactivate in Supabase
      await _supabaseDataSource.updateSubscriptionStatus(subscriptionId, false);

      // Update user subscription type
      await _supabaseDataSource.updateUserSubscriptionType(
        userId,
        SubscriptionType.free.toValue(),
        null,
        null,
      );

      // Clear cache
      await _localDataSource.clearCache();

      print('✅ Subscription cancelled');
    } catch (e) {
      print('❌ Failed to cancel subscription: $e');
      rethrow;
    }
  }

  @override
  Stream<SubscriptionEntity?> get purchaseUpdates =>
      _purchaseUpdateController.stream;

  @override
  void dispose() {
    _billingDataSource.dispose();
    _purchaseUpdateController.close();
  }
}
