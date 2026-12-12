import 'package:flutter/material.dart';

import '../core/app_colors.dart';

/// Full screen photograph with a cinematic dark fade, used by the tabs.
class PhotoBackdrop extends StatelessWidget {
  const PhotoBackdrop({
    super.key,
    required this.image,
    required this.child,
    this.dim = 0.45,
    this.alignment = Alignment.topCenter,
  });

  final String image;
  final Widget child;
  final double dim;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(image, fit: BoxFit.cover, alignment: alignment),
        ColoredBox(color: Colors.black.withValues(alpha: dim)),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                const Color(0xCC121110),
                Colors.transparent,
                AppColors.background.withValues(alpha: 0.85),
                AppColors.background,
              ],
              stops: const [0, 0.32, 0.72, 1],
            ),
          ),
        ),
        child,
      ],
    );
  }
}
