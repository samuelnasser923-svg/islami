import 'package:flutter/material.dart';

import '../core/app_assets.dart';
import '../core/app_colors.dart';
import '../core/responsive.dart';
import '../core/text_styles.dart';

/// The "Islami" wordmark sitting on top of the mosque skyline line art.
class IslamiLogo extends StatelessWidget {
  const IslamiLogo({
    super.key,
    this.width = 270,
    this.skylineOpacity = 0.55,
    this.showSkyline = true,
  });

  final double width;
  final double skylineOpacity;
  final bool showSkyline;

  @override
  Widget build(BuildContext context) {
    final w = context.dp(width);
    final skylineHeight = showSkyline ? w * 302 / 459 : 0.0;
    final textSize = context.dp(64);

    return SizedBox(
      width: w,
      height: skylineHeight + textSize * 0.5,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          if (showSkyline)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Opacity(
                opacity: skylineOpacity,
                child: Image.asset(
                  AppAssets.skyline,
                  width: w,
                  fit: BoxFit.fitWidth,
                ),
              ),
            ),
          Text(
            'Islami',
            textHeightBehavior: const TextHeightBehavior(
              applyHeightToFirstAscent: false,
              applyHeightToLastDescent: false,
            ),
            style: lalezar(
              size: textSize,
              color: AppColors.gold,
              height: 1,
              shadows: [
                Shadow(
                  color: Colors.black.withValues(alpha: 0.35),
                  blurRadius: context.dp(10),
                  offset: Offset(0, context.dp(3)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
