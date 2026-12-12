import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../core/text_styles.dart';

/// Cream eight-pointed star badge with the surah number.
class StarBadge extends StatelessWidget {
  const StarBadge({super.key, required this.size, required this.number});

  final double size;
  final int number;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(size: Size.square(size), painter: _StarBadgePainter()),
          Text(
            '$number',
            style: poppins(
              size: size * 0.42,
              weight: FontWeight.w600,
              color: AppColors.ink,
              height: 1,
            ),
          ),
        ],
      ),
    );
  }
}

class _StarBadgePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final outer = size.width / 2;
    final body = _starPath(center, outer, outer * 0.58, 8, -math.pi / 2);

    canvas.drawPath(body, Paint()..color = AppColors.white);
    canvas.drawPath(
      body,
      Paint()
        ..color = AppColors.ink.withValues(alpha: 0.14)
        ..style = PaintingStyle.stroke
        ..strokeWidth = size.width * 0.018,
    );
  }

  Path _starPath(
    Offset center,
    double outer,
    double inner,
    int points,
    double rotation,
  ) {
    final path = Path();
    for (var i = 0; i < points * 2; i++) {
      final radius = i.isEven ? outer : inner;
      final angle = rotation + (math.pi * i) / points;
      final point = center + Offset(math.cos(angle), math.sin(angle)) * radius;
      if (i == 0) {
        path.moveTo(point.dx, point.dy);
      } else {
        path.lineTo(point.dx, point.dy);
      }
    }
    path.close();
    return path;
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
