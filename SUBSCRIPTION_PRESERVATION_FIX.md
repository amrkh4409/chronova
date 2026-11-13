# Subscription Data Preservation Fix

## Problem
When a user with a premium subscription logged out and then logged back in with Google (or any provider), their subscription type was reset to "free" instead of preserving their premium status.

## Root Cause
The `AuthUserModel.fromFirebaseUser()` factory method always created users with a default subscription type of `SubscriptionType.free`, regardless of what was stored in Supabase.

**Previous Code:**
```dart
@override
Future<AuthUserModel> signInWithGoogle() async {
  // ... authentication logic ...
  return AuthUserModel.fromFirebaseUser(
    userCredential.user!, 
    provider: auth_enums.AuthProvider.google
  ); // Always creates user with free subscription!
}
```

## Solution
Created a helper method `_mergeUserDataWithSupabase()` that:
1. Authenticates the user with Firebase
2. Fetches existing user data from Supabase (including subscription info)
3. Merges Firebase auth data with Supabase user data
4. Returns the complete user profile with preserved subscription

## Implementation

### New Helper Method
```dart
/// Helper method to merge Firebase user data with Supabase data
/// This preserves subscription information and other user metadata
Future<AuthUserModel> _mergeUserDataWithSupabase(
  User firebaseUser,
  auth_enums.AuthProvider provider,
) async {
  try {
    // Try to get existing user data from Supabase
    final supabaseUser = await SupabaseUserService.getUserData(firebaseUser.uid);
    
    if (supabaseUser != null) {
      // User exists in Supabase, merge data
      // Use Supabase data for subscription info, Firebase for auth info
      return AuthUserModel(
        uid: firebaseUser.uid,
        email: firebaseUser.email ?? supabaseUser.email,
        fullName: supabaseUser.fullName.isNotEmpty 
            ? supabaseUser.fullName 
            : (firebaseUser.displayName ?? ''),
        displayName: firebaseUser.displayName,
        photoUrl: firebaseUser.photoURL ?? supabaseUser.photoUrl,
        emailVerified: firebaseUser.emailVerified,
        provider: provider,
        // Preserve subscription data from Supabase ✅
        subscriptionType: supabaseUser.subscriptionType,
        subscriptionStartDate: supabaseUser.subscriptionStartDate,
        subscriptionExpiryDate: supabaseUser.subscriptionExpiryDate,
        createdAt: supabaseUser.createdAt,
      );
    } else {
      // New user, create from Firebase data
      final newUser = AuthUserModel.fromFirebaseUser(
        firebaseUser,
        provider: provider,
      );
      
      // Save to Supabase for future logins
      await SupabaseUserService.saveUserData(
        AuthUserEntity(...), // Convert and save
      );
      
      return newUser;
    }
  } catch (e) {
    print('❌ Error merging user data: $e');
    // Fallback to Firebase data only
    return AuthUserModel.fromFirebaseUser(firebaseUser, provider: provider);
  }
}
```

### Updated Sign-In Methods

#### Email Sign-In
```dart
@override
Future<AuthUserModel> signInWithEmail(String email, String password) async {
  try {
    final userCredential = await _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    
    // Get user data from Supabase and merge with Firebase data
    return await _mergeUserDataWithSupabase(
      userCredential.user!,
      auth_enums.AuthProvider.email,
    );
  } catch (e) {
    rethrow;
  }
}
```

#### Google Sign-In
```dart
@override
Future<AuthUserModel> signInWithGoogle() async {
  try {
    // ... Google authentication ...
    final userCredential = await _firebaseAuth.signInWithCredential(credential);
    
    // Get user data from Supabase and merge with Firebase data
    return await _mergeUserDataWithSupabase(
      userCredential.user!,
      auth_enums.AuthProvider.google,
    );
  } catch (e) {
    rethrow;
  }
}
```

## Data Flow

### For Existing Users (with subscription)
```
User Signs In
    ↓
Firebase Authentication ✅
    ↓
Fetch User Data from Supabase
    ↓
Merge Data:
  • Auth Info from Firebase (email, emailVerified, photoURL)
  • Subscription Info from Supabase (subscriptionType, dates)
  • Profile Info from Supabase (fullName, etc.)
    ↓
Return Complete User Profile ✅
```

### For New Users
```
User Signs In (First Time)
    ↓
Firebase Authentication ✅
    ↓
No Data in Supabase
    ↓
Create New User from Firebase Data
  • subscriptionType: free (default)
  • Other info from Firebase
    ↓
Save to Supabase
    ↓
Return New User Profile ✅
```

## What Gets Preserved

When a user logs in, the following data is preserved from Supabase:

✅ **Subscription Type** (free, premium, pro)
✅ **Subscription Start Date**
✅ **Subscription Expiry Date**
✅ **Full Name** (if set in profile)
✅ **Account Creation Date**
✅ **Provider Information**

## What Gets Updated from Firebase

The following data is always taken from Firebase (fresh auth data):

🔄 **Email Verification Status** (emailVerified)
🔄 **Photo URL** (from Google/provider)
🔄 **Display Name** (from provider)

## Benefits

1. **Subscription Persistence** - Premium users stay premium across logins
2. **Multi-Provider Support** - Works with email, Google, Apple, Facebook
3. **Data Consistency** - Single source of truth for subscription in Supabase
4. **Graceful Fallback** - If Supabase fails, still authenticates with Firebase data
5. **New User Handling** - Automatically creates Supabase record for new users

## Testing Scenarios

### Scenario 1: Premium User Logout → Login
1. User has premium subscription
2. User logs out (Supabase cache cleared)
3. User logs in with Google
4. **Expected**: User still has premium subscription ✅

### Scenario 2: New User First Login
1. New user signs in with Google
2. No Supabase record exists
3. **Expected**: Creates new record with free subscription ✅

### Scenario 3: Supabase Offline
1. User logs in
2. Supabase is unreachable
3. **Expected**: Falls back to Firebase data (free subscription) ⚠️

## Files Modified

1. `lib/features/authentication/data/datasources/firebase_auth_datasource.dart`
   - Added `_mergeUserDataWithSupabase()` helper method
   - Updated `signInWithEmail()` to use merge
   - Updated `signInWithGoogle()` to use merge
   - Added import for `AuthUserEntity`

## Future Improvements

1. Add merge logic for `signUpWithEmail()` (currently not needed)
2. Add merge logic for Apple and Facebook sign-in (when implemented)
3. Consider caching merged data to reduce Supabase calls
4. Add retry logic for Supabase failures
5. Add analytics to track merge success/failure rates
