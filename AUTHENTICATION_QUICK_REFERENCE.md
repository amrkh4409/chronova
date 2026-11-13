# Authentication System Quick Reference

## File Locations

```
lib/
├── features/authentication/          ← Main authentication module
│   ├── data/                         ← Data layer (Firebase)
│   ├── domain/                       ← Business logic
│   ├── presentation/                 ← UI & State management
│   └── README.md                     ← Detailed documentation
├── service_locator.dart              ← Dependency injection
└── main.dart                         ← App entry point (updated)
```

## Key Files

| File | Purpose |
|------|---------|
| `auth_cubit.dart` | State management for auth |
| `auth_state.dart` | Auth states (Loading, Success, Error, etc.) |
| `firebase_auth_datasource.dart` | Firebase operations |
| `auth_repository_impl.dart` | Repository implementation |
| `auth_user_model.dart` | Data model |
| `auth_user_entity.dart` | Domain entity |
| `sign_in_screen.dart` | Login UI |
| `sign_up_screen.dart` | Registration UI |

## How It Works

### Data Flow
```
UI (Screen) → Cubit → Repository → DataSource → Firebase
                 ↓
              State
```

### Sign In Flow
```
User enters credentials
       ↓
SignInScreen calls context.read<AuthCubit>().signInWithEmail()
       ↓
AuthCubit emits AuthLoading state
       ↓
AuthCubit calls repository.signInWithEmail()
       ↓
Repository calls dataSource.signInWithEmail()
       ↓
DataSource calls Firebase
       ↓
Firebase returns user or throws error
       ↓
Cubit emits AuthSignInSuccess or AuthError
       ↓
BlocListener/BlocBuilder updates UI
```

## Common Usage

### In Your Screens
```dart
// Get cubit
context.read<AuthCubit>()

// Listen to state changes
BlocListener<AuthCubit, AuthState>()

// Build based on state
BlocBuilder<AuthCubit, AuthState>()
```

### Methods Available
```dart
// Sign up with email
authCubit.signUpWithEmail(email, password)

// Sign in with email
authCubit.signInWithEmail(email, password)

// Sign in with Google
authCubit.signInWithGoogle()

// Sign out
authCubit.signOut()

// Forgot password
authCubit.sendPasswordResetEmail(email)

// Email verification
authCubit.sendEmailVerification()
```

## States Emitted

| State | Meaning | Use Case |
|-------|---------|----------|
| `AuthInitial` | Initial state | App startup |
| `AuthLoading` | Processing request | Show loading spinner |
| `AuthSignUpSuccess` | Registration successful | Navigate away, show message |
| `AuthSignInSuccess` | Login successful | Navigate to home |
| `AuthSignOutSuccess` | Logged out | Navigate to login |
| `AuthUserChanged` | User state changed | Update UI |
| `AuthError` | Operation failed | Show error message |
| `PasswordResetEmailSent` | Reset email sent | Show confirmation |
| `EmailVerificationSent` | Verification sent | Show next step |

## Integration Examples

### Example 1: Sign In Screen Integration
```dart
BlocListener<AuthCubit, AuthState>(
  listener: (context, state) {
    if (state is AuthSignInSuccess) {
      Navigator.pushReplacementNamed(context, '/home');
    } else if (state is AuthError) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(state.message)),
      );
    }
  },
  child: SignInScreen(),
)
```

### Example 2: Using Auth Data
```dart
final user = ServiceLocator.authRepository.currentUser;
if (user != null) {
  Text('Welcome, ${user.email}');
}
```

### Example 3: Check User Logged In
```dart
final isLoggedIn = await ServiceLocator.authRepository.isUserSignedIn();
if (isLoggedIn) {
  // Show home screen
} else {
  // Show login screen
}
```

## Screens Ready to Use

1. **SignInScreen** (`sign_in_screen.dart`)
   - Email/password login
   - Google sign-in button
   - Link to sign up
   - Forgot password link

2. **SignUpScreen** (`sign_up_screen.dart`)
   - Email/password registration
   - Password confirmation
   - Form validation
   - Link to sign in

## Custom Components Ready

1. **AuthTextField** - Text input with validation
2. **AuthButton** - Primary action button
3. **SocialSignInButton** - Social provider button

## Error Messages (Auto-handled)

- User not found
- Wrong password
- Email already registered
- Weak password
- Invalid email
- Network error
- Too many requests

## Initialization (Already Done)

In `main.dart`:
```dart
ServiceLocator.setupAuthDependencies();
```

Sets up:
- Firebase Auth datasource
- Auth repository
- Auth Cubit

## What's Implemented

✅ Email/Password Sign Up
✅ Email/Password Sign In
✅ Google Sign-In
✅ Sign Out
✅ Password Reset Email
✅ Email Verification
✅ Error Handling
✅ Loading States
✅ Custom UI Components
✅ Dependency Injection
✅ State Management (Cubit)
✅ Clean Architecture

## Next Steps

1. **Add to Router** - Add authentication routes to your router
2. **Create Auth Screen** - Wrapper to show login/home
3. **Handle Navigation** - Manage auth state transitions
4. **Add Profile** - Extend with user profile management
5. **Add Biometric** - Optional: fingerprint/face auth

## Dependencies Added

```
firebase_core: ^3.15.2
firebase_auth: ^5.1.4
google_sign_in: ^6.2.1
google_sign_in_web: ^0.12.4+2
```

## Testing the System

1. **Test Email Sign Up** - Create new account
2. **Test Email Sign In** - Login with created account
3. **Test Google Sign In** - Use Google account
4. **Test Sign Out** - Logout and verify state
5. **Test Errors** - Try wrong password, invalid email, etc.

## Firebase Configuration Needed

### Email/Password
- ✅ Enable in Firebase Console

### Google Sign-In
- Android: Add SHA-1 fingerprint
- iOS: Add bundle ID
- Web: Add domain

See Firebase Console → Authentication → Sign-in method

## Documentation Files

- `README.md` - Detailed architecture & documentation
- `AUTHENTICATION_SETUP.md` - Setup & integration guide
- This file - Quick reference

## Questions?

1. Check the README files
2. Check code comments
3. Review Firebase docs
4. Check Firebase Console configuration
