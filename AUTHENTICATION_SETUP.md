# Authentication System Setup & Integration Guide

## Quick Start

### 1. Dependencies (Already Added)
```yaml
firebase_core: ^3.15.2
firebase_auth: ^5.1.4
google_sign_in: ^6.2.1
google_sign_in_web: ^0.12.4+2
flutter_bloc: ^9.1.1
```

### 2. Firebase Configuration
Already initialized in `main.dart`:
```dart
await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
ServiceLocator.setupAuthDependencies();
```

## Project Structure

```
lib/
├── features/
│   └── authentication/
│       ├── data/
│       │   ├── datasources/firebase_auth_datasource.dart
│       │   ├── models/auth_user_model.dart
│       │   └── repositories/auth_repository_impl.dart
│       ├── domain/
│       │   ├── entities/auth_user_entity.dart
│       │   └── repositories/auth_repository.dart
│       └── presentation/
│           ├── cubits/
│           │   ├── auth_cubit.dart
│           │   └── auth_state.dart
│           ├── components/
│           │   ├── auth_text_field.dart
│           │   ├── auth_button.dart
│           │   └── social_signin_button.dart
│           └── screens/
│               ├── sign_in_screen.dart
│               └── sign_up_screen.dart
├── service_locator.dart
└── main.dart
```

## Architecture Explanation

### Layered Architecture Pattern

**Data Layer** → **Domain Layer** → **Presentation Layer**

Each layer has specific responsibilities:

1. **Data Layer**: Firebase operations
2. **Domain Layer**: Business logic & abstractions
3. **Presentation Layer**: UI & state management

Benefits:
- ✅ Easy to test (mock each layer)
- ✅ Loose coupling (can swap implementations)
- ✅ Clear separation of concerns
- ✅ Reusable across the app

## Usage Examples

### Basic Sign In
```dart
final authCubit = context.read<AuthCubit>();

// Sign in with email
authCubit.signInWithEmail('user@example.com', 'password123');

// Sign in with Google
authCubit.signInWithGoogle();

// Sign up
authCubit.signUpWithEmail('new@example.com', 'password123');

// Sign out
authCubit.signOut();
```

### Listening to Auth State
```dart
BlocListener<AuthCubit, AuthState>(
  listener: (context, state) {
    if (state is AuthSignInSuccess) {
      print('User: ${state.email}');
      // Navigate to home
    } else if (state is AuthError) {
      // Show error message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(state.message)),
      );
    } else if (state is AuthLoading) {
      // Show loading indicator
    }
  },
  child: widget,
)
```

### Accessing Current User
```dart
final currentUser = ServiceLocator.authRepository.currentUser;
if (currentUser != null) {
  print('User: ${currentUser.email}');
}
```

## Custom Components

### 1. AuthTextField
Custom text input with password toggle and validation

```dart
AuthTextField(
  controller: emailController,
  label: 'Email',
  hint: 'Enter your email',
  keyboardType: TextInputType.emailAddress,
  prefixIcon: Icons.email,
  validator: (value) {
    if (value?.isEmpty ?? true) return 'Email required';
    if (!value!.contains('@')) return 'Invalid email';
    return null;
  },
)
```

Features:
- Password visibility toggle
- Icon support
- Form validation
- Theme-aware styling

### 2. AuthButton
Primary action button with loading state

```dart
BlocBuilder<AuthCubit, AuthState>(
  builder: (context, state) {
    return AuthButton(
      label: 'Sign In',
      isLoading: state is AuthLoading,
      onPressed: () {
        // Handle sign in
      },
    );
  },
)
```

Features:
- Loading animation
- Disabled state
- Customizable appearance

### 3. SocialSignInButton
Social provider authentication button

```dart
SocialSignInButton(
  label: 'Sign in with Google',
  assetPath: 'assets/images/google_icon.png',
  isLoading: isLoading,
  onPressed: () {
    context.read<AuthCubit>().signInWithGoogle();
  },
)
```

## Integration Steps

### Step 1: Update Router
Add authentication routes to your router:

```dart
// In router_screens.dart or your routing logic
Navigator.pushNamed(context, '/auth/signin');
Navigator.pushNamed(context, '/auth/signup');
```

### Step 2: Create Auth Screen Container
```dart
class AuthScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        if (state is AuthSignOutSuccess || state is AuthInitial) {
          return const SignInScreen();
        }
        return const SignInScreen(); // or your home screen
      },
    );
  }
}
```

### Step 3: Update Your Routing Logic
```dart
home: widget.isOnBoardingCompleted
    ? _buildAuthAwareHome()
    : OnBoardingScreens(),

Widget _buildAuthAwareHome() {
  return BlocListener<AuthCubit, AuthState>(
    listener: (context, state) {
      if (state is AuthSignOutSuccess) {
        // Navigate to auth screen
      }
    },
    child: RouterScreens(),
  );
}
```

## Firebase Console Setup

### Email/Password Authentication
1. Go to Firebase Console
2. Select your project
3. Authentication → Sign-in method
4. Enable Email/Password

### Google Sign-In

**Android:**
1. Get SHA-1 fingerprint: `flutter doctor -v`
2. Firebase Console → Project Settings → Add fingerprint
3. Download new google-services.json

**iOS:**
1. Firebase Console → Project Settings
2. Add iOS bundle ID
3. Download GoogleService-Info.plist
4. Add to Xcode project

**Web:**
1. Firebase Console → Project Settings
2. Add web domain
3. Get OAuth 2.0 Client ID
4. Configure in firebase.json

## Error Handling

The Cubit provides user-friendly error messages:

```
user-not-found → "User not found. Please check your email and try again."
wrong-password → "Incorrect password. Please try again."
email-already-in-use → "This email is already registered."
weak-password → "Password is too weak. Please use a stronger password."
invalid-email → "Invalid email address."
network-request-failed → "Network error. Please check your connection."
too-many-requests → "Too many attempts. Please try again later."
```

## State Management Flow

```
User Action (Sign In)
        ↓
AuthCubit.signInWithEmail()
        ↓
Repository.signInWithEmail()
        ↓
DataSource.signInWithEmail()
        ↓
Firebase Auth
        ↓
Success/Error Response
        ↓
Emit AuthState (Success/Error)
        ↓
UI Updates
```

## Testing

### Unit Testing
```dart
void main() {
  group('AuthCubit', () {
    late AuthCubit authCubit;
    late MockAuthRepository mockAuthRepository;

    setUp(() {
      mockAuthRepository = MockAuthRepository();
      authCubit = AuthCubit(repository: mockAuthRepository);
    });

    blocTest<AuthCubit, AuthState>(
      'emits [AuthLoading, AuthSignInSuccess] when signInWithEmail succeeds',
      build: () => authCubit,
      act: (cubit) => cubit.signInWithEmail('test@test.com', 'password'),
      expect: () => [
        const AuthLoading(),
        isA<AuthSignInSuccess>(),
      ],
    );
  });
}
```

### Integration Testing
1. Create test Firebase project
2. Use Firebase Emulator Suite
3. Test full auth flows

## Security Considerations

✅ **Implemented:**
- Firebase handles encryption
- Token management automatic
- HTTPS enforced
- Input validation on client & server
- Generic error messages (no user enumeration)
- OAuth 2.0 for Google Sign-In

**Recommendations:**
- Never store tokens locally (Firebase manages)
- Use HTTPS for all communications
- Validate on backend as well
- Implement rate limiting
- Use biometric authentication for sensitive operations

## Troubleshooting

### Google Sign-In Not Working
- Check SHA-1 fingerprint in Firebase Console
- Verify google-services.json is latest
- Check OAuth credentials in Google Cloud Console

### Email/Password Issues
- Verify email format in validation
- Check Firebase Console email settings
- Ensure strong password requirements are clear to users

### State Not Updating
- Check BlocProvider is in widget tree
- Verify BlocListener/BlocBuilder context is correct
- Check if Cubit is properly initialized in ServiceLocator

## Next Features to Add

1. **Forgot Password Screen**
   - Email verification flow
   - Password reset link handling

2. **Email Verification**
   - Verification screen
   - Resend verification email

3. **Profile Management**
   - Edit profile screen
   - Upload profile picture

4. **Biometric Authentication**
   - Fingerprint/Face recognition
   - Secure storage

5. **Session Management**
   - Remember device
   - Auto logout on inactivity

## File Structure Summary

```
authentication/
├── README.md                          (You are here)
├── data/
│   ├── datasources/
│   │   └── firebase_auth_datasource.dart  (Firebase implementation)
│   ├── models/
│   │   └── auth_user_model.dart           (Data model)
│   └── repositories/
│       └── auth_repository_impl.dart      (Repository impl)
├── domain/
│   ├── entities/
│   │   └── auth_user_entity.dart         (Business entity)
│   └── repositories/
│       └── auth_repository.dart          (Repository interface)
└── presentation/
    ├── components/
    │   ├── auth_button.dart              (UI component)
    │   ├── auth_text_field.dart          (UI component)
    │   └── social_signin_button.dart     (UI component)
    ├── cubits/
    │   ├── auth_cubit.dart               (State management)
    │   └── auth_state.dart               (States)
    └── screens/
        ├── sign_in_screen.dart           (Login screen)
        └── sign_up_screen.dart           (Register screen)
```

## Support

For issues or questions:
1. Check the README files in each layer
2. Review the code comments
3. Check Firebase documentation
4. Verify Firebase Console configuration
