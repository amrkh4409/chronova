import 'package:chronova/core/themes/colors.dart';
import 'package:flutter/material.dart';

class CustomAuthPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 100); // البلور

    // أول دايرة - فوق يمين
    canvas.drawCircle(
      Offset(size.width * 0, size.height * 0.01),
      50, // حجم الدايرة الأساسي
      paint..color = AppColors.primary,
    );

    // تاني دايرة - تحت شمال
    canvas.drawCircle(
      Offset(size.width * 0.9, size.height * 0.01),
      50,
      paint..color = AppColors.primary,
    );
    


  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
