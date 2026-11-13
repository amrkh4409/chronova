import 'package:firebase_auth/firebase_auth.dart';

/// Configure Firebase Auth to use custom email action URLs
class FirebaseEmailConfig {
  /// Configure action code settings for email verification
  static ActionCodeSettings getActionCodeSettings() {
    return ActionCodeSettings(
      // The URL to redirect to after email verification
      // This should be your app's deep link URL
      url: 'https://chronova.page.link/verify-email',
      
      // This must be true for mobile apps
      handleCodeInApp: true,
      
      // iOS bundle ID
      iOSBundleId: 'com.example.chronova', // TODO: Replace with your actual bundle ID
      
      // Android package name
      androidPackageName: 'com.example.chronova', // TODO: Replace with your actual package name
      
      // Whether to install the app if not already installed
      androidInstallApp: true,
      
      // Minimum version of your app
      androidMinimumVersion: '1',
      
      // Dynamic link domain (optional, for Firebase Dynamic Links)
      dynamicLinkDomain: 'chronova.page.link', // TODO: Set up in Firebase Console
    );
  }

  /// Send verification email with custom action URL
  static Future<void> sendVerificationEmail(User user) async {
    try {
      final actionCodeSettings = getActionCodeSettings();
      await user.sendEmailVerification(actionCodeSettings);
      print('✅ Verification email sent with custom action URL');
    } catch (e) {
      print('❌ Error sending verification email: $e');
      // Fallback to default verification email
      await user.sendEmailVerification();
    }
  }
}
