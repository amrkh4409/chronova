import 'package:chronova/core/functions/functions.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TimeWithIcon extends StatelessWidget {
  final Icon? icon;
  final Color? iconBorderColor;
  final String label;
  final dynamic time;
  const TimeWithIcon({
    super.key,
    this.icon,
    this.iconBorderColor = Colors.transparent,
    required this.label,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    Map<String, String> splitTime(DateTime time) {
      final format = DateFormat.jm(
        Localizations.localeOf(context).toLanguageTag(),
      );
      String formatted = format.format(time);

      // 🧩 نحول الأرقام العربية إلى إنجليزية
      formatted = formatted.replaceAllMapped(RegExp(r'[٠-٩]'), (match) {
        const arabicDigits = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
        return arabicDigits.indexOf(match.group(0)!).toString();
      });

      final parts = formatted.split(' ');

      if (parts.length == 2) {
        if (Localizations.localeOf(context).toLanguageTag() == 'ar') {
          if (parts[1] == 'AM') {
            parts[1] = 'ص';
          } else if (parts[1] == 'PM') {
            parts[1] = 'م';
          }
        }
        return {'time': parts[0], 'period': parts[1]};
      }

      return {'time': formatted, 'period': ''};
    }

    dynamic split;

    if (time is DateTime) {
      split = splitTime(time);
    } else if (time is Duration) {
      split = formatDuration(time);
    } else {
      split = '00:00';
    }

    return Row(
      children: [
        if (icon != null)
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                width: 1,
                color: iconBorderColor ?? Colors.transparent,
              ),
            ),
            child: icon,
          ),
        SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RichText(
              text: TextSpan(
                children: [
                  if (time is Duration)
                    TextSpan(
                      text: split,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                        height: 1,
                      ),
                    )
                  else if (time is DateTime) ...[
                    TextSpan(
                      text: split['time'],
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                        height: 1,
                      ),
                    ),
                    TextSpan(
                      text: " .${split['period']}",
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                        height: 1,
                      ),
                    ),
                  ] else
                    TextSpan(
                      text: split,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                        height: 1,
                      ),
                    ),
                ],
              ),
            ),

            Text(label, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ],
    );
  }
}
