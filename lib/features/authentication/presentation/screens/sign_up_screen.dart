import 'package:chronova/features/authentication/presentation/components/custom_auth_app_bar.dart';
import 'package:chronova/features/authentication/presentation/components/custom_auth_painter.dart';
import 'package:chronova/features/authentication/presentation/components/custom_auth_snackbar.dart';
import 'package:chronova/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chronova/features/authentication/presentation/cubits/auth_cubit.dart';
import 'package:chronova/features/authentication/presentation/components/auth_button.dart';
import 'package:chronova/features/authentication/presentation/components/auth_text_field.dart';
import 'package:chronova/features/authentication/presentation/components/social_signin_button.dart';
import 'package:chronova/features/authentication/presentation/screens/email_verification_screen.dart';
import 'package:solar_icons/solar_icons.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  late TextEditingController _fullNameController;
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  late TextEditingController _confirmPasswordController;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _fullNameController = TextEditingController();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAuthAppBar(),
      body: CustomPaint(
        painter: CustomAuthPainter(),
        child: SafeArea(
          child: BlocListener<AuthCubit, AuthState>(
            listener: (context, state) {
              if (state is AuthSignUpSuccess) {
                // Send verification email
                context.read<AuthCubit>().sendEmailVerification();

                // Navigate to email verification screen
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(
                    builder: (_) => const EmailVerificationScreen(),
                  ),
                );
              } else if (state is AuthError) {
                CustomAuthSnackbar.showError(context, state.message);
              }
            },
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 75,
                        height: 75,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: Theme.of(
                            context,
                          ).colorScheme.primary.withValues(alpha: 0.1),
                        ),
                        child: Center(
                          child: Icon(
                            SolarIconsOutline.userPlus,
                            color: Theme.of(context).colorScheme.primary,
                            size: 35,
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),
                      Text(
                        S.of(context).auth_sign_up_welcome,
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        S.of(context).auth_sign_up_subtitle,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Theme.of(context).textTheme.bodySmall?.color,
                        ),
                      ),
                      const SizedBox(height: 32),
                      AuthTextField(
                        controller: _fullNameController,
                        label: S.of(context).auth_sign_up_full_name_label,
                        hint: S.of(context).auth_sign_up_full_name_hint,
                        keyboardType: TextInputType.name,
                        prefixIcon: SolarIconsOutline.user,
                        validator: (value) {
                          if (value?.isEmpty ?? true) {
                            return S.of(context).auth_error_full_name_required;
                          }
                          if (value!.length < 2) {
                            return S.of(context).auth_error_full_name_length;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      AuthTextField(
                        controller: _emailController,
                        label: S.of(context).auth_sign_up_email_label,
                        hint: S.of(context).auth_sign_up_email_hint,
                        keyboardType: TextInputType.emailAddress,
                        prefixIcon: SolarIconsOutline.letter,
                        validator: (value) {
                          if (value?.isEmpty ?? true) {
                            return S.of(context).auth_error_email_required;
                          }
                          if (!value!.contains('@')) {
                            return S.of(context).auth_error_email_invalid;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      AuthTextField(
                        controller: _passwordController,
                        label: S.of(context).auth_sign_up_password_label,
                        hint: S.of(context).auth_sign_up_password_hint,
                        isPassword: true,
                        prefixIcon: SolarIconsOutline.lockKeyholeMinimalistic,
                        validator: (value) {
                          if (value?.isEmpty ?? true) {
                            return S.of(context).auth_error_password_required;
                          }
                          if (value!.length < 6) {
                            return S.of(context).auth_error_password_weak;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      AuthTextField(
                        controller: _confirmPasswordController,
                        label: S
                            .of(context)
                            .auth_sign_up_confirm_password_label,
                        hint: S.of(context).auth_sign_up_confirm_password_hint,
                        isPassword: true,
                        prefixIcon: SolarIconsOutline.lockKeyholeMinimalistic,
                        validator: (value) {
                          if (value?.isEmpty ?? true) {
                            return S.of(context).auth_error_password_required;
                          }
                          if (value != _passwordController.text) {
                            return S.of(context).auth_error_passwords_not_match;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 24),
                      BlocBuilder<AuthCubit, AuthState>(
                        builder: (context, state) {
                          final isLoading = state is AuthLoading;
                          return AuthButton(
                            label: S.of(context).auth_sign_up_button,
                            isLoading: isLoading,
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                context.read<AuthCubit>().signUpWithEmail(
                                  _emailController.text.trim(),
                                  _passwordController.text,
                                  _fullNameController.text.trim(),
                                );
                              }
                            },
                          );
                        },
                      ),

                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Expanded(
                            child: Divider(
                              color: Colors.grey.withValues(alpha: 0.2),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              S.of(context).auth_sign_in_or,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ),
                          Expanded(
                            child: Divider(
                              color: Colors.grey.withValues(alpha: 0.2),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      BlocBuilder<AuthCubit, AuthState>(
                        builder: (context, state) {
                          final isLoading = state is AuthLoading;
                          return SocialSignInButton(
                            label: S.of(context).auth_sign_in_google,
                            assetPath: 'assets/images/google.png',
                            isLoading: isLoading,
                            onPressed: () {
                              context.read<AuthCubit>().signInWithGoogle();
                            },
                          );
                        },
                      ),

                      const SizedBox(height: 24),

                      Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              S.of(context).auth_sign_up_have_account,
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: Text(
                                S.of(context).auth_sign_up_sign_in,
                                style: Theme.of(context).textTheme.labelMedium
                                    ?.copyWith(
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.primary,
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
