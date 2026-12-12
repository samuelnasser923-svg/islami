import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../core/app_assets.dart';
import '../core/app_colors.dart';
import '../core/responsive.dart';
import '../core/text_styles.dart';
import '../data/app_data.dart';
import '../widgets/islami_logo.dart';
import '../widgets/photo_backdrop.dart';

class RadioScreen extends StatelessWidget {
  const RadioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.paddingOf(context).top;

    return PhotoBackdrop(
      image: AppAssets.kaabaBg,
      dim: 0.55,
      child: Column(
        children: [
          SizedBox(height: topPadding + context.dp(4)),
          const IslamiLogo(),
          SizedBox(height: context.dp(8)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: context.dp(20)),
            child: Row(
              children: [
                const Expanded(
                  child: _SegmentPill(label: 'Radio', active: true),
                ),
                SizedBox(width: context.dp(14)),
                const Expanded(
                  child: _SegmentPill(label: 'Reciters', active: false),
                ),
              ],
            ),
          ),
          SizedBox(height: context.dp(16)),
          Expanded(
            child: ListView.separated(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.fromLTRB(
                context.dp(20),
                context.dp(2),
                context.dp(20),
                context.dp(16),
              ),
              itemCount: AppData.radioStations.length,
              separatorBuilder: (_, _) => SizedBox(height: context.dp(12)),
              itemBuilder: (context, index) {
                return _RadioCard(
                  title: AppData.radioStations[index].name,
                  isPlaying: index == 1,
                  muted: index == 1,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _SegmentPill extends StatelessWidget {
  const _SegmentPill({required this.label, required this.active});

  final String label;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: context.dp(42),
      decoration: BoxDecoration(
        color: active ? AppColors.gold : AppColors.tabInactive,
        borderRadius: BorderRadius.circular(context.dp(13)),
        border: Border.all(
          color: active
              ? Colors.transparent
              : AppColors.creamText.withValues(alpha: 0.05),
        ),
      ),
      child: Center(
        child: Text(
          label,
          style: poppins(
            size: context.dp(14),
            weight: FontWeight.w500,
            color: active ? AppColors.ink : AppColors.softWhite,
          ),
        ),
      ),
    );
  }
}

class _RadioCard extends StatelessWidget {
  const _RadioCard({
    required this.title,
    required this.isPlaying,
    required this.muted,
  });

  final String title;
  final bool isPlaying;
  final bool muted;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: context.dp(130),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.gold,
        borderRadius: BorderRadius.circular(context.dp(18)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.24),
            blurRadius: context.dp(16),
            offset: Offset(0, context.dp(7)),
          ),
        ],
      ),
      child: Stack(
        children: [
          if (isPlaying)
            Positioned(
              left: context.dp(14),
              right: context.dp(14),
              bottom: context.dp(4),
              height: context.dp(58),
              child: CustomPaint(painter: _WaveformPainter()),
            )
          else
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: context.dp(62),
              child: Opacity(
                opacity: 0.85,
                child: ColorFiltered(
                  colorFilter: ColorFilter.mode(
                    AppColors.bronze,
                    BlendMode.srcIn,
                  ),
                  child: Image.asset(
                    AppAssets.skylineSolid,
                    fit: BoxFit.cover,
                    alignment: Alignment.bottomCenter,
                  ),
                ),
              ),
            ),
          Positioned(
            top: context.dp(15),
            left: context.dp(18),
            right: context.dp(18),
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: poppins(
                size: context.dp(16.5),
                weight: FontWeight.w600,
                color: AppColors.ink,
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: context.dp(13),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                  size: context.dp(33),
                  color: AppColors.ink,
                ),
                SizedBox(width: context.dp(26)),
                Icon(
                  isPlaying && muted
                      ? Icons.volume_off_rounded
                      : Icons.volume_up_rounded,
                  size: context.dp(21),
                  color: AppColors.ink,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _WaveformPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const barCount = 42;
    final step = size.width / barCount;
    final barWidth = math.max(1.6, step * 0.34);
    final paint = Paint()
      ..color = AppColors.bronze.withValues(alpha: 0.7)
      ..strokeCap = StrokeCap.round
      ..strokeWidth = barWidth;

    for (var i = 0; i < barCount; i++) {
      final wave =
          0.22 +
          0.48 * (0.5 + 0.5 * math.sin(i * 0.62)) +
          0.3 * (0.5 + 0.5 * math.cos(i * 0.21 + 1.2));
      final height = size.height * wave.clamp(0.16, 0.95);
      final x = step * i + step / 2;
      canvas.drawLine(
        Offset(x, size.height - height),
        Offset(x, size.height),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
