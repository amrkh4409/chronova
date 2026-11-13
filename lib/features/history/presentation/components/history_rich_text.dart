import 'package:chronova/core/themes/colors.dart';
import 'package:flutter/material.dart';

class HistoryRichText extends StatelessWidget {
  final String text;
  final String span;
  final Color? spanColor;
  final String label;
  const HistoryRichText({
    super.key,
    required this.text,
    required this.span,
    this.spanColor = AppColors.primary,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: text,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  fontSize: 24,
                  height: 1,
                ),
              ),
              TextSpan(
                text: " / $span",
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: spanColor,
                  height: 1,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 5),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(height: 1),
        ),
      ],
    );
  }
}
