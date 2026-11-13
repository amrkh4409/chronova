# 🔥 Firebase Email Links - App Links Setup

## ✅ AndroidManifest Updated!

I've updated your `AndroidManifest.xml` to handle Firebase email verification links:
- Domain: `chronova-266f1.firebaseapp.com`
- Path: `/__/auth/action`

## 🚀 CRITICAL: You Must Do This Now!

### Step 1: Get Your SHA-256 Certificate Fingerprint

Run this command to get your app's SHA-256 fingerprint:

```bash
cd android
./gradlew signingReport
```

**Look for the SHA-256 under "debug" variant**. It will look like:
```
SHA-256: AB:CD:EF:12:34:56:78:90:AB:CD:EF:12:34:56:78:90:AB:CD:EF:12:34:56:78:90:AB:CD:EF:12:34:56:78
```

**Copy this SHA-256 value!**

### Step 2: Add SHA-256 to Firebase Console

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Select your project: **chronova-266f1**
3. Click the **gear icon** ⚙️ → **Project settings**
4. Scroll down to **Your apps**
5. Find your Android app: `com.example.chronova`
6. Click **Add fingerprint**
7. **Paste your SHA-256** from Step 1
8. Click **Save**

### Step 3: Rebuild Your App

**IMPORTANT:** After adding the SHA-256, you MUST rebuild:

```bash
# Stop the current app (Ctrl+C in the terminal running flutter run)

# Rebuild
flutter run
```

### Step 4: Test with Real Email

1. **Sign up** with your real email
2. **Check email** on the same device
3. **Click the verification link**
4. **App should open!** 🎉

---

## 🔍 How to Get SHA-256 (Detailed)

### Windows:

```bash
cd android
gradlew signingReport
```

### Mac/Linux:

```bash
cd android
./gradlew signingReport
```

### What You'll See:

```
> Task :app:signingReport
Variant: debug
Config: debug
Store: C:\Users\YourName\.android\debug.keystore
Alias: AndroidDebugKey
MD5: 12:34:56:78:90:AB:CD:EF:12:34:56:78:90:AB:CD:EF
SHA1: AB:CD:EF:12:34:56:78:90:AB:CD:EF:12:34:56:78:90:AB:CD:EF:12
SHA-256: AB:CD:EF:12:34:56:78:90:AB:CD:EF:12:34:56:78:90:AB:CD:EF:12:34:56:78:90:AB:CD:EF:12:34:56:78  ← COPY THIS!
```

**Copy the SHA-256 line!**

---

## 📱 Why This Is Needed

Firebase uses **App Links** (verified deep links) for email verification. For this to work:

1. ✅ AndroidManifest declares the domain (DONE)
2. ✅ Firebase knows your app's signature (YOU NEED TO DO THIS)
3. ✅ Android verifies the connection

Without the SHA-256 in Firebase, Android won't trust that your app should handle `chronova-266f1.firebaseapp.com` links.

---

## 🧪 Testing After Setup

### Test 1: Check App Links Verification

After rebuilding, check if Android verified your app:

```bash
adb shell pm get-app-links com.example.chronova
```

**Expected output:**
```
com.example.chronova:
  ID: ...
  Signatures: ...
  Domain verification state:
    chronova-266f1.firebaseapp.com: verified  ← Should say "verified"!
```

If it says **"verified"**, you're good! ✅

If it says **"none"** or **"unverified"**, the SHA-256 might not be added correctly.

### Test 2: Real Email Link

1. Sign up with real email
2. Click verification link in email
3. App opens automatically! 🎉

---

## 🎯 Quick Checklist

- [ ] Run `gradlew signingReport`
- [ ] Copy SHA-256 fingerprint
- [ ] Go to Firebase Console
- [ ] Add SHA-256 to Android app
- [ ] Save in Firebase
- [ ] Rebuild app: `flutter run`
- [ ] Test with real email
- [ ] Verify with `adb shell pm get-app-links`

---

## 🐛 Troubleshooting

### Issue: Can't find gradlew

**Solution:**
```bash
# Make sure you're in the android directory
cd android

# Windows
gradlew signingReport

# Mac/Linux
chmod +x gradlew
./gradlew signingReport
```

### Issue: Link still opens in browser

**Checklist:**
1. Did you add SHA-256 to Firebase? ✓
2. Did you rebuild the app? ✓
3. Did you wait a few minutes after adding SHA-256? (Firebase needs time to update)
4. Is the app installed from the rebuild?

**Try:**
```bash
# Uninstall old version
adb uninstall com.example.chronova

# Reinstall
flutter run
```

### Issue: "Domain verification state: none"

This means Android hasn't verified your app yet. 

**Solutions:**
1. Make sure SHA-256 is added in Firebase Console
2. Wait 5-10 minutes for Firebase to update
3. Rebuild the app
4. Check again

---

## 💡 For Production (Release Build)

When you build a release version, you'll need to add the **release SHA-256** too:

```bash
# Get release SHA-256
cd android
./gradlew signingReport

# Look for "Variant: release"
# Add that SHA-256 to Firebase as well
```

---

## 🎉 Expected Result

After completing these steps:

1. ✅ Custom URL (`chronova://verify-email`) opens app
2. ✅ Firebase email links (`https://chronova-266f1.firebaseapp.com/__/auth/action?...`) open app
3. ✅ No browser opens
4. ✅ Email verified automatically
5. ✅ Success message shows
6. ✅ Navigates to home

---

**Do these steps now and your email links will open the app automatically!** 🚀
