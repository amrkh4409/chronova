import 'package:chronova/core/enums/auth_enums.dart' as auth_enums;
import 'package:chronova/core/services/supabase/supabase_user_service.dart';
import 'package:chronova/core/services/v1/local_storage_service.dart';
import 'package:chronova/core/themes/colors.dart';
import 'package:chronova/core/themes/components/show_custom_diolog.dart';
import 'package:chronova/core/utils/custom_snackbar.dart';
import 'package:chronova/core/utils/profile_picture_helper.dart';
import 'package:chronova/features/authentication/data/datasources/firebase_auth_datasource.dart';
import 'package:chronova/features/authentication/domain/entities/auth_user_entity.dart';
import 'package:chronova/features/authentication/presentation/screens/sign_in_screen.dart';
import 'package:chronova/features/on_boarding/domain/models/on_boarding_data.dart';

import 'package:chronova/features/settings/presentation/components/custom_settings_appbar.dart';
import 'package:chronova/features/settings/presentation/screens/change_password.dart';
import 'package:chronova/features/settings/presentation/screens/edit_profile.dart';
import 'package:chronova/features/subscription/presentation/pages/subscription_page.dart';
import 'package:chronova/generated/l10n.dart';
import 'package:chronova/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:hugeicons/styles/stroke_rounded.dart';
import 'package:intl/intl.dart';
import 'package:solar_icons/solar_icons.dart';
import 'package:chronova/core/widgets/banner_ad_widget.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final FirebaseAuthDataSource _authDataSource = ServiceLocator.authDataSource;
  
  AuthUserEntity? _currentUser;
  OnBoardingData? _userSettings;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    setState(() => _isLoading = true);
    
    try {
      // Check if user is authenticated
      final isSignedIn = await _authDataSource.isUserSignedIn();
      
      if (!isSignedIn) {
        // Redirect to auth screen if not signed in
        if (mounted) {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => const SignInScreen()),
          );
        }
        return;
      }

      // Get current user from Firebase
      final firebaseUser = _authDataSource.currentUser;
      if (firebaseUser == null) {
        throw Exception('No user found');
      }

      // Get user data from Supabase
      _currentUser = await SupabaseUserService.getUserData(firebaseUser.uid);
      
      // If no data in Supabase, use Firebase data
      if (_currentUser == null) {
        _currentUser = AuthUserEntity(
          uid: firebaseUser.uid,
          email: firebaseUser.email,
          fullName: firebaseUser.fullName,
          displayName: firebaseUser.displayName,
          photoUrl: firebaseUser.photoUrl,
          emailVerified: firebaseUser.emailVerified,
          provider: firebaseUser.provider,
          subscriptionType: firebaseUser.subscriptionType,
          createdAt: firebaseUser.createdAt,
          subscriptionStartDate: firebaseUser.subscriptionStartDate,
          subscriptionExpiryDate: firebaseUser.subscriptionExpiryDate,
        );
        // Save to Supabase for future use
        await SupabaseUserService.saveUserData(_currentUser!);
      }
      
      // Get user settings (for currency)
      _userSettings = await LocalStorageService.getOnBoardingData();
      
      setState(() => _isLoading = false);
    } catch (e) {
      print('Error loading user data: $e');
      setState(() => _isLoading = false);
      if (mounted) {
        CustomSnackBar.showError(context, 'Failed to load user data: $e');
      }
    }
  }

  Future<void> _handleLogout() async {
    // Show confirmation dialog
    final confirmed = await showCustomDialog<bool>(
       context,
      
        title: S.of(context).logout,
        message: S.of(context).logout_confirmation,
        imagePath: "assets/images/attention.png",
        lightColor: Theme.of(context).colorScheme.error,
         actions: [
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(context, false),
                        style: ButtonStyle(
                          backgroundColor: WidgetStateProperty.all<Color>(
                            Theme.of(context).colorScheme.surface,
                          ),
                        ),
                        child: Text(
                          S.of(context).cancel,
                          style: Theme.of(context).textTheme.labelMedium
                              ?.copyWith(
                                color:
                                    Theme.brightnessOf(context) == Brightness.dark
                                    ? Colors.white.withValues(alpha: 0.7)
                                    : null,
                              ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      child: ElevatedButton(
                        style: ButtonStyle(
                          backgroundColor: WidgetStateProperty.all<Color>(
                            AppColors.red,
                          ),
                          overlayColor: WidgetStateProperty.all<Color>(
                            AppColors.red,
                          ),
                        ),
                        onPressed: () => Navigator.pop(context, true),
                        child: Text(
                          S.of(context).logout,
                          style: Theme.of(
                            context,
                          ).textTheme.labelMedium?.copyWith(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                ],
        
      
    );

    if (confirmed == true) {
      try {
        await _authDataSource.signOut();
        
        if (mounted) {
          // Navigate to sign-in screen and wait for result
          final result = await Navigator.of(context).push<bool>(
            MaterialPageRoute(
              builder: (context) => const SignInScreen(),
            ),
          );
          
          // If user signed in successfully (result == true), reload data
          if (result == true && mounted) {
            await _loadUserData();
          } else if (mounted) {
            // If user cancelled or didn't sign in, pop back to settings
            Navigator.of(context).pop();
          }
        }
      } catch (e) {
        if (mounted) {
          CustomSnackBar.showError(context, '${S.of(context).error}: $e');
        }
      }
    }
  }

  Future<void> _navigateToEditProfile() async {
    final result = await Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            EditProfileScreen(user: _currentUser!),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final isRTL = Directionality.of(context) == TextDirection.RTL;
          final begin = isRTL ? const Offset(-1.0, 0.0) : const Offset(1.0, 0.0);
          const end = Offset.zero;
          const curve = Curves.ease;

          final tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

          return SlideTransition(
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    );

    // Reload user data if profile was updated
    if (result == true) {
      _loadUserData();
    }
  }

  Future<void> _navigateToChangePassword() async {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const ChangePasswordScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final isRTL = Directionality.of(context) == TextDirection.RTL;
          final begin = isRTL ? const Offset(-1.0, 0.0) : const Offset(1.0, 0.0);
          const end = Offset.zero;
          const curve = Curves.ease;

          final tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

          return SlideTransition(
            position: animation.drive(tween),
            child: child,
          );
        },
      ),
    );
  }

  String _formatDate(DateTime date) {
    return DateFormat('MMM dd, yyyy').format(date);
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (_currentUser == null) {
      return const Scaffold(
        body: Center(
          child: Text('No user data available'),
        ),
      );
    }

    return Scaffold(
      appBar: CustomSettingsAppBar(
        title: S.of(context).profile,
      ),
      body: RefreshIndicator(
        
        onRefresh: _loadUserData,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Profile Header
              _buildProfileHeader(),
              const SizedBox(height: 30),

              // Account Information Section
              _buildSectionTitle(S.of(context).account_information),
              const SizedBox(height: 15),
              _buildInfoCard(
                icon: SolarIconsOutline.calendar,
                title: S.of(context).account_created,
                value: _formatDate(_currentUser!.createdAt),
              ),
              const SizedBox(height: 10),
              _buildInfoCard(
                icon: SolarIconsOutline.wallet,
                title: S.of(context).currency,
                value: _userSettings?.currency ?? 'EGP',
              ),
              const SizedBox(height: 10),
              _buildInfoCard(
                icon: _currentUser!.emailVerified 
                    ? SolarIconsOutline.shieldCheck 
                    : SolarIconsOutline.dangerTriangle,
                title: 'Email Verification',
                value: _currentUser!.emailVerified ? 'Verified' : 'Not Verified',
                valueColor: _currentUser!.emailVerified 
                    ? Colors.green 
                    : Colors.orange,
              ),
              const SizedBox(height: 10),
              _buildInfoCard(
                icon: SolarIconsOutline.crownStar,
                title: S.of(context).subscription_status,
                value: _currentUser!.subscriptionType.displayName,
                valueColor: _currentUser!.subscriptionType.isPremium
                    ? Colors.amber
                    : Colors.grey,
              ),
              if (_currentUser!.subscriptionType.isPremium) ...[
                const SizedBox(height: 10),
                _buildInfoCard(
                  icon: SolarIconsOutline.calendarDate,
                  title: S.of(context).subscription_expires,
                  value: _currentUser!.subscriptionExpiryDate != null
                      ? _formatDate(_currentUser!.subscriptionExpiryDate!)
                      : 'N/A',
                ),
              ],
              
              // Upgrade to Premium Card for Free Users
              // Subscription Action Card
              if (!_currentUser!.subscriptionType.isPremium) ...[
                const SizedBox(height: 15),
                _buildUpgradeToPremiumCard(context),
              ] else ...[
                const SizedBox(height: 15),
                _buildManageSubscriptionCard(context),
              ],

              const SizedBox(height: 30),

              // Actions Section
              _buildSectionTitle(S.of(context).actions),
              const SizedBox(height: 15),
              _buildActionButton(
                icon: SolarIconsOutline.user,
                title: S.of(context).edit_profile,
                onTap: _navigateToEditProfile,
              ),
              const SizedBox(height: 10),
              if (_currentUser!.provider == auth_enums.AuthProvider.email) ...[
                _buildActionButton(
                  icon: SolarIconsOutline.lockPassword,
                  title: S.of(context).change_password,
                  onTap: _navigateToChangePassword,
                ),
                const SizedBox(height: 10),
              ],
              _buildActionButton(
                icon: SolarIconsOutline.logout,
                title: S.of(context).logout,
                onTap: _handleLogout,
                isDestructive: true,
              ),
               SizedBox(height: 20),
               const BannerAdWidget(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      decoration: BoxDecoration(
        
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        
        // boxShadow: [
        //   BoxShadow(
        //     color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
        //     blurRadius: 10,
        //     offset: const Offset(0, 4),
        //   ),
        // ],
      ),
      child: ClipRRect(
        clipBehavior: Clip.hardEdge,
        borderRadius: BorderRadius.circular(20),
        child: CustomPaint(
          
          painter: CustomProfilePainter(),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                // Profile Picture
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Theme.of(context).colorScheme.primary,
                      width: 3,
                    ),
                  ),
                  child: ClipOval(
                    child: _currentUser!.photoUrl != null && _currentUser!.photoUrl!.isNotEmpty
                        ? Image.network(
                            _currentUser!.photoUrl!,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              // Show initials if image fails to load
                              return ProfilePictureHelper.buildInitialsAvatar(
                                fullName: _currentUser!.fullName,
                                size: 100,
                                fontSize: 40,
                              );
                            },
                          )
                        : ProfilePictureHelper.buildInitialsAvatar(
                            fullName: _currentUser!.fullName,
                            size: 100,
                            fontSize: 40,
                          ),
                  ),
                ),
                const SizedBox(height: 15),
            
                // User Name
                Text(
                  _currentUser!.fullName,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 5),
            
                // Email
                Text(
                  _currentUser!.email,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
                      ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
            
                // Provider Badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      HugeIcon(
                        icon: _getProviderIcon(_currentUser!.provider),
                        size: 16,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        _currentUser!.provider.displayName,
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.primary,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
            
                // Email Verification Badge
                if (!_currentUser!.emailVerified) ...[
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.orange.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.orange),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          SolarIconsOutline.dangerTriangle,
                          size: 16,
                          color: Colors.orange,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          S.of(context).email_not_verified,
                          style: TextStyle(
                            color: Colors.orange,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

    _getProviderIcon(auth_enums.AuthProvider provider) {
    switch (provider) {
      case auth_enums.AuthProvider.google:
        return HugeIconsStrokeRounded.google;
      case auth_enums.AuthProvider.apple:
        return HugeIconsStrokeRounded.apple01;
      case auth_enums.AuthProvider.facebook:
        return HugeIconsStrokeRounded.facebook01;
      case auth_enums.AuthProvider.email:
      default:
        return HugeIconsStrokeRounded.mail01;
    }
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String value,
    Color? valueColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              size: 24,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
                      ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: valueColor,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: isDestructive
              ? Colors.red.withValues(alpha: 0.05)
              : Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: isDestructive
              ? Border.all(color: Colors.red.withValues(alpha: 0.3))
              : null,
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: isDestructive
                    ? Colors.red.withValues(alpha: 0.1)
                    : Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                size: 24,
                color: isDestructive
                    ? Colors.red
                    : Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: isDestructive ? Colors.red : null,
                      fontWeight: FontWeight.w500,
                    ),
              ),
            ),
            Icon(
              SolarIconsOutline.altArrowRight,
              size: 20,
              color: isDestructive
                  ? Colors.red
                  : Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
            ),
          ],
        ),
      ),
    );
  }
  
  }
  
  Widget _buildUpgradeToPremiumCard(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const SubscriptionPage(),
          ),
        );
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.primary,
              AppColors.primary.withOpacity(0.7),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.3),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                SolarIconsOutline.crownStar,
                size: 32,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    S.of(context).subscribeToPremium,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    S.of(context).premiumFeatures,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.9),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              SolarIconsOutline.altArrowRight,
              color: Colors.white,
              size: 24,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildManageSubscriptionCard(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const SubscriptionPage(),
          ),
        );
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.primary.withOpacity(0.2),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                SolarIconsOutline.settings,
                size: 32,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Manage Subscription', // TODO: Add to l10n
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurface,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'View details, cancel or update', // TODO: Add to l10n
                    style: TextStyle(
                      color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.7),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              SolarIconsOutline.altArrowRight,
              color: Theme.of(context).colorScheme.onSurface,
              size: 24,
            ),
          ],
        ),
      ),
    );
  }




class CustomProfilePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal,50); // البلور

    // أول دايرة - فوق يمين
    canvas.drawCircle(
      Offset(size.width * 0.09, size.height * 0.12),
      20, // حجم الدايرة الأساسي
      paint..color = AppColors.primary,
    );

    // تاني دايرة - تحت شمال
    canvas.drawCircle(
      Offset(size.width * 0.92, size.height * 0.88),
      20,
      paint..color = AppColors.primary,
    );
    


  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
