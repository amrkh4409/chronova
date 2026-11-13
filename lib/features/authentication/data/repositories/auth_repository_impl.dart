import 'package:chronova/features/authentication/data/datasources/firebase_auth_datasource.dart';
import 'package:chronova/features/authentication/data/models/auth_user_model.dart';
import 'package:chronova/features/authentication/domain/entities/auth_user_entity.dart';
import 'package:chronova/features/authentication/domain/repositories/auth_repository.dart';

class AuthRepository implements IAuthRepository {
  final FirebaseAuthDataSource _dataSource;

  AuthRepository({required FirebaseAuthDataSource dataSource})
      : _dataSource = dataSource;

  @override
  Future<AuthUserEntity> signUpWithEmail(String email, String password, String fullName) async {
    try {
      final model = await _dataSource.signUpWithEmail(email, password, fullName);
      return _mapModelToEntity(model);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<AuthUserEntity> signInWithEmail(String email, String password) async {
    try {
      final model = await _dataSource.signInWithEmail(email, password);
      return _mapModelToEntity(model);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<AuthUserEntity> signInWithGoogle() async {
    try {
      final model = await _dataSource.signInWithGoogle();
      return _mapModelToEntity(model);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await _dataSource.signOut();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _dataSource.sendPasswordResetEmail(email);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> sendEmailVerification() async {
    try {
      await _dataSource.sendEmailVerification();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> reloadUser() async {
    try {
      await _dataSource.reloadUser();
    } catch (e) {
      rethrow;
    }
  }


  @override
  Future<bool> isUserSignedIn() async {
    try {
      return await _dataSource.isUserSignedIn();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Stream<AuthUserEntity?> get authStateChanges {
    return _dataSource.authStateChanges.map((model) {
      return model != null ? _mapModelToEntity(model) : null;
    });
  }

  @override
  AuthUserEntity? get currentUser {
    final model = _dataSource.currentUser;
    return model != null ? _mapModelToEntity(model) : null;
  }

  AuthUserEntity _mapModelToEntity(AuthUserModel model) {
    return AuthUserEntity(
      uid: model.uid,
      email: model.email,
      fullName: model.fullName,
      displayName: model.displayName,
      photoUrl: model.photoUrl,
      emailVerified: model.emailVerified,
      provider: model.provider,
      subscriptionType: model.subscriptionType,
      createdAt: model.createdAt,
    );
  }
}
