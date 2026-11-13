import 'package:chronova/core/functions/functions.dart';
import 'package:chronova/core/services/v1/local_storage_service.dart';
import 'package:chronova/features/on_boarding/domain/models/on_boarding_data.dart';
import 'package:chronova/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'dart:math' as math;

class SemiCircleProgress extends StatelessWidget {
  final double progress; // من 0 إلى 1
  final Duration time;
  final Duration targetTime;

  const SemiCircleProgress({
    super.key,
    required this.progress,
    required this.time,
    required this.targetTime,
  });

  String timerFormatDuration(Duration d) {
    final hours = d.inHours;
    final minutes = d.inMinutes.remainder(60);
    final seconds = d.inSeconds.remainder(60);
    return "${hours.toString().padLeft(2, '0')}:"
        "${minutes.toString().padLeft(2, '0')}:"
        "${seconds.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return SizedBox(
      width: 250,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          CustomPaint(
            size: const Size(250, 120),
            painter: _SemiCirclePainter(
              progress,
              backgroundColor: theme.colorScheme.onPrimary,
              progressColor: theme.colorScheme.primary,
              isRtl: isRtl,
            ),
          ),

          // النصوص تحت شوية زي الصورة
          Positioned(
            top: 70, // 👈 دي اللي بتحرك النص لتحت أو فوق
            child: IntrinsicWidth(
              // 👈 دي بتخلي العرض على قد المحتوى (الرقم)
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment:
                    CrossAxisAlignment.stretch, // يتوسطوا فوق بعض
                children: [
                  Text(
                    S.of(context).timer_screen_timer_title,
                    style: theme.textTheme.titleSmall,
                  ),
                  const SizedBox(height: 5),
                  Text(
                    timerFormatDuration(time),
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                      fontSize: 40,
                      height: 0.75,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    mainAxisSize:
                        MainAxisSize.min, // 👈 كمان الصف عرضه على قد محتواه
                    children: [
                      Text(
                        S.of(context).timer_screen_timer_target_label,
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: theme.textTheme.labelMedium?.color?.withAlpha(
                            130,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        formatDuration(targetTime),
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: theme.textTheme.labelMedium?.color?.withAlpha(
                            130,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SemiCirclePainter extends CustomPainter {
  final double progress;
  final Color backgroundColor;
  final Color progressColor;
  final bool isRtl;

  _SemiCirclePainter(
    this.progress, {
    required this.backgroundColor,
    required this.progressColor,
    required this.isRtl,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height);
    final radius = size.width / 2.2;

    if (isRtl) {
      canvas.translate(size.width, 0);
      canvas.scale(-1, 1);
    }

    final startAngle = math.pi;
    final sweepAngle = math.pi * progress;

    final backgroundPaint = Paint()
      ..color = backgroundColor
      ..strokeWidth = 5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final progressPaint = Paint()
      ..color = progressColor
      ..strokeWidth = 5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    // الخلفية
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      math.pi,
      false,
      backgroundPaint,
    );

    // التقدم
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      startAngle,
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
