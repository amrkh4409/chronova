import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:chronova/features/subscription/domain/entities/subscription_entity.dart';

/// Data source for Supabase subscription operations
class SupabaseSubscriptionDataSource {
  final SupabaseClient _supabase = Supabase.instance.client;

  /// Save subscription to Supabase
  Future<void> saveSubscription(SubscriptionEntity subscription) async {
    try {
      await _supabase.from('subscriptions').upsert(
        subscription.toSupabase(),
        onConflict: 'purchase_token',
      );

      print('✅ Subscription saved to Supabase: ${subscription.id}');
    } catch (e) {
      print('❌ Failed to save subscription to Supabase: $e');
      rethrow;
    }
  }

  /// Get active subscription for a user
  Future<SubscriptionEntity?> getActiveSubscription(String userId) async {
    try {
      final response = await _supabase
          .from('subscriptions')
          .select()
          .eq('user_id', userId)
          .eq('is_active', true)
          .order('expiry_time', ascending: false)
          .limit(1)
          .maybeSingle();

      if (response == null) {
        print('ℹ️ No active subscription found for user: $userId');
        return null;
      }

      final subscription = SubscriptionEntity.fromSupabase(response);
      print('✅ Active subscription loaded: ${subscription.productId}');
      return subscription;
    } catch (e) {
      print('❌ Failed to get active subscription: $e');
      rethrow;
    }
  }

  /// Get all subscriptions for a user (purchase history)
  Future<List<SubscriptionEntity>> getUserSubscriptions(String userId) async {
    try {
      final response = await _supabase
          .from('subscriptions')
          .select()
          .eq('user_id', userId)
          .order('purchase_time', ascending: false);

      final subscriptions = (response as List)
          .map((data) => SubscriptionEntity.fromSupabase(data))
          .toList();

      print('✅ Loaded ${subscriptions.length} subscriptions for user');
      return subscriptions;
    } catch (e) {
      print('❌ Failed to get user subscriptions: $e');
      rethrow;
    }
  }

  /// Update subscription status
  Future<void> updateSubscriptionStatus(
    String subscriptionId,
    bool isActive,
  ) async {
    try {
      await _supabase.from('subscriptions').update({
        'is_active': isActive,
        'updated_at': DateTime.now().toIso8601String(),
      }).eq('id', subscriptionId);

      print('✅ Subscription status updated: $subscriptionId -> $isActive');
    } catch (e) {
      print('❌ Failed to update subscription status: $e');
      rethrow;
    }
  }

  /// Deactivate expired subscriptions for a user
  Future<void> deactivateExpiredSubscriptions(String userId) async {
    try {
      final now = DateTime.now().toIso8601String();
      
      await _supabase
          .from('subscriptions')
          .update({
            'is_active': false,
            'updated_at': now,
          })
          .eq('user_id', userId)
          .lt('expiry_time', now)
          .eq('is_active', true);

      print('✅ Expired subscriptions deactivated for user: $userId');
    } catch (e) {
      print('❌ Failed to deactivate expired subscriptions: $e');
      rethrow;
    }
  }

  /// Update user subscription type in users table
  Future<void> updateUserSubscriptionType(
    String userId,
    String subscriptionType,
    DateTime? startDate,
    DateTime? expiryDate,
  ) async {
    try {
      await _supabase.from('users').update({
        'subscription_type': subscriptionType,
        'subscription_start_date': startDate?.toIso8601String(),
        'subscription_expiry_date': expiryDate?.toIso8601String(),
        'updated_at': DateTime.now().toIso8601String(),
      }).eq('uid', userId);

      print('✅ User subscription type updated: $userId -> $subscriptionType');
    } catch (e) {
      print('❌ Failed to update user subscription type: $e');
      rethrow;
    }
  }

  /// Check if subscription exists by purchase token
  Future<bool> subscriptionExists(String purchaseToken) async {
    try {
      final response = await _supabase
          .from('subscriptions')
          .select('id')
          .eq('purchase_token', purchaseToken)
          .maybeSingle();

      return response != null;
    } catch (e) {
      print('❌ Failed to check subscription existence: $e');
      return false;
    }
  }

  /// Get the user ID associated with a purchase token
  /// Returns null if token is not found
  Future<String?> getSubscriptionOwner(String purchaseToken) async {
    try {
      final response = await _supabase
          .from('subscriptions')
          .select('user_id')
          .eq('purchase_token', purchaseToken)
          .maybeSingle();

      if (response != null) {
        return response['user_id'] as String;
      }
      return null;
    } catch (e) {
      print('❌ Failed to get subscription owner: $e');
      return null;
    }
  }

  /// Delete subscription (for testing/cleanup)
  Future<void> deleteSubscription(String subscriptionId) async {
    try {
      await _supabase
          .from('subscriptions')
          .delete()
          .eq('id', subscriptionId);

      print('✅ Subscription deleted: $subscriptionId');
    } catch (e) {
      print('❌ Failed to delete subscription: $e');
      rethrow;
    }
  }
}
