import 'package:flutter/material.dart';

class CustomSwitchTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const CustomSwitchTile({
    super.key,
    required this.title,
    this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  SwitchListTile build(BuildContext context) {
    return SwitchListTile(
      value: value,
      onChanged: onChanged,

      // ⬇ نفس التخصيصات التي كتبتها بالظبط
      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),

      tileColor: Theme.of(context).colorScheme.surface,

      activeThumbColor: Theme.of(context).colorScheme.primary,
      activeTrackColor: Theme.of(
        context,
      ).colorScheme.primary.withValues(alpha: 0.1),

      inactiveThumbColor: Theme.of(context).textTheme.bodyMedium?.color,
      inactiveTrackColor: Theme.of(context).scaffoldBackgroundColor,

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),

      trackOutlineColor: WidgetStateProperty.resolveWith((states) {
        return Colors.transparent;
      }),

      title: Text(
        title,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.w600,
          height: 2,
        ),
      ),

      subtitle: subtitle != null
          ? Text(subtitle!, style: Theme.of(context).textTheme.bodyMedium)
          : null,
    );
  }
}
