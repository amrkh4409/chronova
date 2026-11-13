import 'package:chronova/core/themes/colors.dart';
import 'package:flutter/material.dart';

class GetStartedPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 100); // البلور

    // أول دايرة - فوق يمين
    canvas.drawRect(
      Rect.fromLTWH(0, 0, 245, 400),
      paint..color = AppColors.secondary.withValues(alpha: 0.2),
    );
    canvas.drawRect(
      Rect.fromLTWH(150, 0, 250, 400),
      paint..color = AppColors.primary.withValues(alpha: 0.2),
    );
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
