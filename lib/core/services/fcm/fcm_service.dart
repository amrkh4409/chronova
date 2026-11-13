import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// Firebase Cloud Messaging Service
/// Handles push notifications and FCM token management
class FCMService {
  static final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  static final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  /// Initialize FCM and request permissions
  static Future<void> initialize() async {
    // Request notification permissions
    final settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print('✅ FCM: User granted permission');
      
      // Get FCM token
      final token = await getToken();
      if (token != null) {
        print('📱 FCM Token: $token');
        // TODO: Send this token to your backend server
        // await _sendTokenToServer(token);
      }

      // Listen for token refresh
      _messaging.onTokenRefresh.listen((newToken) {
        print('🔄 FCM Token refreshed: $newToken');
        // TODO: Send updated token to your backend server
        // await _sendTokenToServer(newToken);
      });
    } else if (settings.authorizationStatus == AuthorizationStatus.provisional) {
      print('⚠️ FCM: User granted provisional permission');
    } else {
      print('❌ FCM: User declined or has not accepted permission');
    }

    // Initialize local notifications for displaying FCM messages
    await _initializeLocalNotifications();
  }

  /// Initialize local notifications plugin
  static Future<void> _initializeLocalNotifications() async {
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _localNotifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (details) {
        // Handle notification tap
        print('📱 Notification tapped: ${details.payload}');
        // TODO: Navigate to specific screen based on payload
      },
    );
  }

  /// Get FCM token
  static Future<String?> getToken() async {
    try {
      return await _messaging.getToken();
    } catch (e) {
      print('❌ Failed to get FCM token: $e');
      return null;
    }
  }

  /// Delete FCM token
  static Future<void> deleteToken() async {
    try {
      await _messaging.deleteToken();
      print('✅ FCM token deleted');
    } catch (e) {
      print('❌ Failed to delete FCM token: $e');
    }
  }

  /// Handle foreground messages
  static void handleForegroundMessages() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('📩 Foreground message received: ${message.messageId}');
      print('Title: ${message.notification?.title}');
      print('Body: ${message.notification?.body}');
      print('Data: ${message.data}');

      // Show local notification
      if (message.notification != null) {
        _showLocalNotification(message);
      }
    });
  }

  /// Handle notification taps when app is in background
  static void handleNotificationTaps() {
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print('📱 Notification tapped (background): ${message.messageId}');
      print('Data: ${message.data}');
      // TODO: Navigate to specific screen based on message data
      _handleNotificationNavigation(message);
    });
  }

  /// Check if app was opened from a terminated state via notification
  static Future<void> checkInitialMessage() async {
    final message = await _messaging.getInitialMessage();
    if (message != null) {
      print('📱 App opened from terminated state via notification: ${message.messageId}');
      print('Data: ${message.data}');
      // TODO: Navigate to specific screen based on message data
      _handleNotificationNavigation(message);
    }
  }

  /// Show local notification for foreground messages
  static Future<void> _showLocalNotification(RemoteMessage message) async {
    const androidDetails = AndroidNotificationDetails(
      'high_importance_channel',
      'High Importance Notifications',
      channelDescription: 'This channel is used for important notifications',
      importance: Importance.high,
      priority: Priority.high,
      showWhen: true,
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _localNotifications.show(
      message.hashCode,
      message.notification?.title ?? 'New Message',
      message.notification?.body ?? '',
      notificationDetails,
      payload: message.data.toString(),
    );
  }

  /// Handle navigation based on notification data
  static void _handleNotificationNavigation(RemoteMessage message) {
    // TODO: Implement navigation logic based on message.data
    // Example:
    // final type = message.data['type'];
    // switch (type) {
    //   case 'subscription':
    //     // Navigate to subscription page
    //     break;
    //   case 'reminder':
    //     // Navigate to reminder page
    //     break;
    //   default:
    //     // Navigate to home
    // }
  }

  /// Subscribe to a topic
  static Future<void> subscribeToTopic(String topic) async {
    try {
      await _messaging.subscribeToTopic(topic);
      print('✅ Subscribed to topic: $topic');
    } catch (e) {
      print('❌ Failed to subscribe to topic $topic: $e');
    }
  }

  /// Unsubscribe from a topic
  static Future<void> unsubscribeFromTopic(String topic) async {
    try {
      await _messaging.unsubscribeFromTopic(topic);
      print('✅ Unsubscribed from topic: $topic');
    } catch (e) {
      print('❌ Failed to unsubscribe from topic $topic: $e');
    }
  }
}
