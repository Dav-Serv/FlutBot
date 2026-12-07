import 'package:flutter/material.dart';

import '../config/app_config.dart';

class DotBackground extends StatelessWidget {
  final Widget child;
  const DotBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _DotPainter(), child: child);
  }
}

class _DotPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = AppColors.dot;
    const gap = 14.0;
    for (double y = 6; y < size.height; y += gap) {
      for (double x = 6; x < size.width; x += gap) {
        canvas.drawCircle(Offset(x, y), 1, p);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
