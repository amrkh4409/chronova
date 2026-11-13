part of 'auth_cubit.dart';

abstract class AuthState {
  const AuthState();
}

class AuthInitial extends AuthState {
  const AuthInitial();
}

class AuthLoading extends AuthState {
  const AuthLoading();
}

class AuthSignUpSuccess extends AuthState {
  final String uid;
  final String email;
  final String fullName;
  final bool shouldShowSubscriptionPrompt;

  const AuthSignUpSuccess({
    required this.uid,
    required this.email,
    required this.fullName,
    this.shouldShowSubscriptionPrompt = false,
  });
}

class AuthSignInSuccess extends AuthState {
  final String uid;
  final String email;
  final String fullName;
  final String? displayName;
  final String? photoUrl;
  final bool shouldShowSubscriptionPrompt;

  const AuthSignInSuccess({
    required this.uid,
    required this.email,
    required this.fullName,
    this.displayName,
    this.photoUrl,
    this.shouldShowSubscriptionPrompt = false,
  });
}

class AuthSignOutSuccess extends AuthState {
  const AuthSignOutSuccess();
}

class AuthUserChanged extends AuthState {
  final String? uid;
  final String? email;
  final String? fullName;
  final String? displayName;
  final String? photoUrl;
  final bool emailVerified;

  const AuthUserChanged({
    this.uid,
    this.email,
    this.fullName,
    this.displayName,
    this.photoUrl,
    this.emailVerified = false,
  });
}

class AuthError extends AuthState {
  final String message;

  const AuthError({required this.message});
}

class PasswordResetEmailSent extends AuthState {
  final String email;

  const PasswordResetEmailSent({required this.email});
}

class EmailVerificationSent extends AuthState {
  const EmailVerificationSent();
}
