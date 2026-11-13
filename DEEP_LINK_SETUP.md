# Deep Link Setup for Email Verification

## 🎯 Overview

This guide will help you configure deep linking so that when users click the email verification link, it automatically opens your app.

## 📱 Platform Configuration

### **Android Configuration**

#### 1. Update `android/app/src/main/AndroidManifest.xml`

Add this inside the `<activity>` tag (the one with `android.intent.action.MAIN`):

```xml
<activity
    android:name=".MainActivity"
    ...>
    
    <!-- Existing intent filters -->
    <intent-filter>
        <action android:name="android.intent.action.MAIN"/>
        <category android:name="android.intent.category.LAUNCHER"/>
    </intent-filter>
    
    <!-- ADD THIS: Deep link intent filter for email verification -->
    <intent-filter android:autoVerify="true">
        <action android:name="android.intent.action.VIEW" />
        <category android:name="android.intent.category.DEFAULT" />
        <category android:name="android.intent.category.BROWSABLE" />
        
        <!-- Custom URL scheme -->
        <data android:scheme="chronova" />
        <data android:host="verify-email" />
    </intent-filter>
    
    <!-- ADD THIS: Firebase Dynamic Links (if using Firebase hosting) -->
    <intent-filter android:autoVerify="true">
        <action android:name="android.intent.action.VIEW" />
        <category android:name="android.intent.category.DEFAULT" />
        <category android:name="android.intent.category.BROWSABLE" />
        
        <!-- Your Firebase Dynamic Link domain -->
        <data android:scheme="https" />
        <data android:host="chronova.page.link" />
    </intent-filter>
    
    <!-- ADD THIS: Firebase Auth action links -->
    <intent-filter android:autoVerify="true">
        <action android:name="android.intent.action.VIEW" />
        <category android:name="android.intent.category.DEFAULT" />
        <category android:name="android.intent.category.BROWSABLE" />
        
        <!-- Your Firebase project domain -->
        <data android:scheme="https" />
        <data android:host="chronova-app.firebaseapp.com" />
        <data android:pathPrefix="/__/auth/action" />
    </intent-filter>
    
</activity>
```

#### 2. Update Package Name

In `android/app/build.gradle`, note your `applicationId`:

```gradle
android {
    ...
    defaultConfig {
        applicationId "com.example.chronova"  // Your package name
        ...
    }
}
```

### **iOS Configuration**

#### 1. Update `ios/Runner/Info.plist`

Add this before the closing `</dict>` tag:

```xml
<!-- Custom URL Scheme -->
<key>CFBundleURLTypes</key>
<array>
    <dict>
        <key>CFBundleTypeRole</key>
        <string>Editor</string>
        <key>CFBundleURLName</key>
        <string>com.example.chronova</string>
        <key>CFBundleURLSchemes</key>
        <array>
            <string>chronova</string>
        </array>
    </dict>
</array>

<!-- Firebase Dynamic Links -->
<key>FirebaseDynamicLinksCustomDomains</key>
<array>
    <string>https://chronova.page.link</string>
</array>

<!-- Associated Domains for Universal Links -->
<key>com.apple.developer.associated-domains</key>
<array>
    <string>applinks:chronova.page.link</string>
    <string>applinks:chronova-app.firebaseapp.com</string>
</array>
```

#### 2. Update Bundle Identifier

In Xcode, check your Bundle Identifier matches your Firebase configuration.

## 🔥 Firebase Configuration

### Option 1: Use Default Firebase Email Links (Easiest)

Firebase automatically handles email verification links. No additional setup needed!

The links will look like:
```
https://your-project.firebaseapp.com/__/auth/action?mode=verifyEmail&oobCode=...
```

### Option 2: Use Firebase Dynamic Links (Recommended for Production)

#### Step 1: Enable Dynamic Links in Firebase Console

1. Go to Firebase Console → Your Project
2. Navigate to **Build** → **Dynamic Links**
3. Click **Get Started**
4. Create a URL prefix (e.g., `chronova.page.link`)

#### Step 2: Update Firebase Email Config

In `lib/core/services/firebase/firebase_email_config.dart`, update:

```dart
static ActionCodeSettings getActionCodeSettings() {
  return ActionCodeSettings(
    // Your Dynamic Link URL
    url: 'https://chronova.page.link/verify-email',
    
    handleCodeInApp: true,
    
    // iOS Bundle ID (from Xcode)
    iOSBundleId: 'com.example.chronova',
    
    // Android Package Name (from build.gradle)
    androidPackageName: 'com.example.chronova',
    
    androidInstallApp: true,
    androidMinimumVersion: '1',
    
    // Your Dynamic Link domain
    dynamicLinkDomain: 'chronova.page.link',
  );
}
```

#### Step 3: Configure Authorized Domains

1. Firebase Console → **Authentication** → **Settings**
2. Scroll to **Authorized domains**
3. Add your domains:
   - `chronova.page.link`
   - `chronova-app.firebaseapp.com`

## 🔧 Code Integration

### Update Firebase Auth Datasource

Modify `lib/features/authentication/data/datasources/firebase_auth_datasource.dart`:

```dart
import 'package:chronova/core/services/firebase/firebase_email_config.dart';

@override
Future<void> sendEmailVerification() async {
  try {
    if (_firebaseAuth.currentUser != null) {
      // Use custom action code settings for deep linking
      await FirebaseEmailConfig.sendVerificationEmail(
        _firebaseAuth.currentUser!
      );
    }
  } catch (e) {
    rethrow;
  }
}
```

## 🧪 Testing

### Test on Android

1. **Build and install** your app:
   ```bash
   flutter run
   ```

2. **Sign up** with a real email address

3. **Check your email** and click the verification link

4. **App should open automatically** and verify your email

### Test on iOS

1. **Build and install** your app:
   ```bash
   flutter run
   ```

2. **Sign up** with a real email address

3. **Check your email** and click the verification link

4. **App should open automatically** and verify your email

### Test Custom URL Scheme

You can test the custom URL scheme manually:

**Android (ADB):**
```bash
adb shell am start -W -a android.intent.action.VIEW -d "chronova://verify-email"
```

**iOS (Simulator):**
```bash
xcrun simctl openurl booted "chronova://verify-email"
```

## 📋 Checklist

### Android Setup
- [ ] Updated `AndroidManifest.xml` with intent filters
- [ ] Verified `applicationId` in `build.gradle`
- [ ] Tested deep link with ADB

### iOS Setup
- [ ] Updated `Info.plist` with URL schemes
- [ ] Added Associated Domains
- [ ] Verified Bundle Identifier in Xcode
- [ ] Tested deep link with simulator

### Firebase Setup
- [ ] Enabled Dynamic Links (if using)
- [ ] Created URL prefix
- [ ] Updated `firebase_email_config.dart`
- [ ] Added authorized domains
- [ ] Updated datasource to use custom config

### Code Integration
- [ ] Deep link service initialized in `main.dart`
- [ ] Email verification screen created
- [ ] Sign-up flow navigates to verification screen

## 🎯 How It Works

### Flow Diagram

```
User Signs Up
     ↓
Firebase sends email with link
     ↓
User clicks link in email
     ↓
OS detects app can handle link
     ↓
App opens automatically
     ↓
DeepLinkService receives link
     ↓
Firebase verifies email
     ↓
User reloaded with verified status
     ↓
Supabase & cache updated
     ↓
UI shows success & navigates
```

### Deep Link Formats

**Firebase Default:**
```
https://your-project.firebaseapp.com/__/auth/action?mode=verifyEmail&oobCode=ABC123
```

**Firebase Dynamic Link:**
```
https://chronova.page.link/verify-email?oobCode=ABC123
```

**Custom URL Scheme:**
```
chronova://verify-email?oobCode=ABC123
```

## 🐛 Troubleshooting

### Link Opens in Browser Instead of App

**Android:**
- Verify `android:autoVerify="true"` is set
- Check intent filters are correct
- Run: `adb shell pm get-app-links com.example.chronova`

**iOS:**
- Verify Associated Domains are configured
- Check Bundle Identifier matches
- Ensure app is installed before clicking link

### Email Not Sending

- Check Firebase Console → Authentication → Templates
- Verify email template is enabled
- Check spam folder
- Verify sender email is configured

### Deep Link Not Detected

- Check console for "🔗 Deep link received" message
- Verify `DeepLinkService` is initialized
- Test with manual URL scheme command
- Check Firebase project configuration

### App Crashes on Link Click

- Check `AndroidManifest.xml` syntax
- Verify all required permissions
- Check console for error messages
- Ensure `app_links` package is installed

## 📚 Additional Resources

- [Firebase Dynamic Links Documentation](https://firebase.google.com/docs/dynamic-links)
- [Flutter Deep Linking Guide](https://docs.flutter.dev/development/ui/navigation/deep-linking)
- [app_links Package](https://pub.dev/packages/app_links)
- [Firebase Auth Action Links](https://firebase.google.com/docs/auth/custom-email-handler)

## 🎉 Success!

Once configured, your users will enjoy a seamless experience:
1. Click verification link in email
2. App opens automatically
3. Email verified instantly
4. Redirected to app content

**No manual copying of codes or switching between apps!** 🚀

---

## Quick Start (Minimum Setup)

If you want the quickest setup without Firebase Dynamic Links:

### 1. Android (`android/app/src/main/AndroidManifest.xml`)
```xml
<intent-filter android:autoVerify="true">
    <action android:name="android.intent.action.VIEW" />
    <category android:name="android.intent.category.DEFAULT" />
    <category android:name="android.intent.category.BROWSABLE" />
    <data android:scheme="chronova" />
</intent-filter>
```

### 2. iOS (`ios/Runner/Info.plist`)
```xml
<key>CFBundleURLTypes</key>
<array>
    <dict>
        <key>CFBundleURLSchemes</key>
        <array>
            <string>chronova</string>
        </array>
    </dict>
</array>
```

### 3. Test
```bash
# Android
adb shell am start -W -a android.intent.action.VIEW -d "chronova://verify-email"

# iOS
xcrun simctl openurl booted "chronova://verify-email"
```

That's it! The deep link service will handle the rest. 🎊
