import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../core/app_assets.dart';
import '../core/app_colors.dart';
import '../core/responsive.dart';
import '../core/text_styles.dart';
import '../widgets/islami_logo.dart';
import '../widgets/photo_backdrop.dart';

class SebhaScreen extends StatelessWidget {
  const SebhaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.paddingOf(context).top;

    return PhotoBackdrop(
      image: AppAssets.sebhaBg,
      dim: 0.52,
      child: Column(
        children: [
          SizedBox(height: topPadding + context.dp(4)),
          const IslamiLogo(),
          SizedBox(height: context.dp(20)),
          Text(
            'سَبِّحِ اسْمَ رَبِّكَ الْأَعْلَىٰ',
            textDirection: TextDirection.rtl,
            style: amiri(
              size: context.dp(28),
              weight: FontWeight.w700,
              color: AppColors.white,
              height: 1.4,
              shadows: [
                Shadow(
                  color: Colors.black.withValues(alpha: 0.5),
                  blurRadius: context.dp(12),
                  offset: Offset(0, context.dp(3)),
                ),
              ],
            ),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final diameter = math.min(
                  constraints.maxWidth * 0.86,
                  constraints.maxHeight * 0.72,
                );
                return Center(child: _SebhaRing(diameter: diameter));
              },
            ),
          ),
          SizedBox(height: context.dp(8)),
        ],
      ),
    );
  }
}

class _SebhaRing extends StatelessWidget {
  const _SebhaRing({required this.diameter});

  final double diameter;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: diameter,
      height: diameter,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: Size.square(diameter),
            painter: _SebhaRingPainter(),
          ),
          Positioned(
            top: -diameter * 0.18,
            left: diameter * 0.55,
            child: Opacity(
              opacity: 0.95,
              child: ShaderMask(
                blendMode: BlendMode.srcIn,
                shaderCallback: (rect) => const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.goldLight,
                    AppColors.gold,
                    AppColors.goldDeep,
                  ],
                ).createShader(rect),
                child: Image.asset(
                  AppAssets.hand,
                  height: diameter * 0.28,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'سبحان الله',
                textDirection: TextDirection.rtl,
                style: amiri(
                  size: diameter * 0.115,
                  weight: FontWeight.w700,
                  color: AppColors.white,
                  height: 1.15,
                  shadows: [
                    Shadow(
                      color: Colors.black.withValues(alpha: 0.45),
                      blurRadius: diameter * 0.02,
                    ),
                  ],
                ),
              ),
              SizedBox(height: diameter * 0.015),
              Text(
                '30',
                style: amiri(
                  size: diameter * 0.09,
                  color: AppColors.white,
                  height: 1,
                  shadows: [
                    Shadow(
                      color: Colors.black.withValues(alpha: 0.5),
                      blurRadius: diameter * 0.025,
                      offset: Offset(0, diameter * 0.008),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SebhaRingPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const beadCount = 30;
    final center = size.center(Offset.zero);
    final beadRadius = size.width * 0.043;
    final ringRadius = size.width / 2 - beadRadius - size.width * 0.018;

    for (var i = 0; i < beadCount; i++) {
      final angle = -math.pi / 2 + (2 * math.pi * i) / beadCount;
      final position =
          center + Offset(math.cos(angle), math.sin(angle)) * ringRadius;

      canvas.drawCircle(
        position.translate(0, beadRadius * 0.35),
        beadRadius,
        Paint()
          ..color = Colors.black.withValues(alpha: 0.3)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, beadRadius * 0.4),
      );

      final beadRect = Rect.fromCircle(center: position, radius: beadRadius);
      final beadPaint = Paint()
        ..shader = const RadialGradient(
          center: Alignment(-0.4, -0.45),
          colors: [AppColors.goldLight, AppColors.gold, AppColors.goldDeep],
          stops: [0, 0.55, 1],
        ).createShader(beadRect);
      canvas.drawCircle(position, beadRadius, beadPaint);

      canvas.drawCircle(
        position + Offset(-beadRadius * 0.35, -beadRadius * 0.4),
        beadRadius * 0.26,
        Paint()
          ..color = Colors.white.withValues(alpha: 0.5)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, beadRadius * 0.18),
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
