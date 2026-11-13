import 'package:chronova/features/authentication/domain/entities/auth_user_entity.dart';

abstract class IAuthRepository {
  Future<AuthUserEntity> signUpWithEmail(String email, String password, String fullName);
  Future<AuthUserEntity> signInWithEmail(String email, String password);
  Future<AuthUserEntity> signInWithGoogle();
  Future<void> signOut();
  Future<void> sendPasswordResetEmail(String email);
  Future<void> sendEmailVerification();
  Future<void> reloadUser();
  Future<bool> isUserSignedIn();
  Stream<AuthUserEntity?> get authStateChanges;
  AuthUserEntity? get currentUser;
}
