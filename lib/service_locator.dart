import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:chronova/features/authentication/data/datasources/firebase_auth_datasource.dart';
import 'package:chronova/features/authentication/data/repositories/auth_repository_impl.dart';
import 'package:chronova/features/authentication/domain/repositories/auth_repository.dart';
import 'package:chronova/features/authentication/presentation/cubits/auth_cubit.dart';
import 'package:chronova/features/subscription/data/datasources/google_play_billing_datasource.dart';
import 'package:chronova/features/subscription/data/datasources/supabase_subscription_datasource.dart';
import 'package:chronova/features/subscription/data/datasources/local_subscription_datasource.dart';
import 'package:chronova/features/subscription/data/repositories/subscription_repository_impl.dart';
import 'package:chronova/features/subscription/domain/repositories/subscription_repository.dart';
import 'package:chronova/features/subscription/presentation/cubit/subscription_cubit.dart';

class ServiceLocator {
  static late FirebaseAuthDataSource _authDataSource;
  static late IAuthRepository _authRepository;

  // Subscription dependencies
  static late GooglePlayBillingDataSource _billingDataSource;
  static late SupabaseSubscriptionDataSource _supabaseSubscriptionDataSource;
  static late LocalSubscriptionDataSource _localSubscriptionDataSource;
  static late ISubscriptionRepository _subscriptionRepository;

  static void setupAuthDependencies() {
    // Data Sources
    final firebaseAuth = FirebaseAuth.instance;
    final googleSignIn = GoogleSignIn();

    // Register FirebaseAuthDataSource as singleton
    _authDataSource = FirebaseAuthDataSource(
      firebaseAuth: firebaseAuth,
      googleSignIn: googleSignIn,
    );

    // Repositories
    _authRepository = AuthRepository(dataSource: _authDataSource);
  }

  static void setupSubscriptionDependencies() {
    // Data Sources
    _billingDataSource = GooglePlayBillingDataSource();
    _supabaseSubscriptionDataSource = SupabaseSubscriptionDataSource();
    _localSubscriptionDataSource = LocalSubscriptionDataSource();

    // Repository
    _subscriptionRepository = SubscriptionRepositoryImpl(
      billingDataSource: _billingDataSource,
      supabaseDataSource: _supabaseSubscriptionDataSource,
      localDataSource: _localSubscriptionDataSource,
    );
  }

  static FirebaseAuthDataSource get authDataSource => _authDataSource;
  static IAuthRepository get authRepository => _authRepository;
  static ISubscriptionRepository get subscriptionRepository => _subscriptionRepository;

  // Create Cubit lazily to avoid initialization issues
  static AuthCubit createAuthCubit() {
    return AuthCubit(repository: _authRepository);
  }

  static SubscriptionCubit createSubscriptionCubit() {
    return SubscriptionCubit(repository: _subscriptionRepository);
  }
}
