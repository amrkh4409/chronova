import 'package:chronova/core/services/supabase/supabase_user_service.dart';
import 'package:chronova/features/authentication/domain/entities/auth_user_entity.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthStateHelper {
  /// Check if user is authenticated and load cached data if available
  static Future<AuthUserEntity?> checkAuthState() async {
    final firebaseUser = FirebaseAuth.instance.currentUser;
    
    if (firebaseUser != null) {
      // User is authenticated, try to get data from cache or Supabase
      try {
        final userData = await SupabaseUserService.getUserData(firebaseUser.uid);
        return userData;
      } catch (e) {
        // If fetching fails, create entity from Firebase user
        return AuthUserEntity(
          uid: firebaseUser.uid,
          email: firebaseUser.email ?? '',
          fullName: firebaseUser.displayName ?? '',
          displayName: firebaseUser.displayName,
          photoUrl: firebaseUser.photoURL,
          emailVerified: firebaseUser.emailVerified,
          createdAt: firebaseUser.metadata.creationTime ?? DateTime.now(),
        );
      }
    }
    
    return null;
  }
  
  /// Get current authenticated user
  static Future<AuthUserEntity?> getCurrentUser() async {
    final firebaseUser = FirebaseAuth.instance.currentUser;
    
    if (firebaseUser != null) {
      return await SupabaseUserService.getUserData(firebaseUser.uid);
    }
    
    return null;
  }
}
