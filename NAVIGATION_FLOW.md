# Navigation Flow Documentation

## Profile Screen Sign-In/Sign-Out Flow

### Overview
The navigation flow has been updated to handle user authentication state changes properly across different entry points in the app.

## Navigation Scenarios

### 1. **Logout from Profile Screen**

**Flow:**
1. User clicks "Logout" in Profile Screen
2. Confirmation dialog appears
3. If confirmed:
   - User is signed out from Firebase
   - Navigate to Sign-In Screen
   - **Wait for result from Sign-In Screen**
4. **Two possible outcomes:**
   - **User signs in successfully** → Return `true` → Reload profile data and stay on Profile Screen
   - **User cancels/backs out** → Return `null/false` → Pop back to Settings Screen

**Code Location:** `lib/features/settings/presentation/screens/profile.dart`
```dart
// Navigate to sign-in screen and wait for result
final result = await Navigator.of(context).push<bool>(
  MaterialPageRoute(
    builder: (context) => const SignInScreen(),
  ),
);

// If user signed in successfully (result == true), reload data
if (result == true && mounted) {
  await _loadUserData();
} else if (mounted) {
  // If user cancelled or didn't sign in, pop back to settings
  Navigator.of(context).pop();
}
```

### 2. **Sign-In from Onboarding Screen**

**Flow:**
1. User completes onboarding
2. Clicks "Sign In or Create Account"
3. Navigate to Sign-In Screen
4. **Two possible outcomes:**
   - **User signs in successfully** → Return `true` → Navigate to Home Screen
   - **User cancels/backs out** → Return `null/false` → Stay on Onboarding Screen

**Implementation:** The onboarding screen should check the result:
```dart
final result = await Navigator.push<bool>(
  context,
  MaterialPageRoute(builder: (context) => const SignInScreen()),
);

if (result == true) {
  // Navigate to Home Screen
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (context) => const HomeScreen()),
  );
}
```

### 3. **Sign-In from Home Screen (If Needed)**

**Flow:**
1. User clicks a feature that requires authentication
2. Navigate to Sign-In Screen
3. **Two possible outcomes:**
   - **User signs in successfully** → Return `true` → Stay on Home Screen and refresh data
   - **User cancels/backs out** → Return `null/false` → Stay on Home Screen

**Implementation:**
```dart
final result = await Navigator.push<bool>(
  context,
  MaterialPageRoute(builder: (context) => const SignInScreen()),
);

if (result == true) {
  // Refresh home screen data
  _loadData();
}
```

## Sign-In Screen Return Values

The Sign-In Screen returns a boolean value to indicate the result:

- **`true`** - User successfully signed in
- **`null` or `false`** - User cancelled or backed out without signing in

**Code Location:** `lib/features/authentication/presentation/screens/sign_in_screen.dart`
```dart
if (state is AuthSignInSuccess) {
  CustomAuthSnackbar.showSuccess(
    context,
    S.of(context).auth_sign_in_success,
  );
  Future.delayed(const Duration(milliseconds: 500), () {
    if (mounted) {
      Navigator.of(context).pop(true); // Return true on successful sign-in
    }
  });
}
```

## Key Benefits

1. **Context-Aware Navigation**: The app knows where the user came from and navigates accordingly
2. **No Broken States**: Users can't get stuck in authentication screens
3. **Data Refresh**: Profile data is automatically refreshed after successful sign-in
4. **Graceful Cancellation**: Users can cancel sign-in and return to their previous screen
5. **Consistent UX**: Same sign-in screen works for all entry points with different navigation outcomes

## Implementation Checklist

- [x] Profile Screen logout flow
- [x] Sign-In Screen returns success status
- [ ] Onboarding Screen sign-in flow (needs implementation)
- [ ] Home Screen sign-in flow (if applicable)

## Testing Scenarios

1. **Profile Logout → Sign In → Success**
   - Expected: Return to Profile Screen with fresh data

2. **Profile Logout → Cancel Sign In**
   - Expected: Return to Settings Screen

3. **Onboarding → Sign In → Success**
   - Expected: Navigate to Home Screen

4. **Onboarding → Cancel Sign In**
   - Expected: Stay on Onboarding Screen

5. **Home → Sign In → Success**
   - Expected: Stay on Home Screen with refreshed data

6. **Home → Cancel Sign In**
   - Expected: Stay on Home Screen
