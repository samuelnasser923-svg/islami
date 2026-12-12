import 'package:flutter/material.dart';

import '../core/app_assets.dart';
import '../core/app_colors.dart';
import '../core/responsive.dart';
import '../core/text_styles.dart';
import '../data/app_data.dart';
import '../widgets/islami_logo.dart';
import '../widgets/photo_backdrop.dart';

class HadithScreen extends StatefulWidget {
  const HadithScreen({super.key});

  @override
  State<HadithScreen> createState() => _HadithScreenState();
}

class _HadithScreenState extends State<HadithScreen> {
  // The carousel is static; 5001 % 3 == 0 keeps the first hadith centered
  // with a card peeking on both sides.
  final _controller = PageController(viewportFraction: 0.74, initialPage: 5001);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.paddingOf(context).top;

    return PhotoBackdrop(
      image: AppAssets.hadithBg,
      dim: 0.48,
      child: Column(
        children: [
          SizedBox(height: topPadding + context.dp(4)),
          SizedBox(
            height: context.dp(216),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned(
                  top: context.dp(22),
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Text(
                      'ISLAMI',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: context.dp(52),
                        fontWeight: FontWeight.w700,
                        letterSpacing: context.dp(3),
                        foreground: Paint()
                          ..style = PaintingStyle.stroke
                          ..strokeWidth = context.dp(1)
                          ..color = AppColors.gold.withValues(alpha: 0.1),
                      ),
                    ),
                  ),
                ),
                const IslamiLogo(),
              ],
            ),
          ),
          Expanded(
            child: PageView.builder(
              controller: _controller,
              padEnds: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 9999,
              itemBuilder: (context, index) {
                final hadith = AppData.hadiths[index % AppData.hadiths.length];
                return _HadithCard(hadith: hadith);
              },
            ),
          ),
          SizedBox(height: context.dp(14)),
        ],
      ),
    );
  }
}

class _HadithCard extends StatelessWidget {
  const _HadithCard({required this.hadith});

  final Hadith hadith;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.dp(6)),
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: AppColors.gold,
          borderRadius: BorderRadius.circular(context.dp(20)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: context.dp(22),
              offset: Offset(0, context.dp(10)),
            ),
          ],
        ),
        child: Stack(
          children: [
            Positioned(
              bottom: context.dp(64),
              left: 0,
              right: 0,
              child: Opacity(
                opacity: 0.07,
                child: Image.asset(
                  AppAssets.quranWatermark,
                  height: context.dp(230),
                  fit: BoxFit.contain,
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              height: context.dp(80),
              child: Opacity(
                opacity: 0.9,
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
            Positioned.fill(
              child: Padding(
                padding: EdgeInsets.all(context.dp(8)),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(context.dp(14)),
                    border: Border.all(
                      color: AppColors.hadithLine.withValues(alpha: 0.7),
                      width: context.dp(1),
                    ),
                  ),
                ),
              ),
            ),
            ..._cornerOrnaments(context, Alignment.topLeft, 0),
            ..._cornerOrnaments(context, Alignment.topRight, 1.5708),
            ..._cornerOrnaments(context, Alignment.bottomRight, 3.1416),
            ..._cornerOrnaments(context, Alignment.bottomLeft, 4.7124),
            Padding(
              padding: EdgeInsets.fromLTRB(
                context.dp(25),
                context.dp(27),
                context.dp(25),
                context.dp(86),
              ),
              child: Column(
                children: [
                  Text(
                    hadith.title,
                    textDirection: TextDirection.rtl,
                    style: amiri(
                      size: context.dp(22),
                      weight: FontWeight.w700,
                      color: AppColors.ink,
                    ),
                  ),
                  SizedBox(height: context.dp(10)),
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const ClampingScrollPhysics(),
                      child: Text(
                        hadith.body,
                        textDirection: TextDirection.rtl,
                        textAlign: TextAlign.center,
                        style: amiri(
                          size: context.dp(18.5),
                          color: AppColors.ink,
                          height: 1.8,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _cornerOrnaments(
    BuildContext context,
    Alignment alignment,
    double angle,
  ) {
    final size = context.dp(44);
    return [
      Align(
        alignment: alignment,
        child: Padding(
          padding: EdgeInsets.all(context.dp(11)),
          child: Transform.rotate(
            angle: angle,
            child: Opacity(
              opacity: 0.8,
              child: ColorFiltered(
                colorFilter: ColorFilter.mode(
                  AppColors.hadithLine,
                  BlendMode.srcIn,
                ),
                child: Image.asset(
                  AppAssets.corner,
                  width: size,
                  height: size,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ),
      ),
    ];
  }
}
