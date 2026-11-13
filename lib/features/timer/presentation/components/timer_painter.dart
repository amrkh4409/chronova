import 'package:chronova/core/themes/colors.dart';
import 'package:flutter/material.dart';

class TimerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 50); // البلور

    // أول دايرة - فوق يمين
    canvas.drawRect(
      Rect.fromLTWH(0, 50, size.width/10, 200),
      paint..color = AppColors.secondary.withValues(alpha: 0.4),
    );
    canvas.drawRect(
      Rect.fromLTWH(size.width - size.width/10, 50, size.width/10, 200),
      paint..color = AppColors.primary.withValues(alpha: 0.4),
    );
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
