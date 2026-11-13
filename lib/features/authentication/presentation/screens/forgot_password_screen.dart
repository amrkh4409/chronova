import 'package:chronova/features/authentication/presentation/components/custom_auth_app_bar.dart';
import 'package:chronova/features/authentication/presentation/components/custom_auth_painter.dart';
import 'package:chronova/features/authentication/presentation/components/auth_text_field.dart';
import 'package:chronova/features/authentication/presentation/components/custom_auth_snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chronova/features/authentication/presentation/cubits/auth_cubit.dart';
import 'package:chronova/generated/l10n.dart';
import 'package:solar_icons/solar_icons.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _sendResetEmail() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });
      
      await context.read<AuthCubit>().sendPasswordResetEmail(_emailController.text.trim());
      
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is PasswordResetEmailSent) {
          CustomAuthSnackbar.showSuccess(
            context,
            S.of(context).auth_forgot_password_success(state.email),
          );
          // Navigate back to sign in after short delay
          Future.delayed(const Duration(seconds: 2), () {
            if (mounted) {
              Navigator.of(context).pop();
            }
          });
        } else if (state is AuthError) {
          CustomAuthSnackbar.showError(context, state.message);
        }
      },
      child: Scaffold(
        appBar: CustomAuthAppBar(
          title: S.of(context).auth_forgot_password_title,
        ),
        body: CustomPaint(
          painter: CustomAuthPainter(),
          child: SafeArea(
            child: GestureDetector(
              onTap: () => FocusScope.of(context).unfocus(),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      
                      // Lock Icon
                      Container(
                        width: 75,
                        height: 75,
                        decoration: BoxDecoration(
                          
                          color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Icon(
                          SolarIconsOutline.lockPassword,
                          size: 35,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                      const SizedBox(height: 32),
                      
                      // Title
                      Text(
                        S.of(context).auth_forgot_password_heading,
                        style: Theme.of(context).textTheme.headlineLarge!.copyWith(fontSize: 26),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      
                      // Description
                      Text(
                        S.of(context).auth_forgot_password_subtitle,
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(fontSize: 16),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 30),
                      
                      // Email Field
                      AuthTextField(
                        controller: _emailController,
                        label: S.of(context).auth_forgot_password_email_label,
                        hint: S.of(context).auth_forgot_password_email_hint,
                        keyboardType: TextInputType.emailAddress,
                        prefixIcon: SolarIconsOutline.letter,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return S.of(context).auth_error_email_required;
                          }
                          if (!value.contains('@')) {
                            return S.of(context).auth_error_email_invalid;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 24),
                      
                      // Send Reset Link Button
                      SizedBox(
                        height: 56,
                        width: double.infinity,
                        child: ElevatedButton(
                          
                          onPressed: _isLoading ? null : _sendResetEmail,
                          style: ElevatedButton.styleFrom(
                            
                            backgroundColor: Theme.of(context).colorScheme.primary,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 0,
                          ),
                          child: _isLoading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                  ),
                                )
                              : Text(
                                  S.of(context).auth_forgot_password_button,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      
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
                            Row(
                              children: [
                                Icon(
                                  Icons.info_outline,
                                  size: 20,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  S.of(context).auth_forgot_password_info_title,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Theme.of(context).colorScheme.primary,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            _buildInstructionItem(S.of(context).auth_forgot_password_step1),
                            const SizedBox(height: 8),
                            _buildInstructionItem(S.of(context).auth_forgot_password_step2),
                            const SizedBox(height: 8),
                            _buildInstructionItem(S.of(context).auth_forgot_password_step3),
                            const SizedBox(height: 8),
                            _buildInstructionItem(S.of(context).auth_forgot_password_step4),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      
                      // Back to Sign In
                      TextButton.icon(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        icon: const Icon(Icons.arrow_back),
                        label: Text(S.of(context).auth_forgot_password_back),
                        style: TextButton.styleFrom(
                          foregroundColor: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                      const SizedBox(height: 16),
                      
                      // Help Text
                      Text(
                        S.of(context).auth_forgot_password_help,
                        style: Theme.of(context).textTheme.bodySmall!.copyWith(
                          fontSize: 13
                        ),
                        textAlign: TextAlign.center,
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

  Widget _buildInstructionItem(String text) {
    return Row(
      children: [
        Icon(
          Icons.check_circle,
          size: 16,
          color: Theme.of(context).colorScheme.primary,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Theme.of(context).textTheme.headlineSmall!.color),
          ),
        ),
      ],
    );
  }
}
