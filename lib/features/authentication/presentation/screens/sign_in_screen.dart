import 'package:chronova/features/authentication/presentation/components/custom_auth_app_bar.dart';
import 'package:chronova/features/authentication/presentation/components/custom_auth_painter.dart';
import 'package:chronova/features/authentication/presentation/components/custom_auth_snackbar.dart';
import 'package:chronova/features/on_boarding/presentation/screens/on_boarding_screens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chronova/features/authentication/presentation/cubits/auth_cubit.dart';
import 'package:chronova/features/authentication/presentation/components/auth_button.dart';
import 'package:chronova/features/authentication/presentation/components/auth_text_field.dart';
import 'package:chronova/features/authentication/presentation/components/social_signin_button.dart';
import 'package:chronova/generated/l10n.dart';
import 'package:solar_icons/solar_icons.dart';
import 'sign_up_screen.dart' hide SingleChildScrollView;
import 'forgot_password_screen.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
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
              if (state is AuthSignInSuccess) {
                CustomAuthSnackbar.showSuccess(
                  context,
                  S.of(context).auth_sign_in_success,
                );
                Future.delayed(const Duration(milliseconds: 500), () {
                  if (mounted) {
                    Navigator.of(context).pop(true); // Return true on successful sign-in
                    // Navigator.of(context).pushAndRemoveUntil( MaterialPageRoute(builder: (context) => const OnBoardingScreens()) , (route) => true); // Return true on successful sign-in
                  }
                });
              } else if (state is AuthError) {
                CustomAuthSnackbar.showError(context, state.message);
              }
            },
            child: GestureDetector(
              onTap: () => FocusScope.of(context).unfocus(),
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
                              color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                            ),
                            child: Center(
                              child: Icon(
                                SolarIconsOutline.login_2,
                                color: Theme.of(context).colorScheme.primary,
                                size: 35,
                              ),
                            ),
                          ),
                          const SizedBox(height: 30),
                        Text(
                          S.of(context).auth_sign_in_title,
                          style: Theme.of(context).textTheme.headlineMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          S.of(context).auth_sign_in_subtitle,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: Theme.of(context).textTheme.bodySmall?.color,
                          ),
                        ),
                        const SizedBox(height: 32),
                        AuthTextField(
                          controller: _emailController,
                          label: S.of(context).auth_sign_in_email_label,
                          hint: S.of(context).auth_sign_in_email_hint,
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
                          label: S.of(context).auth_sign_in_password_label,
                          hint: S.of(context).auth_sign_in_password_hint,
                          isPassword: true,
                          prefixIcon: SolarIconsOutline.lockKeyholeMinimalistic,
                          validator: (value) {
                            if (value?.isEmpty ?? true) {
                              return S.of(context).auth_error_password_required;
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 15),
                        Align(
                          alignment: Alignment.centerRight,
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const ForgotPasswordScreen(),
                                ),
                              );
                            },
                            child:Text(
                              S.of(context).auth_sign_in_forgot_password,
                              style: Theme.of(context).textTheme.labelMedium
                                  ?.copyWith(color: Theme.of(context).colorScheme.primary),
                            ) ,),
                          ) ,
                        const SizedBox(height: 24),
                        BlocBuilder<AuthCubit, AuthState>(
                          builder: (context, state) {
                            final isLoading = state is AuthLoading;
                            return AuthButton(
                              label: S.of(context).auth_sign_in_button,
                              isLoading: isLoading,
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  context.read<AuthCubit>().signInWithEmail(
                                    _emailController.text.trim(),
                                    _passwordController.text,
                                  );
                                }
                              },
                            );
                          },
                        ),
                        const SizedBox(height: 24),
                        Row(
                          children: [
                            Expanded(child: Divider(color: Colors.grey.withValues(alpha: 0.2),)),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              child: Text(
                                S.of(context).auth_sign_in_or,
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                            Expanded(child: Divider(color: Colors.grey.withValues(alpha: 0.2),)),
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
                                S.of(context).auth_sign_in_no_account,
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                              TextButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => const SignUpScreen(),
                                    ),
                                  );
                                },
                                child: Text(
                                  S.of(context).auth_sign_in_sign_up,
                                  style: Theme.of(context).textTheme.labelMedium
                                      ?.copyWith(
                                        color: Theme.of(context).colorScheme.primary,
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
      ),
    );
  }
}
