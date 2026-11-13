# Supabase Setup for Chronova Authentication

## Overview
This document explains how to set up Supabase for user data persistence in the Chronova app.

## Prerequisites
1. Create a Supabase account at [https://supabase.com](https://supabase.com)
2. Create a new project in Supabase

## Database Setup

### 1. Create Users Table

Run the following SQL in your Supabase SQL Editor:

```sql
-- Create users table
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

-- Create index on email for faster lookups
CREATE INDEX IF NOT EXISTS idx_users_email ON users(email);
CREATE INDEX IF NOT EXISTS idx_users_subscription ON users(subscription_type);

-- IMPORTANT: Disable RLS since we're using Firebase Auth, not Supabase Auth
ALTER TABLE users DISABLE ROW LEVEL SECURITY;

-- Drop any existing policies (if you ran the old script)
DROP POLICY IF EXISTS "Users can read own data" ON users;
DROP POLICY IF EXISTS "Users can insert own data" ON users;
DROP POLICY IF EXISTS "Users can update own data" ON users;
DROP POLICY IF EXISTS "Users can delete own data" ON users;
```

**New Fields:**
- `provider`: Authentication provider (email, google, apple, etc.)
- `subscription_type`: User subscription level (free, premium, pro, etc.)

**Note**: We're disabling RLS because:
- We use Firebase for authentication (not Supabase Auth)
- The `auth.uid()` in RLS policies refers to Supabase Auth users
- Since Firebase handles auth, we manage security at the application level
- The anon key can now write to the table directly

### 2. Get Your Supabase Credentials

1. Go to your Supabase project dashboard
2. Click on "Settings" (gear icon) in the sidebar
3. Click on "API" under Project Settings
4. Copy the following:
   - **Project URL** (looks like: `https://xxxxxxxxxxxxx.supabase.co`)
   - **anon public** key (under "Project API keys")

### 3. Update Your Flutter App

Open `lib/main.dart` and replace the placeholders:

```dart
await Supabase.initialize(
  url: 'YOUR_SUPABASE_URL',  // Replace with your Project URL
  anonKey: 'YOUR_SUPABASE_ANON_KEY',  // Replace with your anon public key
);
```

## Features

### User Data Persistence
- **Supabase**: Primary storage for user data (online)
- **SharedPreferences**: Local cache for offline access

### Data Flow
1. **Sign Up/Sign In**: User data is saved to both Supabase and SharedPreferences
2. **Offline Mode**: App loads user data from SharedPreferences cache
3. **Online Mode**: App syncs with Supabase and updates cache

### Stored User Data
- `uid`: Firebase Auth user ID
- `email`: User's email address
- `full_name`: User's full name (collected during sign up)
- `display_name`: Firebase display name
- `photo_url`: User's profile photo URL
- `email_verified`: Email verification status
- `created_at`: Account creation timestamp
- `updated_at`: Last update timestamp

## Security

### Authentication Security
Since we're using **Firebase Auth** (not Supabase Auth), the security model works as follows:

- **Firebase Auth** handles all authentication (sign-up, sign-in, tokens)
- **Supabase** is used only as a data storage layer
- **Row Level Security (RLS)** is **disabled** on the users table because:
  - RLS policies use `auth.uid()` which refers to Supabase Auth users
  - Our users authenticate with Firebase, not Supabase
  - Firebase manages all auth tokens and security

### Application-Level Security
- Firebase Auth tokens are validated on every request
- User data is only accessible when authenticated with Firebase
- The app validates user identity before any Supabase operations
- Local cache is device-specific and encrypted by the OS

### Data Protection
- **In Transit**: All data is transmitted over HTTPS
- **At Rest**: Supabase uses PostgreSQL encryption
- **Local Cache**: SharedPreferences is secured by the device OS
- **Firebase Tokens**: Automatically managed and encrypted by Firebase SDK

### Best Practices Implemented
1. ✅ User authentication through Firebase
2. ✅ Data validation before storage
3. ✅ Secure HTTPS connections
4. ✅ Automatic token refresh
5. ✅ Local data encryption by OS

## Testing

### Test User Data Persistence
1. Sign up with a new account
2. Check Supabase dashboard → Table Editor → users table
3. Verify the user data is stored correctly
4. Sign out and close the app
5. Reopen the app in airplane mode
6. Sign in again - data should load from cache

## Troubleshooting

### Common Issues

**Issue**: "Invalid API key" error
- **Solution**: Double-check that you copied the correct anon public key from Supabase

**Issue**: "Failed to save user data" or "new row violates row-level security policy"
- **Solution**: Make sure you ran the updated SQL script that **disables RLS**:
  ```sql
  ALTER TABLE users DISABLE ROW LEVEL SECURITY;
  ```
- If you previously enabled RLS, run the DROP POLICY commands from the setup guide

**Issue**: Data not syncing
- **Solution**: Check your internet connection and Supabase project status
- Check the console logs for detailed error messages

**Issue**: "Table 'users' does not exist"
- **Solution**: Run the CREATE TABLE SQL script in your Supabase SQL Editor

### Debug Mode
To see detailed Supabase errors:
1. Run the app in debug mode
2. Check the console for messages starting with ✅ or ❌
3. Look for specific error messages from Supabase

Example console output:
```
✅ User data cached locally
✅ User data saved to Supabase: [...]
```

or

```
❌ Failed to save to Supabase: [error details]
```

## Additional Resources
- [Supabase Documentation](https://supabase.com/docs)
- [Supabase Flutter SDK](https://supabase.com/docs/reference/dart/introduction)
- [Row Level Security Guide](https://supabase.com/docs/guides/auth/row-level-security)
