import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:chronova/core/enums/auth_enums.dart' as auth_enums;
import 'package:chronova/core/services/supabase/supabase_user_service.dart';
import 'package:chronova/features/authentication/domain/entities/auth_user_entity.dart';
import '../models/auth_user_model.dart';

abstract class IAuthDataSource {
  Future<AuthUserModel> signUpWithEmail(String email, String password, String fullName);
  Future<AuthUserModel> signInWithEmail(String email, String password);
  Future<AuthUserModel> signInWithGoogle();
  Future<void> signOut();
  Future<void> sendPasswordResetEmail(String email);
  Future<void> sendEmailVerification();
  Future<void> reloadUser();
  Future<bool> isUserSignedIn();
  Stream<AuthUserModel?> get authStateChanges;
  AuthUserModel? get currentUser;
}

class FirebaseAuthDataSource implements IAuthDataSource {
  final FirebaseAuth _firebaseAuth;
  final GoogleSignIn _googleSignIn;

  FirebaseAuthDataSource({
    FirebaseAuth? firebaseAuth,
    GoogleSignIn? googleSignIn,
  })  : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance,
        _googleSignIn = googleSignIn ?? GoogleSignIn();

  @override
  Future<AuthUserModel> signUpWithEmail(String email, String password, String fullName) async {
    try {
      final userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      // Update display name in Firebase
      await userCredential.user?.updateDisplayName(fullName);
      await userCredential.user?.reload();
      final updatedUser = _firebaseAuth.currentUser;
      
      return AuthUserModel.fromFirebaseUser(updatedUser!, fullName: fullName, provider: auth_enums.AuthProvider.email);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<AuthUserModel> signInWithEmail(String email, String password) async {
    try {
      final userCredential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      // Get user data from Supabase and merge with Firebase data
      return await _mergeUserDataWithSupabase(
        userCredential.user!,
        auth_enums.AuthProvider.email,
      );
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<AuthUserModel> signInWithGoogle() async {
    try {
      final googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        throw Exception('Google sign-in cancelled by user');
      }

      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential =
          await _firebaseAuth.signInWithCredential(credential);
      
      // Get user data from Supabase and merge with Firebase data
      return await _mergeUserDataWithSupabase(
        userCredential.user!,
        auth_enums.AuthProvider.google,
      );
    } catch (e) {
      rethrow;
    }
  }

  /// Helper method to merge Firebase user data with Supabase data
  /// This preserves subscription information and other user metadata
  Future<AuthUserModel> _mergeUserDataWithSupabase(
    User firebaseUser,
    auth_enums.AuthProvider provider,
  ) async {
    try {
      // Try to get existing user data from Supabase
      final supabaseUser = await SupabaseUserService.getUserData(firebaseUser.uid);
      
      if (supabaseUser != null) {
        // User exists in Supabase, merge data
        // Use Supabase data for subscription info, Firebase for auth info
        return AuthUserModel(
          uid: firebaseUser.uid,
          email: firebaseUser.email ?? supabaseUser.email,
          fullName: supabaseUser.fullName.isNotEmpty 
              ? supabaseUser.fullName 
              : (firebaseUser.displayName ?? ''),
          displayName: firebaseUser.displayName,
          photoUrl: firebaseUser.photoURL ?? supabaseUser.photoUrl,
          emailVerified: firebaseUser.emailVerified,
          provider: provider,
          // Preserve subscription data from Supabase
          subscriptionType: supabaseUser.subscriptionType,
          subscriptionStartDate: supabaseUser.subscriptionStartDate,
          subscriptionExpiryDate: supabaseUser.subscriptionExpiryDate,
          createdAt: supabaseUser.createdAt,
        );
      } else {
        // New user, create from Firebase data
        final newUser = AuthUserModel.fromFirebaseUser(
          firebaseUser,
          provider: provider,
        );
        
        // Save to Supabase for future logins
        await SupabaseUserService.saveUserData(
          AuthUserEntity(
            uid: newUser.uid,
            email: newUser.email,
            fullName: newUser.fullName,
            displayName: newUser.displayName,
            photoUrl: newUser.photoUrl,
            emailVerified: newUser.emailVerified,
            provider: newUser.provider,
            subscriptionType: newUser.subscriptionType,
            subscriptionStartDate: newUser.subscriptionStartDate,
            subscriptionExpiryDate: newUser.subscriptionExpiryDate,
            createdAt: newUser.createdAt,
          ),
        );
        
        return newUser;
      }
    } catch (e) {
      print('❌ Error merging user data: $e');
      // Fallback to Firebase data only
      return AuthUserModel.fromFirebaseUser(firebaseUser, provider: provider);
    }
  }

  @override
  Future<void> signOut() async {
    try {
      // Sign out from Firebase and Google
      await Future.wait([
        _firebaseAuth.signOut(),
        _googleSignIn.signOut(),
      ]);
      
      // Clear all cached user data
      await Future.wait([
        SupabaseUserService.clearCachedUserData(),
      ]);
      
      print('✅ User signed out and all data cleared');
    } catch (e) {
      print('❌ Error during sign out: $e');
      rethrow;
    }
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> sendEmailVerification() async {
    try {
      if (_firebaseAuth.currentUser != null) {
        await _firebaseAuth.currentUser!.sendEmailVerification();
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> reloadUser() async {
    try {
      if (_firebaseAuth.currentUser != null) {
        await _firebaseAuth.currentUser!.reload();
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<bool> isUserSignedIn() async {
    return _firebaseAuth.currentUser != null;
  }

  @override
  Stream<AuthUserModel?> get authStateChanges {
    return _firebaseAuth.authStateChanges().map((user) {
      return user != null ? AuthUserModel.fromFirebaseUser(user) : null;
    });
  }

  @override
  AuthUserModel? get currentUser {
    final user = _firebaseAuth.currentUser;
    return user != null ? AuthUserModel.fromFirebaseUser(user) : null;
  }
}
