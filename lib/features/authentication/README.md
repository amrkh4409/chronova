# Authentication System Documentation

## Overview
A complete, layered authentication system built with Flutter, Firebase, and Cubit state management. Supports email/password and Google Sign-In authentication.

## Architecture

### Layer Structure
```
lib/features/authentication/
├── data/
│   ├── datasources/          # Firebase Auth implementation
│   ├── models/               # Data models
│   └── repositories/         # Repository implementations
├── domain/
│   ├── entities/             # Business entities
│   └── repositories/         # Repository interfaces
└── presentation/
    ├── cubits/               # State management
    ├── components/           # Reusable UI components
    └── screens/              # Full screens
```

## Layers Explanation

### 1. Data Layer (`data/`)
**Responsibility**: Handle all data operations and Firebase interactions

- **Datasources** (`datasources/firebase_auth_datasource.dart`)
  - `IAuthDataSource`: Abstract interface
  - `FirebaseAuthDataSource`: Firebase implementation
  - Methods: signUp, signIn, Google auth, password reset, email verification

- **Models** (`models/auth_user_model.dart`)
  - `AuthUserModel`: Data representation of user
  - Includes serialization (toMap, fromMap)
  - Firebase user conversion

- **Repositories** (`repositories/auth_repository_impl.dart`)
  - `AuthRepository`: Implements domain repository interface
  - Maps data models to domain entities
  - Handles repository-level error management

### 2. Domain Layer (`domain/`)
**Responsibility**: Business logic and abstract interfaces

- **Entities** (`entities/auth_user_entity.dart`)
  - `AuthUserEntity`: Pure domain representation
  - No data layer dependencies
  - Clean business logic object

- **Repositories** (`repositories/auth_repository.dart`)
  - `IAuthRepository`: Abstract interface
  - Defines contract for authentication operations
  - Implementation-agnostic

### 3. Presentation Layer (`presentation/`)
**Responsibility**: UI and state management

- **Cubits** (`cubits/`)
  - `AuthCubit`: State management
  - Handles authentication events
  - Manages auth state changes
  - Error handling with user-friendly messages

- **States** (`cubits/auth_state.dart`)
  - `AuthInitial`: Initial state
  - `AuthLoading`: Loading state
  - `AuthSignUpSuccess`: Sign up successful
  - `AuthSignInSuccess`: Sign in successful
  - `AuthSignOutSuccess`: Sign out successful
  - `AuthUserChanged`: User state changed
  - `AuthError`: Error with message
  - `PasswordResetEmailSent`: Password reset email sent
  - `EmailVerificationSent`: Verification email sent

- **Components** (`components/`)
  - `AuthTextField`: Custom input field with validation UI
  - `AuthButton`: Primary action button
  - `SocialSignInButton`: Social provider button

- **Screens** (`screens/`)
  - `SignInScreen`: Email/password login
  - `SignUpScreen`: User registration

## Dependency Injection

### Service Locator Pattern
**File**: `lib/service_locator.dart`

```dart
ServiceLocator.setupAuthDependencies();
```

Sets up:
1. Firebase Auth datasource
2. Auth repository
3. Auth Cubit

Used in `main.dart` during app initialization.

## Usage Examples

### Sign Up
```dart
context.read<AuthCubit>().signUpWithEmail(email, password);
```

### Sign In
```dart
context.read<AuthCubit>().signInWithEmail(email, password);
```

### Google Sign In
```dart
context.read<AuthCubit>().signInWithGoogle();
```

### Sign Out
```dart
context.read<AuthCubit>().signOut();
```

### Password Reset
```dart
context.read<AuthCubit>().sendPasswordResetEmail(email);
```

### Listen to Auth State
```dart
BlocListener<AuthCubit, AuthState>(
  listener: (context, state) {
    if (state is AuthSignInSuccess) {
      // Navigate to home
    } else if (state is AuthError) {
      // Show error message
    }
  },
  child: child,
)
```

## Integration with Main App

### 1. Initialize in main()
```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(...);
  ServiceLocator.setupAuthDependencies();
  // ... other initializations
}
```

### 2. Provide Cubit in MultiBlocProvider
```dart
BlocProvider(create: (context) => ServiceLocator.authCubit),
```

### 3. Listen to Auth State Changes
```dart
BlocListener<AuthCubit, AuthState>(
  listener: (context, state) {
    if (state is AuthSignOutSuccess) {
      Navigator.of(context).pushReplacementNamed('/auth');
    }
  },
  child: home,
)
```

## Firebase Setup

### Required Dependencies (added to pubspec.yaml)
```yaml
dependencies:
  firebase_core: ^4.2.1
  firebase_auth: ^5.1.4
  google_sign_in: ^6.2.1
  google_sign_in_web: ^0.12.4+2
```

### Firebase Console Configuration
1. Enable Email/Password authentication
2. Enable Google Sign-In
3. Add OAuth 2.0 credentials (Google project)
4. Configure web domain for Google OAuth
5. Add SHA-1 fingerprint for Android

## Custom Components

### AuthTextField
Customizable text input with validation UI
- Password toggle for secure fields
- Icon support
- Form validation integration
- Theme-aware styling

### AuthButton
Primary action button with loading state
- Loading animation
- Disabled state handling
- Customizable height and border radius

### SocialSignInButton
Social provider button (Google, etc.)
- Icon + label layout
- Loading state
- Outlined style

## Error Handling

The Cubit automatically handles Firebase errors and converts them to user-friendly messages:

- User not found
- Wrong password
- Email already in use
- Weak password
- Invalid email format
- Network errors
- Too many requests

## Features

✅ Email/Password Sign Up
✅ Email/Password Sign In
✅ Google Sign-In
✅ Sign Out
✅ Password Reset
✅ Email Verification
✅ Auth State Persistence
✅ Error Handling
✅ Loading States
✅ Custom UI Components

## Security Best Practices

1. **Password Security**: Firebase handles encryption
2. **Token Management**: Firebase manages tokens automatically
3. **Network Security**: HTTPS enforced by Firebase
4. **Input Validation**: Validated on both client and server
5. **Error Messages**: Generic messages prevent user enumeration
6. **Google OAuth**: Verified through official Google SDK

## Testing Integration

To test the authentication system:

1. Sign Up with email/password
2. Sign In with email/password
3. Sign In with Google
4. Verify auth state changes
5. Test error scenarios
6. Test password reset
7. Verify sign out behavior

## Next Steps

1. Create Forgot Password screen
2. Implement email verification flow
3. Add profile management
4. Integrate with existing features
5. Add biometric authentication
6. Implement session management
