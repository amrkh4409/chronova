import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chronova/features/authentication/domain/repositories/auth_repository.dart';
import 'package:chronova/core/services/supabase/supabase_user_service.dart';
import 'package:chronova/core/services/auth/user_validation_service.dart';
import 'package:chronova/generated/l10n.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final IAuthRepository _repository;
  StreamSubscription<dynamic>? _subscription;

  AuthCubit({required IAuthRepository repository})
      : _repository = repository,
        super(const AuthInitial()) {
    // Start listening to auth state changes
    _listenToAuthStateChanges();
  }

  /// Check authentication state on app startup
  Future<void> checkAuthState() async {
    final currentUser = _repository.currentUser;
    if (currentUser != null) {
      emit(AuthUserChanged(
        uid: currentUser.uid,
        email: currentUser.email,
        fullName: currentUser.fullName,
        displayName: currentUser.displayName,
        photoUrl: currentUser.photoUrl,
        emailVerified: currentUser.emailVerified,
      ));
    }
  }

  Future<void> signUpWithEmail(String email, String password, String fullName) async {
    try {
      emit(const AuthLoading());
      final user = await _repository.signUpWithEmail(email, password, fullName);
      
      // Save to Supabase and SharedPreferences
      try {
        await SupabaseUserService.saveUserData(user);
      } catch (e) {
        // Continue even if Supabase save fails (data is cached locally)
      }
      
      // Check if user is free (not premium) to show subscription prompt
      final shouldShowPrompt = !user.subscriptionType.isPremium;
      
      emit(AuthSignUpSuccess(
        uid: user.uid,
        email: user.email,
        fullName: user.fullName,
        shouldShowSubscriptionPrompt: shouldShowPrompt,
      ));
    } catch (e) {
      emit(AuthError(message: _handleError(e)));
    }
  }

  Future<void> signInWithEmail(String email, String password) async {
    try {
      emit(const AuthLoading());
      final user = await _repository.signInWithEmail(email, password);
      
      // Save/update to Supabase and SharedPreferences
      try {
        await SupabaseUserService.saveUserData(user);
      } catch (e) {
        // Continue even if Supabase save fails
      }
      
      // Check if user is free (not premium) to show subscription prompt
      final shouldShowPrompt = !user.subscriptionType.isPremium;
      
      emit(AuthSignInSuccess(
        uid: user.uid,
        email: user.email,
        fullName: user.fullName,
        displayName: user.displayName,
        photoUrl: user.photoUrl,
        shouldShowSubscriptionPrompt: shouldShowPrompt,
      ));
    } catch (e) {
      emit(AuthError(message: _handleError(e)));
    }
  }

  Future<void> signInWithGoogle() async {
    try {
      emit(const AuthLoading());
      final user = await _repository.signInWithGoogle();
      
      // Save/update to Supabase and SharedPreferences
      try {
        await SupabaseUserService.saveUserData(user);
      } catch (e) {
        // Continue even if Supabase save fails
      }
      
      // Check if user is free (not premium) to show subscription prompt
      final shouldShowPrompt = !user.subscriptionType.isPremium;
      
      emit(AuthSignInSuccess(
        uid: user.uid,
        email: user.email,
        fullName: user.fullName,
        displayName: user.displayName,
        photoUrl: user.photoUrl,
        shouldShowSubscriptionPrompt: shouldShowPrompt,
      ));
    } catch (e) {
      emit(AuthError(message: _handleError(e)));
    }
  }

  Future<void> signOut() async {
    try {
      emit(const AuthLoading());
      await _repository.signOut();
      
      // Clear cached user data
      await SupabaseUserService.clearCachedUserData();
      
      emit(const AuthSignOutSuccess());
      _subscription?.cancel();
    } catch (e) {
      emit(AuthError(message: _handleError(e)));
    }
  }

  Future<void> sendPasswordResetEmail(String email) async {
    try {
      emit(const AuthLoading());
      await _repository.sendPasswordResetEmail(email);
      emit(PasswordResetEmailSent(email: email));
    } catch (e) {
      emit(AuthError(message: _handleError(e)));
    }
  }

  Future<void> sendEmailVerification() async {
    try {
      emit(const AuthLoading());
      await _repository.sendEmailVerification();
      emit(const EmailVerificationSent());
    } catch (e) {
      emit(AuthError(message: _handleError(e)));
    }
  }

  /// Check if email has been verified and update all systems
  Future<void> checkEmailVerification() async {
    try {
      final currentUser = _repository.currentUser;
      if (currentUser == null) {
        emit(AuthError(message: S.current.auth_error_generic));
        return;
      }

      // Reload user from Firebase to get latest verification status
      await _repository.reloadUser();
      
      // Get updated user
      final updatedUser = _repository.currentUser;
      if (updatedUser == null) {
        return;
      }

      // If email is now verified, update Supabase and cache
      if (updatedUser.emailVerified) {
        try {
          await SupabaseUserService.saveUserData(updatedUser);
          print('✅ Email verified! Updated in Firebase, Supabase, and cache');
        } catch (e) {
          print('⚠️ Email verified in Firebase, but failed to update Supabase: $e');
          // Still continue - user is verified in Firebase
        }
      }

      // Emit updated state
      emit(AuthUserChanged(
        uid: updatedUser.uid,
        email: updatedUser.email,
        fullName: updatedUser.fullName,
        displayName: updatedUser.displayName,
        photoUrl: updatedUser.photoUrl,
        emailVerified: updatedUser.emailVerified,
      ));
    } catch (e) {
      print('❌ Error checking email verification: $e');
      // Don't emit error state for verification checks
    }
  }

  /// Validate if user still exists in database
  /// If user was deleted by admin, sign out and clear data
  Future<void> validateUser() async {
    try {
      final isValid = await UserValidationService.validateUserOnStartup();
      
      if (!isValid) {
        // User was deleted, emit sign out state
        emit(const AuthSignOutSuccess());
      }
    } catch (e) {
      print('❌ Error validating user: $e');
      // Don't emit error, just log it
    }
  }

  void _listenToAuthStateChanges() {
    _subscription?.cancel();
    _subscription = _repository.authStateChanges.listen((user) {
      if (user != null) {
        emit(AuthUserChanged(
          uid: user.uid,
          email: user.email,
          fullName: user.fullName,
          displayName: user.displayName,
          photoUrl: user.photoUrl,
          emailVerified: user.emailVerified,
        ));
      } else {
        emit(const AuthSignOutSuccess());
      }
    });
  }

  String _handleError(dynamic error) {
    final errorString = error.toString();
    if (errorString.contains('user-not-found')) {
      return S.current.auth_error_user_not_found;
    } else if (errorString.contains('wrong-password')) {
      return S.current.auth_error_wrong_password;
    } else if (errorString.contains('email-already-in-use')) {
      return S.current.auth_error_email_in_use;
    } else if (errorString.contains('weak-password')) {
      return S.current.auth_error_weak_password;
    } else if (errorString.contains('invalid-email')) {
      return S.current.auth_error_invalid_email;
    } else if (errorString.contains('network-request-failed')) {
      return S.current.auth_error_network;
    } else if (errorString.contains('too-many-requests')) {
      return S.current.auth_error_too_many_requests;
    }
    return S.current.auth_error_generic;
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
