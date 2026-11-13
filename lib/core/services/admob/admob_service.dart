import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:chronova/service_locator.dart';

/// AdMob Service
/// Manages ad loading and display based on user subscription status
class AdMobService {
  static bool _isInitialized = false;
  static BannerAd? _bannerAd;
  static InterstitialAd? _interstitialAd;
  static RewardedAd? _rewardedAd;

  // Test Ad Unit IDs (Replace with your real IDs in production)
  // ANDROID
  static const String _androidBannerAdUnitId = 'ca-app-pub-8902983710295596/4417282723';
  static const String _androidInterstitialAdUnitId = 'ca-app-pub-8902983710295596/8164956040';
  static const String _androidRewardedAdUnitId = 'ca-app-pub-8902983710295596/4174590209';
  
  // iOS (Using Android test IDs for placeholder, replace with iOS test IDs or real IDs)
  static const String _iosBannerAdUnitId = 'ca-app-pub-8902983710295596/9476864251';
  static const String _iosInterstitialAdUnitId = 'ca-app-pub-8902983710295596/7075235657';
  static const String _iosRewardedAdUnitId = 'ca-app-pub-8902983710295596/2368530420';

  static String get bannerAdUnitId {
    if (defaultTargetPlatform == TargetPlatform.android) {
      return _androidBannerAdUnitId;
    } else if (defaultTargetPlatform == TargetPlatform.iOS) {
      return _iosBannerAdUnitId;
    }
    return _androidBannerAdUnitId;
  }

  static String get interstitialAdUnitId {
    if (defaultTargetPlatform == TargetPlatform.android) {
      return _androidInterstitialAdUnitId;
    } else if (defaultTargetPlatform == TargetPlatform.iOS) {
      return _iosInterstitialAdUnitId;
    }
    return _androidInterstitialAdUnitId;
  }

  static String get rewardedAdUnitId {
    if (defaultTargetPlatform == TargetPlatform.android) {
      return _androidRewardedAdUnitId;
    } else if (defaultTargetPlatform == TargetPlatform.iOS) {
      return _iosRewardedAdUnitId;
    }
    return _androidRewardedAdUnitId;
  }

  /// Initialize Mobile Ads SDK
  static Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      await MobileAds.instance.initialize();
      // Add your test device ID here to receive test ads on your device.
      // You can find the device ID in the logs: "Use RequestConfiguration.Builder().setTestDeviceIds(Arrays.asList("YOUR_DEVICE_ID"))"
      /*
      await MobileAds.instance.updateRequestConfiguration(
        RequestConfiguration(testDeviceIds: ['YOUR_DEVICE_ID']),
      );
      */
      _isInitialized = true;
      print('✅ AdMob initialized successfully');
    } catch (e) {
      print('❌ Failed to initialize AdMob: $e');
    }
  }

  /// Check if user has active subscription (premium user)
  static Future<bool> isPremiumUser() async {
    try {
      final subscriptionRepo = ServiceLocator.subscriptionRepository;
      final hasSubscription = await subscriptionRepo.hasActiveSubscription();
      return hasSubscription;
    } catch (e) {
      print('⚠️ Error checking subscription status for ads: $e');
      return false; // Show ads if we can't verify subscription (safer default for monetization)
    }
  }

  /// Load Banner Ad
  /// Returns a new BannerAd instance. caller is responsible for disposal.
  /// Returns null if user is premium
  static Future<BannerAd?> loadBannerAd({
    String? adUnitId,
    Function(Ad)? onAdLoaded,
    Function(Ad, LoadAdError)? onAdFailedToLoad,
  }) async {
    // Check if user is premium
    final isPremium = await isPremiumUser();
    if (isPremium) {
      print('🌟 Premium user - No banner ad loaded');
      return null;
    }

    if (!_isInitialized) {
      await initialize();
    }

    try {
      final bannerAd = BannerAd(
        adUnitId: adUnitId ?? bannerAdUnitId,
        size: AdSize.banner,
        request: const AdRequest(),
        listener: BannerAdListener(
          onAdLoaded: (ad) {
            print('✅ Banner ad loaded');
            onAdLoaded?.call(ad);
          },
          onAdFailedToLoad: (ad, error) {
            print('❌ Banner ad failed to load: $error');
            ad.dispose();
            onAdFailedToLoad?.call(ad, error);
          },
        ),
      );

      await bannerAd.load();
      return bannerAd;
    } catch (e) {
      print('❌ Error loading banner ad: $e');
      return null;
    }
  }

  /// Load Interstitial Ad
  /// Returns false if user is premium or ad fails to load
  static Future<bool> loadInterstitialAd() async {
    // Check if user is premium
    final isPremium = await isPremiumUser();
    if (isPremium) {
      print('🌟 Premium user - No interstitial ad loaded');
      return false;
    }

    if (!_isInitialized) {
      await initialize();
    }

    try {
      await InterstitialAd.load(
        adUnitId: interstitialAdUnitId,
        request: const AdRequest(),
        adLoadCallback: InterstitialAdLoadCallback(
          onAdLoaded: (ad) {
            _interstitialAd = ad;
            print('✅ Interstitial ad loaded');
          },
          onAdFailedToLoad: (error) {
            print('❌ Interstitial ad failed to load: $error');
            _interstitialAd = null;
          },
        ),
      );
      return _interstitialAd != null;
    } catch (e) {
      print('❌ Error loading interstitial ad: $e');
      return false;
    }
  }

  /// Show Interstitial Ad
  /// Only shows if user is not premium and ad is loaded
  static Future<void> showInterstitialAd({
    VoidCallback? onAdDismissed,
  }) async {
    final isPremium = await isPremiumUser();
    if (isPremium) {
      print('🌟 Premium user - Interstitial ad skipped');
      onAdDismissed?.call();
      return;
    }

    if (_interstitialAd == null) {
      print('⚠️ Interstitial ad not loaded or expired. Trying to load a new one...');
      final loaded = await loadInterstitialAd();
      if (!loaded) {
          onAdDismissed?.call();
          return;
      }
    }

    if (_interstitialAd != null) {
        _interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
        onAdDismissedFullScreenContent: (ad) {
            print('📱 Interstitial ad dismissed');
            ad.dispose();
            _interstitialAd = null;
            onAdDismissed?.call();
            // Preload next ad
            loadInterstitialAd();
        },
        onAdFailedToShowFullScreenContent: (ad, error) {
            print('❌ Interstitial ad failed to show: $error');
            ad.dispose();
            _interstitialAd = null;
            onAdDismissed?.call();
        },
        );

        await _interstitialAd!.show();
    } else {
         onAdDismissed?.call();
    }
  }

  /// Load Rewarded Ad
  /// Returns false if user is premium or ad fails to load
  static Future<bool> loadRewardedAd() async {
    // Premium users can still watch rewarded ads for extra benefits if desired
    if (!_isInitialized) {
      await initialize();
    }

    try {
      await RewardedAd.load(
        adUnitId: rewardedAdUnitId,
        request: const AdRequest(),
        rewardedAdLoadCallback: RewardedAdLoadCallback(
          onAdLoaded: (ad) {
            _rewardedAd = ad;
            print('✅ Rewarded ad loaded');
          },
          onAdFailedToLoad: (error) {
            print('❌ Rewarded ad failed to load: $error');
            _rewardedAd = null;
          },
        ),
      );
      return _rewardedAd != null;
    } catch (e) {
      print('❌ Error loading rewarded ad: $e');
      return false;
    }
  }

  /// Show Rewarded Ad
  /// Shows even for premium users (optional rewards)
  /// Show Rewarded Ad
  /// Shows even for premium users (optional rewards)
  static Future<void> showRewardedAd({
    required Function(RewardItem reward) onUserEarnedReward,
    VoidCallback? onAdDismissed,
  }) async {
    final Completer<void> completer = Completer<void>();

    if (_rewardedAd == null) {
      print('⚠️ Rewarded ad not loaded. Trying to load...');
       final loaded = await loadRewardedAd();
       if (!loaded) {
           onAdDismissed?.call();
           completer.complete();
           return completer.future;
       }
    }

    if (_rewardedAd != null) {
        _rewardedAd!.fullScreenContentCallback = FullScreenContentCallback(
        onAdDismissedFullScreenContent: (ad) {
            print('📱 Rewarded ad dismissed');
            ad.dispose();
            _rewardedAd = null;
            onAdDismissed?.call();
            // Preload next ad
            loadRewardedAd();
            if (!completer.isCompleted) {
              completer.complete();
            }
        },
        onAdFailedToShowFullScreenContent: (ad, error) {
            print('❌ Rewarded ad failed to show: $error');
            ad.dispose();
            _rewardedAd = null;
            onAdDismissed?.call();
            if (!completer.isCompleted) {
              completer.complete();
            }
        },
        );

        await _rewardedAd!.show(
        onUserEarnedReward: (ad, reward) {
            onUserEarnedReward(reward);
        },
        );
    } else {
        onAdDismissed?.call();
        if (!completer.isCompleted) {
          completer.complete();
        }
    }
    
    return completer.future;
  }

  /// Dispose all ads
  static void dispose() {
    _bannerAd?.dispose();
    _bannerAd = null;
    _interstitialAd?.dispose();
    _interstitialAd = null;
    _rewardedAd?.dispose();
    _rewardedAd = null;
  }
}
