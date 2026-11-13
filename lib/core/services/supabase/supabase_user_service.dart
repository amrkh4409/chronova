import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:chronova/features/authentication/domain/entities/auth_user_entity.dart';
import 'package:chronova/core/enums/auth_enums.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class SupabaseUserService {
  static final SupabaseClient _supabase = Supabase.instance.client;
  static const String _userCacheKey = 'cached_user_data';

  /// Save user data to Supabase and SharedPreferences
  static Future<void> saveUserData(AuthUserEntity user) async {
    // Always cache locally first
    await _cacheUserData(user);
    
    try {
      // Save to Supabase with proper error handling
      final response = await _supabase.from('users').upsert(
        {
          'uid': user.uid,
          'email': user.email,
          'full_name': user.fullName,
          'display_name': user.displayName,
          'photo_url': user.photoUrl,
          'email_verified': user.emailVerified,
          'provider': user.provider.toValue(),
          'subscription_type': user.subscriptionType.toValue(),
          'subscription_start_date': user.subscriptionStartDate?.toIso8601String(),
          'subscription_expiry_date': user.subscriptionExpiryDate?.toIso8601String(),
          'created_at': user.createdAt.toIso8601String(),
          'updated_at': DateTime.now().toIso8601String(),
        },
        onConflict: 'uid',
      ).select();

      print('✅ User data saved to Supabase: ${response}');
    } catch (e) {
      print('❌ Failed to save to Supabase: $e');
      // Data is already cached, so we can continue
    }
  }

  /// Get user data from Supabase or cache
  static Future<AuthUserEntity?> getUserData(String uid) async {
    try {
      // Try to get from Supabase first
      final response = await _supabase
          .from('users')
          .select()
          .eq('uid', uid)
          .maybeSingle();

      if (response != null) {
        final user = AuthUserEntity(
          uid: response['uid'] as String,
          email: response['email'] as String,
          fullName: response['full_name'] as String? ?? '',
          displayName: response['display_name'] as String?,
          photoUrl: response['photo_url'] as String?,
          emailVerified: response['email_verified'] as bool? ?? false,
          provider: response['provider'] != null
              ? AuthProvider.fromValue(response['provider'] as String)
              : AuthProvider.email,
          subscriptionType: response['subscription_type'] != null
              ? SubscriptionType.fromValue(response['subscription_type'] as String)
              : SubscriptionType.free,
          createdAt: response['created_at'] != null
              ? DateTime.parse(response['created_at'] as String)
              : DateTime.now(),
          subscriptionStartDate: response['subscription_start_date'] != null
              ? DateTime.parse(response['subscription_start_date'] as String)
              : null,
          subscriptionExpiryDate: response['subscription_expiry_date'] != null
              ? DateTime.parse(response['subscription_expiry_date'] as String)
              : null,
        );
        
        // Update cache
        await _cacheUserData(user);
        return user;
      }
    } catch (e) {
      print('❌ Failed to get from Supabase: $e');
      // If network fails, try to get from cache
      return await _getCachedUserData();
    }

    // Fallback to cache
    return await _getCachedUserData();
  }

  /// Update user data
  static Future<void> updateUserData(String uid, Map<String, dynamic> updates) async {
    try {
      updates['updated_at'] = DateTime.now().toIso8601String();
      
      await _supabase
          .from('users')
          .update(updates)
          .eq('uid', uid)
          .select();

      // Update cache
      final user = await getUserData(uid);
      if (user != null) {
        await _cacheUserData(user);
      }
    } catch (e) {
      print('❌ Failed to update in Supabase: $e');
      rethrow;
    }
  }

  /// Delete user data
  static Future<void> deleteUserData(String uid) async {
    try {
      await _supabase
          .from('users')
          .delete()
          .eq('uid', uid);

      // Clear cache
      await clearCachedUserData();
    } catch (e) {
      print('❌ Failed to delete from Supabase: $e');
      rethrow;
    }
  }

  /// Cache user data locally
  static Future<void> _cacheUserData(AuthUserEntity user) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userJson = jsonEncode(user.toJson());
      await prefs.setString(_userCacheKey, userJson);
      print('✅ User data cached locally');
    } catch (e) {
      print('❌ Failed to cache locally: $e');
    }
  }

  /// Get cached user data
  static Future<AuthUserEntity?> _getCachedUserData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userJson = prefs.getString(_userCacheKey);
      
      if (userJson != null) {
        final userMap = jsonDecode(userJson) as Map<String, dynamic>;
        print('✅ Loaded user data from cache');
        return AuthUserEntity.fromJson(userMap);
      }
    } catch (e) {
      print('❌ Failed to load from cache: $e');
    }
    return null;
  }

  /// Clear cached user data
  static Future<void> clearCachedUserData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_userCacheKey);
      print('✅ Cleared cached user data');
    } catch (e) {
      print('❌ Failed to clear cache: $e');
    }
  }

  /// Check if user data exists in cache (for offline mode)
  static Future<bool> hasCachedUserData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.containsKey(_userCacheKey);
    } catch (e) {
      return false;
    }
  }
}
