# AdMob Integration Guide

This document explains how Google AdMob is integrated into the Chronova app and how to use it.

## Features Implemented

✅ **Subscription-Aware Ads** - Ads are automatically hidden for premium subscribers
✅ **Banner Ads** - Reusable widget for Banner Ads
✅ **Interstitial Ads** - Full-screen ads at natural transition points
✅ **Rewarded Ads** - Opt-in ads that reward users
✅ **Unified Service** - Centralized ad logic in `AdMobService`
✅ **Automatic Initialization** - AdMob initializes on app startup

## How It Works

### 1. The AdMob Service (`lib/core/services/admob/admob_service.dart`)
This service handles all communication with the Google Mobile Ads SDK. It checks the user's subscription status via `ServiceLocator.subscriptionRepository` before loading any ads.

- **`_isPremiumUser()`**: Checks if the user has an active subscription.
- **`loadBannerAd()`**: Loads a banner ad ONLY if the user is NOT premium. Returns `null` otherwise.
- **`showInterstitialAd()`**: Shows an interstitial ad ONLY if the user is NOT premium.
- **`showRewardedAd()`**: Shows a rewarded ad for ALL users (premium users can still opt-in for rewards).

### 2. Using Banner Ads

To add a banner ad to any screen, simply use the `BannerAdWidget`. It handles everything automatically:

```dart
import 'package:chronova/core/widgets/banner_ad_widget.dart';

// In your widget tree:
Column(
  children: [
    Expanded(child: YourContent()),
    
    // This will show nothing if user is premium
    const BannerAdWidget(),
  ],
)
```

### 3. Using Interstitial Ads

Interstitial ads are best shown at natural breaks, like after completing a task or navigating between major sections.

```dart
import 'package:chronova/core/services/admob/admob_service.dart';

// Call this when you want to show the ad (e.g., button press)
void onTaskCompleted() {
  AdMobService.showInterstitialAd(
    onAdDismissed: () {
      // Navigate or continue action after ad is closed (or if skipped)
      Navigator.pop(context);
    },
  );
}
```

### 4. Using Rewarded Ads

Rewarded ads give users a benefit for watching.

```dart
import 'package:chronova/core/services/admob/admob_service.dart';

void onWatchAdForReward() {
  AdMobService.showRewardedAd(
    onUserEarnedReward: (reward) {
      // Grant reward to user
      print('User earned: ${reward.amount} ${reward.type}');
      // e.g., Add coins, unlock feature temporarily
    },
    onAdDismissed: () {
      // Resume app flow
    },
  );
}
```

## Configuration

### iOS Configuration (`ios/Runner/Info.plist`)
You must add your AdMob App ID to `Info.plist`.

```xml
<key>GADApplicationIdentifier</key>
<string>ca-app-pub-3940256099942544~1458002511</string>
<key>SKAdNetworkItems</key>
<array>
    <dict>
        <key>SKAdNetworkIdentifier</key>
        <string>cstr6suwn9.skadnetwork</string>
    </dict>
    <!-- Add other network IDs as needed -->
</array>
```

### Android Configuration (`android/app/src/main/AndroidManifest.xml`)
You must add your AdMob App ID to `AndroidManifest.xml`.

```xml
<manifest>
    <application>
        <!-- Add this meta-data tag -->
        <meta-data
            android:name="com.google.android.gms.ads.APPLICATION_ID"
            android:value="ca-app-pub-3940256099942544~3347511713"/>
    </application>
</manifest>
```

## Testing

The app is currently configured with **Google Test Ad Unit IDs**. 
When you are ready for production, update the IDs in `AdMobService` with your real AdMob Unit IDs.

**Test IDs used:**
- Banner: `ca-app-pub-3940256099942544/6300978111`
- Interstitial: `ca-app-pub-3940256099942544/1033173712`
- Rewarded: `ca-app-pub-3940256099942544/5224354917`

## Troubleshooting

- **Ads not showing?** 
  - Check internet connection.
  - Check if you are a premium user (ads are hidden for subscribed users).
  - Check console logs for "Ad failed to load" errors.
  
- **Build errors?**
  - Ensure `flutter pub get` was run.
  - Verify `minSdkVersion` in `android/app/build.gradle` is 19 or higher.
