import 'dart:async';
import 'package:app_links/app_links.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// Service to handle deep links for email verification
class DeepLinkService {
  static final DeepLinkService _instance = DeepLinkService._internal();
  factory DeepLinkService() => _instance;
  DeepLinkService._internal();

  final _appLinks = AppLinks();
  StreamSubscription<Uri>? _linkSubscription;

  /// Initialize deep link handling
  Future<void> initialize() async {
    // Handle initial link if app was opened from a link
    try {
      final initialLink = await _appLinks.getInitialLink();
      if (initialLink != null) {
        await _handleDeepLink(initialLink);
      }
    } catch (e) {
      print('❌ Error getting initial link: $e');
    }

    // Listen for links while app is running
    _linkSubscription = _appLinks.uriLinkStream.listen(
      (uri) async {
        await _handleDeepLink(uri);
      },
      onError: (err) {
        print('❌ Error listening to deep links: $err');
      },
    );
  }

  /// Handle incoming deep link
  Future<void> _handleDeepLink(Uri uri) async {
    print('🔗 Deep link received: $uri');

    try {
      // Check if this is a Firebase email verification link
      if (uri.toString().contains('mode=verifyEmail') || 
          uri.toString().contains('__/auth/action')) {
        print('📧 Email verification link detected');
        
        // Extract the action code from the URL
        final actionCode = uri.queryParameters['oobCode'];
        
        if (actionCode != null) {
          print('🔑 Action code found: ${actionCode.substring(0, 10)}...');
          
          // Apply the action code to verify the email
          try {
            await FirebaseAuth.instance.applyActionCode(actionCode);
            print('✅ Action code applied successfully!');
          } catch (e) {
            print('⚠️ Action code may have been used already: $e');
          }
        }
        
        // Reload the user to get the updated verification status
        final user = FirebaseAuth.instance.currentUser;
        if (user != null) {
          await user.reload();
          final updatedUser = FirebaseAuth.instance.currentUser;
          
          if (updatedUser?.emailVerified == true) {
            print('✅ Email verified successfully via deep link!');
            
            // Trigger a notification that can be listened to by the app
            _notifyEmailVerified();
          }
        }
      }
      
      // Handle custom deep links (e.g., chronova://verify-email)
      if (uri.scheme == 'chronova') {
        if (uri.host == 'verify-email' || uri.path == '/verify-email') {
          print('📧 Custom verification link detected');
          
          // Extract action code if present
          final actionCode = uri.queryParameters['oobCode'];
          if (actionCode != null) {
            await _verifyEmailWithCode(actionCode);
          }
        }
      }
    } catch (e) {
      print('❌ Error handling deep link: $e');
    }
  }
  
  /// Notify that email has been verified
  void _notifyEmailVerified() {
    // This will be picked up by the EmailVerificationScreen's auto-check
    print('🎉 Email verification complete! App should update automatically.');
  }

  /// Verify email using Firebase action code
  Future<void> _verifyEmailWithCode(String actionCode) async {
    try {
      // Apply the action code to verify email
      await FirebaseAuth.instance.applyActionCode(actionCode);
      
      // Reload user to get updated verification status
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        await user.reload();
        print('✅ Email verified with action code!');
      }
    } catch (e) {
      print('❌ Error verifying email with code: $e');
    }
  }

  /// Dispose resources
  void dispose() {
    _linkSubscription?.cancel();
  }
}
