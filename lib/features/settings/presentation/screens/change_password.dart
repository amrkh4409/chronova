import 'package:chronova/core/components/custom_text_field.dart';
import 'package:chronova/core/utils/custom_snackbar.dart';
import 'package:chronova/generated/l10n.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _isLoading = false;

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _changePassword() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _isLoading = true);

    try {
      final currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser == null || currentUser.email == null) {
        throw Exception('No user logged in');
      }

      // Re-authenticate user with current password
      final credential = EmailAuthProvider.credential(
        email: currentUser.email!,
        password: _currentPasswordController.text.trim(),
      );

      await currentUser.reauthenticateWithCredential(credential);

      // Update password
      await currentUser.updatePassword(_newPasswordController.text.trim());

      if (mounted) {
        CustomSnackBar.showSuccess(
          context,
          S.of(context).password_changed_successfully,
        );

        // Go back to profile screen
        Navigator.pop(context);
      }
    } on FirebaseAuthException catch (e) {
      String errorMessage;
      
      switch (e.code) {
        case 'wrong-password':
          errorMessage = S.of(context).current_password_incorrect;
          break;
        case 'weak-password':
          errorMessage = S.of(context).password_too_weak;
          break;
        case 'requires-recent-login':
          errorMessage = S.of(context).please_login_again;
          break;
        default:
          errorMessage = '${S.of(context).error}: ${e.message}';
      }

      if (mounted) {
        CustomSnackBar.showError(context, errorMessage);
      }
    } catch (e) {
      if (mounted) {
        CustomSnackBar.showError(
          context,
          '${S.of(context).error}: $e',
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(S.of(context).change_password),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Info Card
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.3),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      SolarIconsOutline.infoCircle,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        S.of(context).password_change_info,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context).colorScheme.primary,
                            ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              // Current Password Field
              CustomTextField(
                controller: _currentPasswordController,
                label: S.of(context).current_password,
                hint: S.of(context).enter_current_password,
                prefixIcon: SolarIconsOutline.lockPassword,
                isPassword: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return S.of(context).please_enter_current_password;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // New Password Field
              CustomTextField(
                controller: _newPasswordController,
                label: S.of(context).new_password,
                hint: S.of(context).enter_new_password,
                prefixIcon: SolarIconsOutline.lockPassword,
                isPassword: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return S.of(context).please_enter_new_password;
                  }
                  if (value.length < 6) {
                    return S.of(context).password_must_be_at_least_6_characters;
                  }
                  if (value == _currentPasswordController.text) {
                    return S.of(context).new_password_same_as_current;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // Confirm Password Field
              CustomTextField(
                controller: _confirmPasswordController,
                label: S.of(context).confirm_new_password,
                hint: S.of(context).enter_confirm_password,
                prefixIcon: SolarIconsOutline.lockPassword,
                isPassword: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return S.of(context).please_confirm_password;
                  }
                  if (value != _newPasswordController.text) {
                    return S.of(context).passwords_do_not_match;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 40),

              // Change Password Button
              ElevatedButton(
                onPressed: _isLoading ? null : _changePassword,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: _isLoading
                    ? SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : Text(
                        S.of(context).change_password,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
