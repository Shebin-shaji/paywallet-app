import 'package:flutter/material.dart';
import 'package:paywallet_app/core/theme/app_colors.dart';

class WavePainter extends CustomPainter {
  const WavePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = AppColors.wave;

    final path = Path()
      ..moveTo(0, 45)
      ..cubicTo(
        size.width * .28,
        -5,
        size.width * .55,
        100,
        size.width * .78,
        35,
      )
      ..cubicTo(size.width * .9, 5, size.width, 0, size.width, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
