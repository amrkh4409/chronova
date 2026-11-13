import 'package:chronova/core/services/language/language_service.dart';
import 'package:chronova/core/services/notifications/automatic_local_notifications.dart';
import 'package:chronova/core/services/notifications/local_notifications_service.dart';
import 'package:chronova/core/services/v1/local_storage_service.dart';
import 'package:chronova/core/services/connectivity/connectivity_service.dart';
import 'package:chronova/core/services/deep_link/deep_link_service.dart';
import 'package:chronova/core/services/auth/user_validation_service.dart';
import 'package:chronova/core/services/fcm/fcm_service.dart';
import 'package:chronova/core/services/admob/admob_service.dart';
import 'package:chronova/core/themes/theme.dart';
import 'package:chronova/features/history/data/history_data.dart';
import 'package:chronova/features/history/domain/repos/history_repository.dart';
import 'package:chronova/features/history/presentation/components/pdf_exporter.dart';
import 'package:chronova/features/settings/presentation/cubit/language_cubit.dart';
import 'package:chronova/features/settings/presentation/cubit/notifications_settings_cubit.dart';
import 'package:chronova/features/settings/presentation/cubit/theme_cubit.dart';
import 'package:chronova/features/splash/presentation/screens/splash_screen.dart';
import 'package:chronova/service_locator.dart';
import 'package:chronova/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'generated/l10n.dart';

// Background message handler for FCM
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  print('📩 Handling background message: ${message.messageId}');
  print('Title: ${message.notification?.title}');
  print('Body: ${message.notification?.body}');
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Initialize Supabase
  await Supabase.initialize(
    url: 'https://gydttflmqbjpizttgfsb.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imd5ZHR0ZmxtcWJqcGl6dHRnZnNiIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjM3Mjc5MzQsImV4cCI6MjA3OTMwMzkzNH0.n6AeePRgUG-_U40YJ3B1kbZ93VYHrakX5BtgylpdbN0',
  );

  // Setup authentication dependencies
  ServiceLocator.setupAuthDependencies();
  
  // Setup subscription dependencies
  ServiceLocator.setupSubscriptionDependencies();

  // Initialize Firebase Cloud Messaging
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  await FCMService.initialize();

  // Initialize AdMob
  await AdMobService.initialize();

  await LocalNotificationsService.init(); // Ensure the init method is awaited
  await LanguageService.init();
  await NotificationsCubit().load();
  await AutomaticLocalNotifications().setMonthlyNotifications();
  debugPrint('💡 Before runApp');
  await initPdfAssets();
  final db = HistoryRepository();

  await HistoryData(db).fillMissingDaysWithAbsence();

  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarColor: Colors.transparent, // transparent status bar
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  final isCompleted = await LocalStorageService.checkOnBoardingData();

  // Validate user on app startup
  print('🔍 Validating user on app startup...');
  final isUserValid = await UserValidationService.validateUserOnStartup();
  if (!isUserValid) {
    print('⚠️ User was deleted, data cleaned up');
  }

  runApp(MyApp(isOnBoardingCompleted: isCompleted));
}

class MyApp extends StatefulWidget {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  final bool isOnBoardingCompleted;
  const MyApp({super.key, required this.isOnBoardingCompleted});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final ConnectivityService _connectivityService = ConnectivityService();
  final DeepLinkService _deepLinkService = DeepLinkService();

  @override
  void initState() {
    super.initState();
    // Sync data on app startup if online
    _initializeConnectivity();
    // Initialize deep link handling for email verification
    _initializeDeepLinks();
    // Setup FCM foreground message handler
    _setupFCMHandlers();

    // Show Interstitial Ad on App Startup
    WidgetsBinding.instance.addPostFrameCallback((_) async {
       await AdMobService.showInterstitialAd();
    });
  }

  Future<void> _initializeConnectivity() async {
    // Check connectivity and sync if online
    await _connectivityService.syncNow();
    // Start periodic sync every 5 minutes
    _connectivityService.startPeriodicSync();
  }

  Future<void> _initializeDeepLinks() async {
    // Initialize deep link service to handle email verification links
    await _deepLinkService.initialize();
    print('🔗 Deep link service initialized');
  }

  void _setupFCMHandlers() {
    // Handle foreground messages
    FCMService.handleForegroundMessages();
    
    // Handle notification taps when app is in background
    FCMService.handleNotificationTaps();
    
    // Check if app was opened from terminated state via notification
    FCMService.checkInitialMessage();
  }

  @override
  void dispose() {
    _connectivityService.stopPeriodicSync();
    _deepLinkService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => ThemeCubit()..loadTheme()),
        BlocProvider(create: (context) => LanguageCubit()..loadLanguage()),
        BlocProvider(create: (context) => ServiceLocator.createAuthCubit()),
        BlocProvider(create: (context) => ServiceLocator.createSubscriptionCubit()..initialize()),
      ],
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, themeState) {
          return BlocBuilder<LanguageCubit, LanguageState>(
            builder: (context, languageState) {
              final languageCode = languageState is LanguageChanged
                  ? languageState.languageCode
                  : LanguageService.languageCode;

              return MaterialApp(
                debugShowCheckedModeBanner: false,
                title: 'Chronova',
                localizationsDelegates: const [
                  S.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                supportedLocales: S.delegate.supportedLocales,
                locale: Locale(languageCode),
                theme: AppTheme().lightTheme,
                darkTheme: AppTheme().darkTheme,
                themeMode: themeState.themeMode,
                home: SplashScreen(
                  isOnBoardingCompleted: widget.isOnBoardingCompleted,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
