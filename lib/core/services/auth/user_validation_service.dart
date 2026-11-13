import 'package:firebase_auth/firebase_auth.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:chronova/core/services/supabase/supabase_user_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Service to validate user existence and clean up deleted users
class UserValidationService {
  static final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  static final SupabaseClient _supabase = Supabase.instance.client;

  /// Validate user on app startup
  /// Checks if user still exists in Firebase and Supabase
  /// If deleted, signs out and clears all local data
  static Future<bool> validateUserOnStartup() async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      
      // No user signed in, nothing to validate
      if (currentUser == null) {
        print('ℹ️ No user signed in, skipping validation');
        return true;
      }

      print('🔍 Validating user: ${currentUser.uid}');

      // Step 1: Reload Firebase user to get latest data
      try {
        await currentUser.reload();
        final refreshedUser = _firebaseAuth.currentUser;
        
        // User was deleted from Firebase
        if (refreshedUser == null) {
          print('❌ User deleted from Firebase, cleaning up...');
          await _cleanupDeletedUser();
          return false;
        }
      } on FirebaseAuthException catch (e) {
        // User not found or token expired
        if (e.code == 'user-not-found' || 
            e.code == 'user-disabled' ||
            e.code == 'user-token-expired') {
          print('❌ Firebase user invalid: ${e.code}, cleaning up...');
          await _cleanupDeletedUser();
          return false;
        }
        // Other errors (network, etc.) - allow user to continue
        print('⚠️ Firebase validation error (allowing): ${e.code}');
        return true;
      }

      // Step 2: Check if user exists in Supabase database
      try {
        final response = await _supabase
            .from('users')
            .select('uid, email')
            .eq('uid', currentUser.uid)
            .maybeSingle();

        // User not found in Supabase (deleted by admin)
        if (response == null) {
          print('❌ User not found in Supabase database, cleaning up...');
          await _cleanupDeletedUser();
          return false;
        }

        print('✅ User validated successfully: ${currentUser.email}');
        return true;
      } catch (e) {
        // Network error or Supabase down - allow user to continue with cached data
        print('⚠️ Supabase validation error (allowing): $e');
        return true;
      }
    } catch (e) {
      print('❌ Unexpected error during user validation: $e');
      // On unexpected errors, allow user to continue
      return true;
    }
  }

  /// Clean up all user data when user is deleted
  static Future<void> _cleanupDeletedUser() async {
    print('🧹 Starting cleanup for deleted user...');

    try {
      // 1. Sign out from Firebase
      await _firebaseAuth.signOut();
      print('✅ Signed out from Firebase');
    } catch (e) {
      print('⚠️ Error signing out from Firebase: $e');
    }

    try {
      // 2. Clear cached user data
      await SupabaseUserService.clearCachedUserData();
      print('✅ Cleared cached user data');
    } catch (e) {
      print('⚠️ Error clearing cached user data: $e');
    }

    try {
      // 3. Clear all SharedPreferences (optional - be careful!)
      // Only clear auth-related data, not app settings
      final prefs = await SharedPreferences.getInstance();
      
      // Clear specific auth keys
      await prefs.remove('cached_user_data');
      await prefs.remove('user_uid');
      await prefs.remove('user_email');
      await prefs.remove('auth_token');
      
      print('✅ Cleared auth-related SharedPreferences');
    } catch (e) {
      print('⚠️ Error clearing SharedPreferences: $e');
    }

    print('✅ Cleanup completed for deleted user');
  }

  /// Check if user exists in Supabase database
  static Future<bool> checkUserExistsInDatabase(String uid) async {
    try {
      final response = await _supabase
          .from('users')
          .select('uid')
          .eq('uid', uid)
          .maybeSingle();

      return response != null;
    } catch (e) {
      print('❌ Error checking user existence: $e');
      // On error, assume user exists to avoid false positives
      return true;
    }
  }

  /// Force validate user (can be called manually)
  static Future<bool> forceValidateUser() async {
    return await validateUserOnStartup();
  }

  /// Check if Firebase user is valid
  static Future<bool> isFirebaseUserValid() async {
    try {
      final currentUser = _firebaseAuth.currentUser;
      if (currentUser == null) return false;

      await currentUser.reload();
      return _firebaseAuth.currentUser != null;
    } catch (e) {
      return false;
    }
  }
}
