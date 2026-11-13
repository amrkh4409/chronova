import 'package:chronova/core/components/custom_text_field.dart';
import 'package:chronova/core/services/supabase/supabase_user_service.dart';
import 'package:chronova/core/utils/custom_snackbar.dart';
import 'package:chronova/core/utils/profile_picture_helper.dart';
import 'package:chronova/features/authentication/domain/entities/auth_user_entity.dart';
import 'package:chronova/features/settings/presentation/components/custom_settings_appbar.dart';
import 'package:chronova/generated/l10n.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';

class EditProfileScreen extends StatefulWidget {
  final AuthUserEntity user;

  const EditProfileScreen({
    super.key,
    required this.user,
  });

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _fullNameController.text = widget.user.fullName;
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    super.dispose();
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _isLoading = true);

    try {
      final newName = _fullNameController.text.trim();
      
      // Update display name in Firebase
      final currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser != null) {
        await currentUser.updateDisplayName(newName);
        await currentUser.reload();
      }

      // Update in Supabase
      await SupabaseUserService.updateUserData(
        widget.user.uid,
        {
          'full_name': newName,
          'display_name': newName,
        },
      );
        
      if (mounted) {
        CustomSnackBar.showSuccess(
          context,
          S.of(context).profile_updated_successfully,
        );
        
        // Return true to indicate profile was updated
        Navigator.pop(context, true);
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
      appBar: CustomSettingsAppBar(
        title: S.of(context).edit_profile,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [

              const SizedBox(height: 30),

              // Full Name Field
              CustomTextField(
                controller: _fullNameController,
                label: S.of(context).full_name,
                hint: S.of(context).enter_full_name,
                prefixIcon: SolarIconsOutline.user,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return S.of(context).please_enter_full_name;
                  }
                  if (value.trim().length < 2) {
                    return S.of(context).name_too_short;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // Email Field (Read-only)
              CustomTextField(
                initialValue: widget.user.email,
                label: S.of(context).email,
                hint: widget.user.email,
                prefixIcon: SolarIconsOutline.letter,
                enabled: false,
                readOnly: true,
              ),
              const SizedBox(height: 10),
              Text(
                S.of(context).email_cannot_be_changed,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
                      fontStyle: FontStyle.italic,
                    ),
              ),
              const SizedBox(height: 40),

              // Save Button
              ElevatedButton(
                onPressed: _isLoading ? null : _saveProfile,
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
                        S.of(context).save_changes,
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
