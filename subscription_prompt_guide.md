## Subscription Prompt Implementation Guide

### Overview
The subscription system now includes prompts to encourage free users to upgrade to premium. This is implemented in two places:

### 1. Profile Screen Upgrade Card
**Location:** `lib/features/settings/presentation/screens/profile.dart`

**What it does:**
- Displays a prominent upgrade card for free users in their profile
- Shows "Subscribe to Premium" with premium features description
- Tapping the card navigates to the subscription page
- Only visible when user has free subscription status

**Implementation:**
```dart
// Card is shown conditionally
if (!_currentUser!.subscriptionType.isPremium) ...[
  const SizedBox(height: 15),
  _buildUpgradeToPremiumCard(),
],
```

### 2. Post-Authentication Subscription Check
**Location:** `lib/features/authentication/presentation/cubits/auth_cubit.dart`

**What it does:**
- After successful login or signup, checks if user is on free plan
- Sets `shouldShowSubscriptionPrompt` flag in auth state
- This flag can be used by auth screens to redirect to subscription page

**Implementation:**
```dart
// In signInWithEmail, signUpWithEmail, and signInWithGoogle:
final shouldShowPrompt = !user.subscriptionType.isPremium;

emit(AuthSignInSuccess(
  // ... other fields
  shouldShowSubscriptionPrompt: shouldShowPrompt,
));
```

### 3. How to Use the Subscription Prompt Flag

To redirect users to the subscription page after authentication, add a `BlocListener` in your auth screens:

```dart
BlocListener<AuthCubit, AuthState>(
  listener: (context, state) {
    if (state is AuthSignInSuccess && state.shouldShowSubscriptionPrompt) {
      // Navigate to subscription page
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const SubscriptionPage(),
        ),
      );
    } else if (state is AuthSignUpSuccess && state.shouldShowSubscriptionPrompt) {
      // Navigate to subscription page
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const SubscriptionPage(),
        ),
      );
    }
  },
  child: // Your auth screen UI
)
```

### 4. Pricing from Google Play Console

The subscription pricing is automatically fetched from Google Play Console via the `GooglePlayBillingDataSource`:

**Product ID:** `monthly_premium` (configured in `google_play_billing_datasource.dart`)

**How it works:**
1. The `SubscriptionPage` calls `cubit.loadProductDetails()`
2. This fetches product details from Google Play Billing API
3. The price is displayed from the product details
4. No hardcoded pricing - all prices come from Google Play Console

**To configure pricing:**
1. Go to Google Play Console → Your App → Monetize → Subscriptions
2. Create/edit subscription with ID: `monthly_premium`
3. Set your desired price
4. The app will automatically display this price

### Summary
- ✅ Profile screen shows upgrade card for free users
- ✅ Auth cubit checks subscription status after login/signup
- ✅ Auth states include `shouldShowSubscriptionPrompt` flag
- ✅ Pricing fetched dynamically from Google Play Console
- ⚠️ Auth screens need BlocListener to handle redirect (see example above)
