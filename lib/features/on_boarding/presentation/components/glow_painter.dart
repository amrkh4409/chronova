import 'package:chronova/core/themes/colors.dart';
import 'package:flutter/material.dart';

class GlowPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 200); // البلور

    // أول دايرة - فوق يمين
    canvas.drawCircle(
      Offset(size.width * 0, size.height * 0.1),
      100, // حجم الدايرة الأساسي
      paint..color = AppColors.primary,
    );

    // تاني دايرة - تحت شمال
    canvas.drawCircle(
      Offset(size.width * 0.4, size.height * 0.1),
      100,
      paint..color = AppColors.secondary,
    );
    
    // أول دايرة - فوق يمين
    canvas.drawCircle(
      Offset(size.width * 0.9, size.height * 0.8),
      100, // حجم الدايرة الأساسي
      paint..color = AppColors.primary ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 300),
    );

  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
