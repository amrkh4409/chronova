# Logout Data Clearing Documentation

## Overview
When a user logs out, the app now performs a complete cleanup of all user-related data to ensure a fresh state for the next login.

## What Gets Cleared During Logout

### 1. **Firebase Authentication**
- User session is terminated
- Firebase auth token is removed
- User is signed out from Firebase Auth

**Code:**
```dart
await _firebaseAuth.signOut();
```

### 2. **Google Sign-In**
- Google account session is terminated
- Google auth tokens are removed
- User is signed out from Google Sign-In

**Code:**
```dart
await _googleSignIn.signOut();
```

### 3. **Supabase User Cache**
- Cached user data from Supabase is removed from SharedPreferences
- Ensures no stale user data remains locally
- Cache key: `'cached_user_data'`

**Code:**
```dart
await SupabaseUserService.clearCachedUserData();
```

**What this clears:**
- User profile information (name, email, etc.)
- Subscription status
- Provider information
- Account creation date
- Any other user metadata stored in Supabase

### 4. **OnBoarding Data (User Settings)**
- User preferences and settings are cleared
- Includes work hours, currency, holidays, etc.
- Ensures next user starts with fresh onboarding

**Code:**
```dart
await LocalStorageService.clearOnBoardingData();
```

**What this clears:**
- Work hours settings
- Salary configuration
- Holiday preferences
- Currency selection
- Calculation method (weekly/monthly)
- Week beginning day
- Any other onboarding-related data

## Implementation

### Location
`lib/features/authentication/data/datasources/firebase_auth_datasource.dart`

### Complete SignOut Method
```dart
@override
Future<void> signOut() async {
  try {
    // Sign out from Firebase and Google
    await Future.wait([
      _firebaseAuth.signOut(),
      _googleSignIn.signOut(),
    ]);
    
    // Clear all cached user data
    await Future.wait([
      SupabaseUserService.clearCachedUserData(),
      LocalStorageService.clearOnBoardingData(),
    ]);
    
    print('✅ User signed out and all data cleared');
  } catch (e) {
    print('❌ Error during sign out: $e');
    rethrow;
  }
}
```

## Benefits

### 1. **Privacy & Security**
- No user data remains on the device after logout
- Prevents data leakage between different user accounts
- Ensures compliance with privacy best practices

### 2. **Clean State**
- Next user gets a fresh start
- No confusion from previous user's settings
- Prevents bugs from stale cached data

### 3. **Multi-User Support**
- Device can be safely shared between users
- Each user gets their own fresh experience
- No data mixing between accounts

### 4. **Debugging**
- Easier to debug issues when state is clean
- Reproducible behavior for testing
- No hidden cached data affecting app behavior

## Data Flow

```
User Clicks Logout
    ↓
Confirmation Dialog
    ↓
User Confirms
    ↓
┌─────────────────────────────────────┐
│  Parallel Execution (Step 1)        │
├─────────────────────────────────────┤
│  • Firebase Auth Sign Out           │
│  • Google Sign-In Sign Out          │
└─────────────────────────────────────┘
    ↓
┌─────────────────────────────────────┐
│  Parallel Execution (Step 2)        │
├─────────────────────────────────────┤
│  • Clear Supabase Cache             │
│  • Clear OnBoarding Data            │
└─────────────────────────────────────┘
    ↓
Navigate to Sign-In Screen
```

## What Remains After Logout

The following data is **NOT** cleared (by design):

1. **App Settings**
   - Theme preference (light/dark mode)
   - Language selection
   - Notification settings

2. **App State**
   - Downloaded resources
   - App version info
   - Device-specific settings

3. **Work Records** (if stored locally)
   - Time tracking records
   - Attendance history
   - *Note: These should ideally be tied to user accounts*

## Testing Checklist

- [ ] Logout clears Firebase auth session
- [ ] Logout clears Google Sign-In session
- [ ] Logout clears Supabase cached user data
- [ ] Logout clears onboarding/settings data
- [ ] User can sign in with different account after logout
- [ ] No data from previous user is visible after logout
- [ ] App doesn't crash if logout fails partially
- [ ] Error handling works correctly

## Error Handling

If any step fails during logout:
- Error is logged to console
- Error is re-thrown to be handled by the UI
- User is notified via snackbar
- Partial cleanup is still effective (already completed steps remain cleared)

## Future Improvements

Consider adding:
1. Clear work records tied to the user
2. Clear any downloaded user-specific content
3. Clear notification tokens
4. Revoke API tokens
5. Clear analytics user ID
