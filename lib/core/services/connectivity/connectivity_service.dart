import 'dart:async';
import 'dart:io';
import 'package:chronova/core/services/supabase/supabase_user_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// Service to check internet connectivity and sync data when online
class ConnectivityService {
  static final ConnectivityService _instance = ConnectivityService._internal();
  factory ConnectivityService() => _instance;
  ConnectivityService._internal();

  Timer? _syncTimer;
  bool _isOnline = false;

  /// Check if device is online
  static Future<bool> isOnline() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } on SocketException catch (_) {
      return false;
    }
  }

  /// Check connectivity and return status
  Future<bool> checkConnectivity() async {
    _isOnline = await isOnline();
    print(_isOnline ? '🌐 Device is ONLINE' : '📴 Device is OFFLINE');
    return _isOnline;
  }

  /// Sync user data from Supabase to local SharedPreferences when online
  static Future<void> syncUserDataFromSupabase() async {
    try {
      // Check if online
      final online = await isOnline();
      if (!online) {
        print('📴 Cannot sync: Device is offline');
        return;
      }

      // Get current Firebase user
      final firebaseUser = FirebaseAuth.instance.currentUser;
      if (firebaseUser == null) {
        print('⚠️ Cannot sync: No user logged in');
        return;
      }

      print('🔄 Syncing user data from Supabase...');

      // Fetch latest data from Supabase
      final userData = await SupabaseUserService.getUserData(firebaseUser.uid);

      if (userData != null) {
        // Data is automatically cached by getUserData method
        print('✅ User data synced successfully');
        print('   - Provider: ${userData.provider}');
        print('   - Subscription: ${userData.subscriptionType}');
      } else {
        print('⚠️ No user data found in Supabase');
      }
    } catch (e) {
      print('❌ Failed to sync user data: $e');
    }
  }

  /// Start periodic sync (checks every 5 minutes when app is active)
  void startPeriodicSync({Duration interval = const Duration(minutes: 5)}) {
    stopPeriodicSync(); // Stop any existing timer

    _syncTimer = Timer.periodic(interval, (timer) async {
      final online = await checkConnectivity();
      if (online) {
        await syncUserDataFromSupabase();
      }
    });

    print('⏰ Periodic sync started (every ${interval.inMinutes} minutes)');
  }

  /// Stop periodic sync
  void stopPeriodicSync() {
    _syncTimer?.cancel();
    _syncTimer = null;
    print('⏹️ Periodic sync stopped');
  }

  /// Sync immediately if online
  Future<void> syncNow() async {
    final online = await checkConnectivity();
    if (online) {
      await syncUserDataFromSupabase();
    } else {
      print('📴 Cannot sync: Device is offline');
    }
  }

  /// Get current online status
  bool get isCurrentlyOnline => _isOnline;
}
