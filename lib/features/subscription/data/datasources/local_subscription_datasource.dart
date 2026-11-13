import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:chronova/features/subscription/domain/entities/subscription_entity.dart';

/// Data source for local subscription caching using SharedPreferences
class LocalSubscriptionDataSource {
  static const String _subscriptionCacheKey = 'cached_subscription_data';
  static const String _lastSyncKey = 'subscription_last_sync';

  /// Cache subscription data locally
  Future<void> cacheSubscription(SubscriptionEntity subscription) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final subscriptionJson = jsonEncode(subscription.toJson());
      
      await prefs.setString(_subscriptionCacheKey, subscriptionJson);
      await prefs.setString(
        _lastSyncKey,
        DateTime.now().toIso8601String(),
      );

      print('✅ Subscription cached locally: ${subscription.productId}');
    } catch (e) {
      print('❌ Failed to cache subscription: $e');
      rethrow;
    }
  }

  /// Get cached subscription
  Future<SubscriptionEntity?> getCachedSubscription() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final subscriptionJson = prefs.getString(_subscriptionCacheKey);

      if (subscriptionJson == null) {
        print('ℹ️ No cached subscription found');
        return null;
      }

      final subscriptionMap = jsonDecode(subscriptionJson) as Map<String, dynamic>;
      final subscription = SubscriptionEntity.fromJson(subscriptionMap);

      print('✅ Loaded subscription from cache: ${subscription.productId}');
      return subscription;
    } catch (e) {
      print('❌ Failed to load cached subscription: $e');
      return null;
    }
  }

  /// Check if subscription cache exists
  Future<bool> hasCachedSubscription() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.containsKey(_subscriptionCacheKey);
    } catch (e) {
      print('❌ Failed to check cached subscription: $e');
      return false;
    }
  }

  /// Clear cached subscription
  Future<void> clearCache() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_subscriptionCacheKey);
      await prefs.remove(_lastSyncKey);

      print('✅ Subscription cache cleared');
    } catch (e) {
      print('❌ Failed to clear subscription cache: $e');
      rethrow;
    }
  }

  /// Get last sync time
  Future<DateTime?> getLastSyncTime() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final lastSyncString = prefs.getString(_lastSyncKey);

      if (lastSyncString == null) return null;

      return DateTime.parse(lastSyncString);
    } catch (e) {
      print('❌ Failed to get last sync time: $e');
      return null;
    }
  }

  /// Check if cache needs refresh (older than 1 hour)
  Future<bool> needsRefresh() async {
    try {
      final lastSync = await getLastSyncTime();
      if (lastSync == null) return true;

      final hoursSinceSync = DateTime.now().difference(lastSync).inHours;
      return hoursSinceSync >= 1;
    } catch (e) {
      print('❌ Failed to check refresh status: $e');
      return true;
    }
  }

  /// Update cache timestamp without changing subscription data
  Future<void> updateSyncTime() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        _lastSyncKey,
        DateTime.now().toIso8601String(),
      );

      print('✅ Sync time updated');
    } catch (e) {
      print('❌ Failed to update sync time: $e');
    }
  }
}
