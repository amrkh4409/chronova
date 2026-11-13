import 'package:chronova/core/themes/colors.dart';
import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';

class AuthTextField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final TextInputType keyboardType;
  final bool isPassword;
  final String? Function(String?)? validator;
  final IconData? prefixIcon;
  final int maxLines;
  final bool readOnly;
  final ValueChanged<String>? onChanged;

  const AuthTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    this.keyboardType = TextInputType.text,
    this.isPassword = false,
    this.validator,
    this.prefixIcon,
    this.maxLines = 1,
    this.readOnly = false,
    this.onChanged,
  });

  @override
  State<AuthTextField> createState() => _AuthTextFieldState();
}

class _AuthTextFieldState extends State<AuthTextField> {
  final FocusNode _focusNode = FocusNode();
  bool _isFocused = false;
  bool _obscureText = true;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() => _isFocused = _focusNode.hasFocus);
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Color backgroundColor = widget.readOnly
        ? Theme.of(context).colorScheme.onPrimary
        : Theme.of(context).colorScheme.surface;

    final Color borderColor = _errorText != null
        ? Colors.red
        : _isFocused
            ? Theme.of(context).colorScheme.primary
            : Theme.of(context).colorScheme.primary.withValues(alpha: 0.2);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: Theme.of(context).textTheme.labelLarge,
        ),
        const SizedBox(height: 8),
        AnimatedContainer(
          duration: const Duration(milliseconds: 550),
          curve: Curves.easeInOut,
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: borderColor, width: 1),
          ),
          child: TextFormField(
            controller: widget.controller,
            onChanged: (value) {
              // Clear error when user starts typing
              if (_errorText != null) {
                setState(() {
                  _errorText = null;
                });
              }
              widget.onChanged?.call(value);
            },
            keyboardType: widget.keyboardType,
            obscureText: widget.isPassword ? _obscureText : false,
            readOnly: widget.readOnly,
            maxLines: widget.isPassword ? 1 : widget.maxLines,
            validator: (value) {
              final error = widget.validator?.call(value);
              // Update error state but return null to prevent TextFormField from adding space
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (mounted) {
                  setState(() {
                    _errorText = error;
                  });
                }
              });
              return null; // Always return null to prevent internal error display
            },
            cursorWidth: 1.2,
            cursorOpacityAnimates: true,
            cursorRadius: const Radius.circular(10),
            style: Theme.of(context).textTheme.bodyMedium,
            focusNode: _focusNode,
            cursorColor: Theme.of(context).colorScheme.primary,
            textAlignVertical: widget.isPassword
                ? TextAlignVertical.center
                : TextAlignVertical.top,
            decoration: InputDecoration(
              prefixIcon: widget.prefixIcon != null
                  ? Icon(widget.prefixIcon, color: AppColors.primary, size: 20)
                  : null,
              hintText: widget.hint,
              hintFadeDuration: const Duration(milliseconds: 200),
              hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.color
                        ?.withValues(alpha: 0.5),
                  ),
              border: InputBorder.none,
              errorBorder: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              disabledBorder: InputBorder.none,
              focusedErrorBorder: InputBorder.none,
              errorStyle: const TextStyle(height: 0, fontSize: 0), // Hide default error
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 15,
                vertical: 14,
              ),
              suffixIcon: widget.isPassword
                  ? IconButton(
                      icon: Icon(
                        _obscureText
                            ? SolarIconsOutline.eyeClosed
                            : SolarIconsOutline.eye,
                        color: AppColors.primary,
                        size: 20,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscureText = !_obscureText;
                        });
                      },
                    )
                  : null,
            ),
          ),
        ),
        // Fixed height for error text - prevents layout shift
        ?_errorText != null
            ? Padding(
                padding: const EdgeInsets.only(top: 4, left: 4),
                child: Text(
                  _errorText!,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.red,
                      ),
                ),
              )
            : null,
      ],
    );
  }
}
