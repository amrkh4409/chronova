import 'package:chronova/core/themes/colors.dart';
import 'package:flutter/material.dart';

Future<T?> showCustomDialog<T>(
  BuildContext context, {
  required String title,
  required String message,
  required List<Widget> actions,
  bool barrierDismissible = true,
  Color barrierColor = Colors.black54,
  Color lightColor = AppColors.primary,
  Color? titleColor,
  double? imageOpacity,
  String? imagePath,
}) {
  return showGeneralDialog<T>(
    context: context,
    barrierDismissible: barrierDismissible,
    barrierLabel: '',
    barrierColor: barrierColor,
    pageBuilder: (context, anim, secondaryAnim) {
      return Center(
        child: Material(
          color: Colors.transparent,
          child: Container(
            constraints: const BoxConstraints(maxWidth: 350),
            clipBehavior: Clip.hardEdge,
            margin: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: .1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: CustomPaint(
              painter: DialogBackgroundPainter(color: lightColor),
              child: Padding(
                padding: EdgeInsets.only(
                  left: 20,
                  right: 20,
                  top: imagePath != null ? 25 : 30,
                  bottom: 20,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (imagePath != null) ...[
                      Opacity(
                        opacity: imageOpacity ?? 1,
                        child: Image.asset(imagePath, width: 100),
                      ),
                      const SizedBox(height: 20),
                    ],

                    Text(
                      title,
                      style: Theme.of(
                        context,
                      ).textTheme.headlineSmall?.copyWith(color: titleColor),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: imagePath != null ? 15 : 20),
                    Text(
                      message,
                      style: Theme.of(context).textTheme.bodyLarge,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: actions,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    },
    // 👇 هنا الأنيميشن المخصص
    transitionBuilder: (context, anim, secondaryAnim, child) {
      // ندمج بين Fade و Transform
      return FadeTransition(
        opacity: CurvedAnimation(parent: anim, curve: Curves.easeOut),
        child: Transform.scale(
          scale: Tween<double>(begin: 0.6, end: 1.0)
              .animate(CurvedAnimation(parent: anim, curve: Curves.easeOutBack))
              .value,
          child: child,
        ),
      );
    },

    // مدة الأنيميشن
    transitionDuration: const Duration(milliseconds: 300),
  );
}

class DialogBackgroundPainter extends CustomPainter {
  final Color color;

  DialogBackgroundPainter({this.color = AppColors.primary});

  @override
  void paint(Canvas canvas, Size size) {
    // ارسم الشكل البيضاوي (الظل)
    final ovalPaint = Paint()
      ..color = color.withValues(alpha: 0.3)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 40);

    final ovalRect = Rect.fromCenter(
      center: Offset(size.width / 2, 0),
      width: size.width * 0.9,
      height: 50,
    );
    final ovalRect2 = Rect.fromCenter(
      center: Offset(size.width / 2, 0),
      width: 50,
      height: size.height * 0.9,
    );

    canvas.drawOval(ovalRect, ovalPaint);

    canvas.drawOval(ovalRect2, ovalPaint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
