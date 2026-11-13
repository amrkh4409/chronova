import 'package:chronova/core/themes/colors.dart';
import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';

class CustomTextField extends StatefulWidget {
  final String hintText;
  final TextEditingController controller;
  final bool isPassword;
  final bool readOnly;
  final IconData? icon;
  final TextInputType keyboardType;
  final ValueChanged<String>? onChanged;

  const CustomTextField({
    super.key,
    required this.hintText,
    required this.controller,
    this.isPassword = false,
    this.icon,
    this.readOnly = false,
    this.keyboardType = TextInputType.text,
    this.onChanged,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  final FocusNode _focusNode = FocusNode();
  bool _isFocused = false;
  bool _obscureText = true;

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

    final Color borderColor = _isFocused
        ? Theme.of(context).colorScheme.primary
        : Colors.transparent;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 550),
      curve: Curves.easeInOut,
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: TextField(
        controller: widget.controller,
        onChanged: widget.onChanged,
        keyboardType: widget.keyboardType,
        obscureText: widget.isPassword ? _obscureText : false,
        readOnly: widget.readOnly,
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
          icon: widget.icon != null
              ? Icon(widget.icon, color: AppColors.primary, size: 20)
              : null,

          hintText: widget.hintText,
          hintFadeDuration: const Duration(milliseconds: 200),
          hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(
              context,
            ).textTheme.bodyMedium?.color?.withValues(alpha: 0.5),
          ),
          border: InputBorder.none,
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
                      _obscureText = !_obscureText; // يغير الحالة
                    });
                  },
                )
              : null,
        ),
      ),
    );
  }
}
