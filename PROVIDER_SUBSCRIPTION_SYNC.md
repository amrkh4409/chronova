# Provider & Subscription System + Connectivity Sync

## 🎯 New Features Added

### 1. **Provider Tracking**
- Tracks which authentication method was used (email, google, apple, etc.)
- Automatically set during sign-up/sign-in
- Stored in both Supabase and local cache

### 2. **Subscription System**
- User subscription levels: `free`, `premium`, `pro`
- Defaults to `free` for new users
- Can be upgraded/downgraded via Supabase
- Helper methods: `user.isPremium`, `user.isFree`

### 3. **Connectivity Service**
- Checks if device is online
- Automatically syncs data from Supabase when online
- Updates local SharedPreferences cache
- Periodic sync every 5 minutes
- Manual sync on demand

## 📊 Database Schema Update

### Run This SQL in Supabase:

```sql
-- Add new columns to existing table
ALTER TABLE users ADD COLUMN IF NOT EXISTS provider TEXT DEFAULT 'email';
ALTER TABLE users ADD COLUMN IF NOT EXISTS subscription_type TEXT DEFAULT 'free';

-- Create index for faster subscription queries
CREATE INDEX IF NOT EXISTS idx_users_subscription ON users(subscription_type);
```

**Or create fresh table:**
```sql
CREATE TABLE IF NOT EXISTS users (
  uid TEXT PRIMARY KEY,
  email TEXT NOT NULL UNIQUE,
  full_name TEXT NOT NULL,
  display_name TEXT,
  photo_url TEXT,
  email_verified BOOLEAN DEFAULT FALSE,
  provider TEXT DEFAULT 'email',
  subscription_type TEXT DEFAULT 'free',
  created_at TIMESTAMP WITH TIME ZONE NOT NULL,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_users_email ON users(email);
CREATE INDEX IF NOT EXISTS idx_users_subscription ON users(subscription_type);

ALTER TABLE users DISABLE ROW LEVEL SECURITY;
```

## 🔧 How It Works

### Provider Assignment
- **Email Sign-Up**: `provider = 'email'`
- **Google Sign-In**: `provider = 'google'`
- **Apple Sign-In**: `provider = 'apple'` (if implemented)

### Subscription Management
```dart
// Check subscription status
if (user.isPremium) {
  // Show premium features
} else {
  // Show free features or upgrade prompt
}

// Update subscription (in Supabase dashboard or via API)
await SupabaseUserService.updateUserData(uid, {
  'subscription_type': 'premium'
});
```

### Connectivity Sync

#### Automatic Sync
- Syncs on app startup
- Syncs every 5 minutes while app is running
- Only syncs when device is online

#### Manual Sync
```dart
// In your code
await ConnectivityService.syncUserDataFromSupabase();

// Or using the service instance
final connectivity = ConnectivityService();
await connectivity.syncNow();
```

#### Check Online Status
```dart
final isOnline = await ConnectivityService.isOnline();
if (isOnline) {
  // Device has internet
} else {
  // Device is offline
}
```

## 📁 New Files Created

### 1. `lib/core/services/connectivity/connectivity_service.dart`
- Connectivity checking
- Automatic data synchronization
- Periodic sync management

## 🔄 Modified Files

### Domain Layer
- ✏️ `auth_user_entity.dart` - Added `provider` and `subscriptionType` fields
- ✏️ Added helper methods: `isPremium`, `isFree`

### Data Layer
- ✏️ `auth_user_model.dart` - Added provider and subscription fields
- ✏️ `firebase_auth_datasource.dart` - Sets provider based on auth method
- ✏️ `auth_repository_impl.dart` - Maps provider and subscription

### Services
- ✏️ `supabase_user_service.dart` - Saves/retrieves provider and subscription
- ➕ `connectivity_service.dart` - NEW: Handles connectivity and sync

### Main App
- ✏️ `main.dart` - Initializes connectivity service and starts periodic sync

## 💡 Usage Examples

### Example 1: Check User Subscription
```dart
final user = await SupabaseUserService.getUserData(uid);

if (user != null) {
  if (user.isPremium) {
    print('Welcome Premium User! 🌟');
    // Unlock premium features
  } else {
    print('Free User - Consider upgrading!');
    // Show upgrade prompt
  }
  
  print('Signed in with: ${user.provider}');
}
```

### Example 2: Upgrade User to Premium
```dart
// In Supabase dashboard or via your backend
await SupabaseUserService.updateUserData(userId, {
  'subscription_type': 'premium'
});

// Then sync to update local cache
await ConnectivityService.syncUserDataFromSupabase();
```

### Example 3: Manual Sync Button
```dart
ElevatedButton(
  onPressed: () async {
    final online = await ConnectivityService.isOnline();
    if (online) {
      await ConnectivityService.syncUserDataFromSupabase();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('✅ Data synced!')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('📴 No internet connection')),
      );
    }
  },
  child: Text('Sync Data'),
)
```

### Example 4: Show Different UI Based on Subscription
```dart
Widget build(BuildContext context) {
  return FutureBuilder<AuthUserEntity?>(
    future: SupabaseUserService.getUserData(currentUserId),
    builder: (context, snapshot) {
      if (snapshot.hasData) {
        final user = snapshot.data!;
        
        if (user.isPremium) {
          return PremiumDashboard();
        } else {
          return FreeDashboard(
            onUpgrade: () {
              // Show upgrade screen
            },
          );
        }
      }
      return CircularProgressIndicator();
    },
  );
}
```

## 🎨 Console Output

When syncing, you'll see helpful console messages:

```
🌐 Device is ONLINE
🔄 Syncing user data from Supabase...
✅ User data synced successfully
   - Provider: email
   - Subscription: free
⏰ Periodic sync started (every 5 minutes)
```

Or when offline:
```
📴 Device is OFFLINE
📴 Cannot sync: Device is offline
```

## 🔐 Security Notes

- Provider field is read-only (set automatically)
- Subscription changes should be done server-side
- Local cache is for offline access only
- Always validate subscription status server-side for premium features

## 🚀 Testing

### Test Provider Tracking
1. Sign up with email → Check `provider = 'email'`
2. Sign in with Google → Check `provider = 'google'`
3. View in Supabase dashboard

### Test Subscription
1. Check default: `subscription_type = 'free'`
2. Update in Supabase: Set to `'premium'`
3. Sync data
4. Check `user.isPremium` returns `true`

### Test Connectivity Sync
1. Sign in while online
2. Check console for sync messages
3. Turn on airplane mode
4. Restart app
5. Data should load from cache
6. Turn off airplane mode
7. Wait 5 minutes or manually sync
8. Data updates from Supabase

## 📈 Benefits

✅ **Offline Support**: App works without internet
✅ **Automatic Sync**: Data stays up-to-date
✅ **Provider Tracking**: Know how users authenticate
✅ **Subscription System**: Easy monetization
✅ **Performance**: Cached data loads instantly
✅ **Reliability**: Fallback to cache if Supabase fails

## 🎯 Next Steps

1. Run the SQL to add new columns
2. Test sign-up/sign-in to verify provider tracking
3. Manually update a user's subscription in Supabase
4. Test the sync functionality
5. Implement premium features based on `user.isPremium`

---

**Your app now has a complete subscription system with offline support!** 🎉
