# Firebase Cloud Messaging (FCM) Setup Guide

This document explains how Firebase Cloud Messaging is integrated into the Chronova app.

## Features Implemented

✅ **Push Notifications** - Receive notifications when app is in foreground, background, or terminated
✅ **FCM Token Management** - Automatic token generation and refresh handling
✅ **Local Notifications** - Display notifications when app is in foreground
✅ **Notification Taps** - Handle user taps on notifications
✅ **Topic Subscriptions** - Subscribe/unsubscribe to notification topics
✅ **Background Message Handler** - Process messages even when app is terminated

## How It Works

### 1. Initialization
FCM is initialized in `main.dart` during app startup:
```dart
await FCMService.initialize();
```

### 2. Background Message Handler
Messages received when the app is terminated are handled by:
```dart
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  print('📩 Handling background message: ${message.messageId}');
}
```

### 3. Foreground Messages
When the app is open, messages are handled and displayed as local notifications:
```dart
FCMService.handleForegroundMessages();
```

### 4. Notification Taps
User taps on notifications are handled to navigate to specific screens:
```dart
FCMService.handleNotificationTaps();
```

## FCM Service API

### Get FCM Token
```dart
final token = await FCMService.getToken();
// Send this token to your backend server
```

### Subscribe to Topic
```dart
await FCMService.subscribeToTopic('premium_users');
```

### Unsubscribe from Topic
```dart
await FCMService.unsubscribeFromTopic('premium_users');
```

### Delete Token
```dart
await FCMService.deleteToken();
```

## Android Configuration

### 1. Add google-services.json
Place your `google-services.json` file in:
```
android/app/google-services.json
```

### 2. Update AndroidManifest.xml
Add the following to `android/app/src/main/AndroidManifest.xml`:

```xml
<manifest>
    <application>
        <!-- FCM default notification channel -->
        <meta-data
            android:name="com.google.firebase.messaging.default_notification_channel_id"
            android:value="high_importance_channel" />
        
        <!-- FCM default notification icon -->
        <meta-data
            android:name="com.google.firebase.messaging.default_notification_icon"
            android:resource="@mipmap/ic_launcher" />
    </application>
</manifest>
```

### 3. Create Notification Channel (Already Done)
The high importance channel is created automatically by `FCMService`.

## iOS Configuration

### 1. Add GoogleService-Info.plist
Place your `GoogleService-Info.plist` file in:
```
ios/Runner/GoogleService-Info.plist
```

### 2. Enable Push Notifications Capability
In Xcode:
1. Open `ios/Runner.xcworkspace`
2. Select Runner target
3. Go to "Signing & Capabilities"
4. Click "+ Capability"
5. Add "Push Notifications"
6. Add "Background Modes" and enable "Remote notifications"

### 3. Update AppDelegate
The Flutter Firebase Messaging plugin handles iOS configuration automatically.

## Testing FCM

### 1. Get FCM Token
Run the app and check the console for:
```
📱 FCM Token: <your-token-here>
```

### 2. Send Test Notification
Use Firebase Console:
1. Go to Firebase Console > Cloud Messaging
2. Click "Send your first message"
3. Enter notification title and body
4. Select your app
5. Send test message to the FCM token

### 3. Test Scenarios
- **Foreground**: App is open - notification appears as local notification
- **Background**: App is minimized - notification appears in system tray
- **Terminated**: App is closed - notification appears in system tray

## Message Payload Structure

### Notification Only
```json
{
  "notification": {
    "title": "New Message",
    "body": "You have a new message"
  }
}
```

### Notification + Data
```json
{
  "notification": {
    "title": "Subscription Reminder",
    "body": "Your subscription expires soon"
  },
  "data": {
    "type": "subscription",
    "screen": "subscription_page",
    "userId": "12345"
  }
}
```

### Data Only (Silent Notification)
```json
{
  "data": {
    "type": "sync",
    "action": "refresh_data"
  }
}
```

## Customization

### Handle Navigation
Edit `FCMService._handleNotificationNavigation()` to add custom navigation logic:

```dart
static void _handleNotificationNavigation(RemoteMessage message) {
  final type = message.data['type'];
  switch (type) {
    case 'subscription':
      // Navigate to subscription page
      break;
    case 'reminder':
      // Navigate to reminder page
      break;
    default:
      // Navigate to home
  }
}
```

### Customize Notification Appearance
Edit `FCMService._showLocalNotification()` to customize:
- Icon
- Sound
- Vibration
- LED color
- Priority

## Topic Subscriptions

### Use Cases
- Subscribe premium users to exclusive offers
- Send reminders to specific user groups
- Broadcast announcements to all users

### Example
```dart
// When user upgrades to premium
await FCMService.subscribeToTopic('premium_users');

// When user downgrades
await FCMService.unsubscribeFromTopic('premium_users');
```

## Security Best Practices

1. **Never expose FCM Server Key** - Keep it on your backend
2. **Validate tokens** - Verify tokens before sending notifications
3. **Use topics wisely** - Don't put sensitive data in topic names
4. **Implement rate limiting** - Prevent notification spam
5. **Handle token refresh** - Update tokens on your backend when they change

## Troubleshooting

### Notifications not received
1. Check FCM token is generated
2. Verify google-services.json / GoogleService-Info.plist is correct
3. Check notification permissions are granted
4. Verify Firebase project configuration

### Background notifications not working
1. Ensure background handler is registered before runApp()
2. Check AndroidManifest.xml has correct meta-data
3. For iOS, verify Background Modes capability is enabled

### Token not generated
1. Check internet connection
2. Verify Firebase is initialized correctly
3. Check for errors in console

## Next Steps

1. **Backend Integration**: Send FCM tokens to your backend server
2. **User Preferences**: Allow users to manage notification preferences
3. **Analytics**: Track notification open rates and engagement
4. **A/B Testing**: Test different notification strategies
5. **Rich Notifications**: Add images, actions, and custom layouts

## Resources

- [Firebase Cloud Messaging Documentation](https://firebase.google.com/docs/cloud-messaging)
- [FlutterFire Messaging Plugin](https://firebase.flutter.dev/docs/messaging/overview)
- [Firebase Console](https://console.firebase.google.com/)
