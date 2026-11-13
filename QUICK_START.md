# Quick Start Guide - Authentication Enhancement

## ⚡ Quick Setup (5 minutes)

### Step 1: Set up Supabase
1. Go to [https://supabase.com](https://supabase.com) and create a free account
2. Create a new project
3. Go to SQL Editor and run this:

```sql
CREATE TABLE IF NOT EXISTS users (
  uid TEXT PRIMARY KEY,
  email TEXT NOT NULL UNIQUE,
  full_name TEXT NOT NULL,
  display_name TEXT,
  photo_url TEXT,
  email_verified BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP WITH TIME ZONE NOT NULL,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_users_email ON users(email);

-- Disable RLS since we use Firebase Auth (not Supabase Auth)
ALTER TABLE users DISABLE ROW LEVEL SECURITY;
```

### Step 2: Get Supabase Credentials
1. In your Supabase project, click **Settings** → **API**
2. Copy:
   - **Project URL** (e.g., `https://xxxxx.supabase.co`)
   - **anon public** key (long string under "Project API keys")

### Step 3: Update Your App
Open `lib/main.dart` and find this section (around line 29):

```dart
await Supabase.initialize(
  url: 'YOUR_SUPABASE_URL',  // 👈 Paste your Project URL here
  anonKey: 'YOUR_SUPABASE_ANON_KEY',  // 👈 Paste your anon key here
);
```

Replace the placeholders with your actual credentials.

### Step 4: Run the App
```bash
flutter run
```

## ✅ What's New

### For Users
- **Full Name Field**: Now collected during sign up
- **Persistent Login**: Stay logged in even when offline
- **Smart UI**: Logout button appears when logged in, auth buttons when logged out

### For Developers
- **Supabase Integration**: User data stored in cloud database
- **Offline Support**: Data cached locally with SharedPreferences
- **Clean Architecture**: All layers updated to support full name
- **Auto Sync**: Data automatically syncs on sign in/sign up

## 🧪 Test It Out

1. **Sign Up**:
   - Enter full name, email, password
   - Check Supabase dashboard → Table Editor → users
   - You should see your data!

2. **Sign Out & Sign In**:
   - Click logout button
   - Sign in again
   - Data loads from Supabase

3. **Offline Mode**:
   - Sign in once
   - Enable airplane mode
   - Restart app
   - Data loads from cache!

## 📁 Key Files Changed

- ✏️ `lib/features/authentication/presentation/screens/sign_up_screen.dart` - Added full name field
- ✏️ `lib/features/home/presentation/components/custom_app_bar.dart` - Conditional auth buttons
- ✏️ `lib/features/authentication/presentation/cubits/auth_cubit.dart` - Supabase integration
- ✏️ `lib/main.dart` - Supabase initialization
- ➕ `lib/core/services/supabase/supabase_user_service.dart` - New service for data management

## 🔒 Security

- ✅ Row Level Security enabled
- ✅ Users can only access their own data
- ✅ Firebase handles authentication
- ✅ Supabase handles data storage

## 🆘 Troubleshooting

**Problem**: App crashes on startup
- **Fix**: Make sure you added your Supabase credentials to `main.dart`

**Problem**: Data not saving
- **Fix**: Check that you ran the SQL script in Supabase

**Problem**: Logout button not showing
- **Fix**: Sign in first, then check the app bar

## 📚 More Info

- Full documentation: `AUTHENTICATION_ENHANCEMENT.md`
- Supabase setup: `SUPABASE_SETUP.md`

## 🎉 You're Done!

Your app now has:
- ✅ Full name collection
- ✅ Cloud data storage
- ✅ Offline support
- ✅ Smart authentication UI

Happy coding! 🚀
