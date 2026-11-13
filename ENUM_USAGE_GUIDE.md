# Using Enums for Type Safety

## 🎯 Overview

The authentication system now uses **type-safe enums** instead of strings for `provider` and `subscriptionType`. This prevents typos and makes the code more maintainable.

## 📁 Enum Definitions

Located in: `lib/core/enums/auth_enums.dart`

### AuthProvider Enum

```dart
enum AuthProvider {
  email,
  google,
  apple,
  facebook;
}
```

**Methods:**
- `toValue()` - Convert to string for database storage
- `fromValue(String)` - Create enum from string
- `displayName` - Get user-friendly name ("Email", "Google", etc.)
- `iconName` - Get icon identifier for UI

### SubscriptionType Enum

```dart
enum SubscriptionType {
  free,
  premium,
  pro;
}
```

**Methods:**
- `toValue()` - Convert to string for database storage
- `fromValue(String)` - Create enum from string
- `displayName` - Get user-friendly name ("Free", "Premium", "Pro")
- `isPremium` - Check if premium or higher
- `isFree` - Check if free tier
- `level` - Get numeric level (0=free, 1=premium, 2=pro)
- `isHigherThan(other)` - Compare subscription levels
- `colorHex` - Get color for UI display

## ✅ Benefits

### Before (Strings):
```dart
// ❌ Easy to make typos
user.provider = 'gogle';  // Typo!
user.subscriptionType = 'premum';  // Typo!

// ❌ No autocomplete
if (user.subscriptionType == 'premium') { }

// ❌ No compile-time checking
user.provider = 'invalid';  // Compiles but wrong!
```

### After (Enums):
```dart
// ✅ Type-safe, autocomplete works
user.provider = AuthProvider.google;
user.subscriptionType = SubscriptionType.premium;

// ✅ Compile-time checking
user.provider = AuthProvider.gogle;  // Won't compile!

// ✅ Easy to use
if (user.subscriptionType.isPremium) { }
```

## 💡 Usage Examples

### Example 1: Check Provider
```dart
final user = await SupabaseUserService.getUserData(uid);

if (user != null) {
  switch (user.provider) {
    case AuthProvider.email:
      print('Signed in with email');
      break;
    case AuthProvider.google:
      print('Signed in with Google');
      break;
    case AuthProvider.apple:
      print('Signed in with Apple');
      break;
    case AuthProvider.facebook:
      print('Signed in with Facebook');
      break;
  }
  
  // Or use display name
  print('Provider: ${user.providerDisplayName}');
}
```

### Example 2: Check Subscription
```dart
final user = await SupabaseUserService.getUserData(uid);

if (user != null) {
  // Simple check
  if (user.subscriptionType.isPremium) {
    print('Premium features unlocked! 🌟');
  }
  
  // Specific check
  if (user.subscriptionType == SubscriptionType.pro) {
    print('Pro user! 🚀');
  }
  
  // Display name
  print('Subscription: ${user.subscriptionDisplayName}');
  
  // Compare levels
  if (user.subscriptionType.isHigherThan(SubscriptionType.free)) {
    print('Paid subscriber!');
  }
}
```

### Example 3: Update Subscription
```dart
// In Supabase or via API
await SupabaseUserService.updateUserData(uid, {
  'subscription_type': SubscriptionType.premium.toValue()
});
```

### Example 4: UI with Provider Icons
```dart
Widget buildProviderBadge(AuthProvider provider) {
  return Row(
    children: [
      Icon(getIconForProvider(provider.iconName)),
      SizedBox(width: 8),
      Text(provider.displayName),
    ],
  );
}
```

### Example 5: Subscription Badge with Color
```dart
Widget buildSubscriptionBadge(SubscriptionType subscription) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      color: Color(int.parse(subscription.colorHex.substring(1), radix: 16) + 0xFF000000),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Text(
      subscription.displayName,
      style: TextStyle(color: Colors.white),
    ),
  );
}
```

### Example 6: Feature Gating
```dart
Widget build(BuildContext context) {
  return FutureBuilder<AuthUserEntity?>(
    future: SupabaseUserService.getUserData(currentUserId),
    builder: (context, snapshot) {
      if (snapshot.hasData) {
        final user = snapshot.data!;
        
        // Show different UI based on subscription
        return Column(
          children: [
            // Free features
            FreeFeatureWidget(),
            
            // Premium features
            if (user.subscriptionType.isPremium)
              PremiumFeatureWidget(),
            
            // Pro-only features
            if (user.subscriptionType == SubscriptionType.pro)
              ProFeatureWidget(),
              
            // Upgrade button for non-premium
            if (user.subscriptionType.isFree)
              UpgradeButton(),
          ],
        );
      }
      return CircularProgressIndicator();
    },
  );
}
```

## 🔄 Database Integration

### Saving to Database
Enums are automatically converted to strings:
```dart
// Enum → String
user.provider.toValue()  // "email"
user.subscriptionType.toValue()  // "premium"
```

### Loading from Database
Strings are automatically converted to enums:
```dart
// String → Enum
AuthProvider.fromValue("google")  // AuthProvider.google
SubscriptionType.fromValue("pro")  // SubscriptionType.pro
```

### Safe Fallbacks
If an invalid value is found, it defaults safely:
```dart
AuthProvider.fromValue("invalid")  // → AuthProvider.email
SubscriptionType.fromValue("invalid")  // → SubscriptionType.free
```

## 🎨 Enum Properties

### AuthProvider Properties

| Enum Value | `toValue()` | `displayName` | `iconName` |
|------------|-------------|---------------|------------|
| `AuthProvider.email` | "email" | "Email" | "email" |
| `AuthProvider.google` | "google" | "Google" | "google" |
| `AuthProvider.apple` | "apple" | "Apple" | "apple" |
| `AuthProvider.facebook` | "facebook" | "Facebook" | "facebook" |

### SubscriptionType Properties

| Enum Value | `toValue()` | `displayName` | `level` | `isPremium` | `colorHex` |
|------------|-------------|---------------|---------|-------------|------------|
| `SubscriptionType.free` | "free" | "Free" | 0 | false | "#9E9E9E" |
| `SubscriptionType.premium` | "premium" | "Premium" | 1 | true | "#FFD700" |
| `SubscriptionType.pro` | "pro" | "Pro" | 2 | true | "#9C27B0" |

## 🚀 Adding New Values

### Add New Provider (e.g., Twitter)

1. **Update enum:**
```dart
enum AuthProvider {
  email,
  google,
  apple,
  facebook,
  twitter;  // ← Add here
}
```

2. **Add display name:**
```dart
String get displayName {
  switch (this) {
    // ... existing cases
    case AuthProvider.twitter:
      return 'Twitter';
  }
}
```

3. **Add icon name:**
```dart
String get iconName {
  switch (this) {
    // ... existing cases
    case AuthProvider.twitter:
      return 'twitter';
  }
}
```

4. **Use it:**
```dart
return AuthUserModel.fromFirebaseUser(
  user,
  provider: AuthProvider.twitter
);
```

### Add New Subscription Tier (e.g., Enterprise)

1. **Update enum:**
```dart
enum SubscriptionType {
  free,
  premium,
  pro,
  enterprise;  // ← Add here
}
```

2. **Update properties:**
```dart
String get displayName {
  // ... existing cases
  case SubscriptionType.enterprise:
    return 'Enterprise';
}

int get level {
  // ... existing cases
  case SubscriptionType.enterprise:
    return 3;
}

String get colorHex {
  // ... existing cases
  case SubscriptionType.enterprise:
    return '#00BCD4';  // Cyan
}
```

## ⚠️ Important Notes

1. **Database values are lowercase**: `"email"`, `"google"`, `"free"`, `"premium"`
2. **Enums are case-sensitive**: Use `AuthProvider.email`, not `AuthProvider.Email`
3. **Always use `.toValue()` when saving**: Don't save enum directly to database
4. **Always use `.fromValue()` when loading**: Convert database strings to enums
5. **Naming conflict**: Firebase has its own `AuthProvider` class, so we use `auth_enums.AuthProvider` in datasource

## 🎯 Best Practices

✅ **DO:**
```dart
// Use enum values
user.provider = AuthProvider.google;

// Use helper methods
if (user.subscriptionType.isPremium) { }

// Use display names for UI
Text(user.providerDisplayName);
```

❌ **DON'T:**
```dart
// Don't use strings
user.provider = 'google';  // Won't compile!

// Don't compare with strings
if (user.subscriptionType == 'premium') { }  // Won't compile!

// Don't save enum directly
database.save({'provider': user.provider});  // Wrong!
database.save({'provider': user.provider.toValue()});  // Correct!
```

---

**Your code is now type-safe and easier to maintain!** 🎉
