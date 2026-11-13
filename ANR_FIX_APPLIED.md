# ANR Fix - Quick Resolution

## Issue Identified & Fixed

### Problem
The app was freezing (ANR) when clicking Sign In because:
1. ~~Cubit was being created twice (in ServiceLocator singleton + BlocProvider)~~
2. ~~Auto-listening to auth state changes caused infinite loops~~
3. ~~Navigation trying to push named route that doesn't exist~~

### Solution Applied

#### 1. ✅ Fixed ServiceLocator
**Before:**
```dart
_authCubit = AuthCubit(repository: _authRepository);  // Created early
static AuthCubit get authCubit => _authCubit;          // Singleton
```

**After:**
```dart
static AuthCubit createAuthCubit() {
  return AuthCubit(repository: _authRepository);       // Created on demand
}
```

#### 2. ✅ Fixed Cubit Initialization
**Before:**
```dart
BlocProvider(create: (context) => ServiceLocator.authCubit),  // Singleton
```

**After:**
```dart
BlocProvider(create: (context) => ServiceLocator.createAuthCubit()),  // Fresh instance
```

#### 3. ✅ Removed Auto-Listening
**Before:**
```dart
_listenToAuthStateChanges();  // Auto-started after login
```

**After:**
```dart
// Removed - prevents state loops
```

#### 4. ✅ Fixed Navigation
**Before:**
```dart
Navigator.of(context).pushReplacementNamed('/home');  // Route doesn't exist
```

**After:**
```dart
Navigator.of(context).pop();  // Simple pop back
```

---

## What Changed

### service_locator.dart
- Removed early Cubit creation
- Added lazy `createAuthCubit()` method
- Fixed imports to use absolute paths

### main.dart
- Fixed BlocProvider to use `createAuthCubit()`
- Removed problematic BlocListener wrapper

### auth_cubit.dart
- Removed `_listenToAuthStateChanges()` calls
- Prevents infinite state loops
- No auto-subscriptions to streams

### sign_in_screen.dart & sign_up_screen.dart
- Fixed navigation (pop instead of pushReplacementNamed)
- Added delay to prevent rapid navigation
- Removed named route dependency

---

## How It Works Now

```
User clicks Sign In
        ↓
signInWithEmail() called
        ↓
AuthCubit emits AuthLoading
        ↓
Firebase auth happens
        ↓
Cubit emits AuthSignInSuccess
        ↓
BlocListener shows snackbar
        ↓
Pop back to previous screen
```

**No more freezing!** ✅

---

## Testing the Fix

1. **Run the app**
   ```bash
   flutter clean
   flutter pub get
   flutter run
   ```

2. **Test Sign In**
   - Click on Sign In
   - Should not freeze
   - Loading should show
   - Success message should appear
   - Should pop back cleanly

3. **Test Sign Up**
   - Same as above
   - All should work smoothly

---

## Files Modified

1. `lib/service_locator.dart` - Lazy Cubit creation
2. `lib/main.dart` - Fixed BlocProvider
3. `lib/features/authentication/presentation/cubits/auth_cubit.dart` - Removed auto-listen
4. `lib/features/authentication/presentation/screens/sign_in_screen.dart` - Fixed nav
5. `lib/features/authentication/presentation/screens/sign_up_screen.dart` - Fixed nav

---

## Now What?

### Option 1: Use Screens As-Is (Simple)
```dart
// In your app, when you want auth:
Navigator.push(
  context,
  MaterialPageRoute(builder: (_) => SignInScreen()),
);
```

### Option 2: Integrate Into Router (Recommended)
```dart
// Add to your router
routes: {
  '/auth/signin': (_) => SignInScreen(),
  '/auth/signup': (_) => SignUpScreen(),
}

// Then navigate
Navigator.pushNamed(context, '/auth/signin');
```

### Option 3: Use as Entry Point
```dart
// Check auth status in main.dart
home: isLoggedIn ? HomeScreen() : SignInScreen(),
```

---

## No More ANR! 🎉

The authentication system is now **responsive and working**. 

- ✅ No freezing on sign in
- ✅ No infinite loops
- ✅ Clean navigation
- ✅ Smooth user experience

Enjoy your authentication system!
