import 'package:chronova/features/authentication/presentation/components/custom_auth_app_bar.dart';
import 'package:chronova/features/authentication/presentation/components/custom_auth_painter.dart';
import 'package:chronova/features/authentication/presentation/components/custom_auth_snackbar.dart';
import 'package:chronova/features/authentication/presentation/screens/sign_in_screen.dart';
import 'package:chronova/features/home/presentation/screens/home.dart';
import 'package:chronova/router_screens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chronova/features/authentication/presentation/cubits/auth_cubit.dart';
import 'package:chronova/generated/l10n.dart';
import 'package:solar_icons/solar_icons.dart';
import 'dart:async';

class EmailVerificationScreen extends StatefulWidget {
  const EmailVerificationScreen({super.key});

  @override
  State<EmailVerificationScreen> createState() => _EmailVerificationScreenState();
}

class _EmailVerificationScreenState extends State<EmailVerificationScreen> {
  bool _isCheckingVerification = false;
  Timer? _timer;
  Timer? _resendTimer;         // timer for countdown
  int _resendCountdown = 0;

  @override
  void initState() {
    super.initState();
    // Start checking for email verification every 3 seconds
    _startVerificationCheck();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _resendTimer?.cancel();  
    super.dispose();
  }

  void _startVerificationCheck() {
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) async {
      await context.read<AuthCubit>().checkEmailVerification();
    });
  }

  void _stopVerificationCheck() {
    _timer?.cancel();
  }

  Future<void> _sendVerificationEmail() async {
    if (!mounted) return;
    setState(() {
      _resendCountdown = 60; // 60 seconds cooldown
    });

    await context.read<AuthCubit>().sendEmailVerification();
    // Cancel old timer if exists
    _resendTimer?.cancel();
    
    // Start countdown
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_resendCountdown > 0) {
        setState(() {
          _resendCountdown--;
        });
      } else {
        timer.cancel();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is EmailVerificationSent) {
          CustomAuthSnackbar.showSuccess(
            context,
            S.of(context).auth_email_verification_sent,
          );
        } else if (state is AuthError) {
          CustomAuthSnackbar.showError(context, state.message);
        } else if (state is AuthUserChanged && state.emailVerified) {
          // Email verified! Stop checking and navigate
          _stopVerificationCheck();
          CustomAuthSnackbar.showSuccess(
            context,
            S.of(context).auth_email_verification_success,
          );
          // Navigate to home after a short delay
          Future.delayed(const Duration(seconds: 2), () {
            if (mounted) {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(
                  builder: (context) => const RouterScreens(),
                ) ,
                (route) => false,
              );
            }
          });
        }
      },
      child: Scaffold(
        appBar: CustomAuthAppBar(
          title: S.of(context).auth_email_verification_title,
        ),
        body: CustomPaint(
          painter: CustomAuthPainter(),
          child: SafeArea(
            child: GestureDetector(
              onTap: () => FocusScope.of(context).unfocus(),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Email Icon
                    Container(
                      width: 75,
                      height: 75,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Icon(
                        SolarIconsOutline.letter,
                        size: 35,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 32),
              
                    // Title
                    Text(
                      S.of(context).auth_email_verification_heading,
                      style: Theme.of(context).textTheme.headlineLarge!.copyWith(fontSize: 26),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
              
                    // Description
                    BlocBuilder<AuthCubit, AuthState>(
                      builder: (context, state) {
                        String email = '';
                        if (state is AuthUserChanged) {
                          email = state.email ?? '';
                        } else if (state is AuthSignUpSuccess) {
                          email = state.email;
                        }
              
                        return Text(
                          S.of(context).auth_email_verification_subtitle(email),
                          style: Theme.of(context).textTheme.bodyLarge!.copyWith(fontSize: 16),
                          textAlign: TextAlign.center,
                        );
                      },
                    ),
                    const SizedBox(height: 32),
              
                    // Instructions
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.6)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildInstructionItem(
                            S.of(context).auth_email_verification_step1,
                            Icons.inbox,
                          ),
                          const SizedBox(height: 12),
                          _buildInstructionItem(
                            S.of(context).auth_email_verification_step2,
                            Icons.link,
                          ),
                          const SizedBox(height: 12),
                          _buildInstructionItem(
                            S.of(context).auth_email_verification_step3,
                            Icons.phone_android,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    // Auto-detection info
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.secondary.withValues(alpha: 0.05),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Theme.of(context).colorScheme.secondary.withValues(alpha: 0.6)),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.autorenew,
                            size: 20,
                            color: Colors.green.shade700,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              S.of(context).auth_email_verification_auto_check,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.green.shade700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
            
                  // Checking status
                  if (_isCheckingVerification)
                    Column(
                      children: [
                        const CircularProgressIndicator(),
                        const SizedBox(height: 16),
                        Text(
                          S.of(context).auth_email_verification_checking,
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
            
                  const SizedBox(height: 24),
              
                    // Resend Email Button
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton.icon(
                        onPressed: _resendCountdown > 0
                            ? null
                            : () => _sendVerificationEmail(),
                        icon: const Icon(Icons.refresh),
                        label: Text(
                          _resendCountdown > 0
                              ? S.of(context).auth_email_verification_resend_countdown(_resendCountdown)
                              : S.of(context).auth_email_verification_resend,
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Theme.of(context).colorScheme.primary,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
              
                    // Manual Check Button
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: OutlinedButton.icon(
                        onPressed: () async {
                          setState(() {
                            _isCheckingVerification = true;
                          });
                          await context.read<AuthCubit>().checkEmailVerification();
                          setState(() {
                            _isCheckingVerification = false;
                          });
                        },
                        icon: const Icon(Icons.check_circle_outline),
                        label: Text(S.of(context).auth_email_verification_manual_check),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Theme.of(context).colorScheme.primary,
                          side: BorderSide(color: Theme.of(context).colorScheme.primary),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
            
                  // Sign Out Button
                  TextButton(
                    onPressed: () {
                      _stopVerificationCheck();
                      context.read<AuthCubit>().signOut();
                      Navigator.of(context).pushReplacement(MaterialPageRoute(
                        builder: (context) => const SignInScreen(),
                      ));
                    },
                    child: Text(
                      S.of(context).auth_email_verification_sign_out,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error
                        ,
                        fontSize: 14,
                      ),
                    ),
                  ),
            
                  const SizedBox(height: 24),
              
                    // Help Text
                    Text(
                      S.of(context).auth_email_verification_help,
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(fontSize: 13),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        ),
      
    );
  }

  Widget _buildInstructionItem(String text, IconData icon) {
    return Row(
      children: [
        Icon(
          icon,
          size: 20,
          color: Theme.of(context).colorScheme.primary,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
              color: Theme.of(context).textTheme.headlineSmall!.color,
            ),
          ),
        ),
      ],
    );
  }
}
