import 'package:flutter/material.dart';

import '../core/app_assets.dart';
import '../core/app_colors.dart';
import '../core/responsive.dart';
import '../core/text_styles.dart';
import '../data/app_data.dart';
import '../widgets/islami_logo.dart';
import '../widgets/photo_backdrop.dart';

class TimeScreen extends StatelessWidget {
  const TimeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.paddingOf(context).top;

    return PhotoBackdrop(
      image: AppAssets.mosqueBg,
      dim: 0.64,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.only(
          top: topPadding + context.dp(4),
          bottom: context.dp(18),
        ),
        child: Column(
          children: [
            const IslamiLogo(),
            SizedBox(height: context.dp(20)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: context.dp(20)),
              child: const _PrayerCard(),
            ),
            SizedBox(height: context.dp(26)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: context.dp(20)),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Azkar',
                  style: poppins(
                    size: context.dp(16),
                    weight: FontWeight.w600,
                    color: AppColors.creamText,
                  ),
                ),
              ),
            ),
            SizedBox(height: context.dp(14)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: context.dp(20)),
              child: Row(
                children: [
                  Expanded(child: _AzkarCard(azkar: AppData.azkarList[0])),
                  SizedBox(width: context.dp(12)),
                  Expanded(child: _AzkarCard(azkar: AppData.azkarList[1])),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PrayerCard extends StatelessWidget {
  const _PrayerCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        context.dp(17),
        context.dp(20),
        context.dp(17),
        context.dp(18),
      ),
      decoration: BoxDecoration(
        color: AppColors.gold,
        borderRadius: BorderRadius.circular(context.dp(24)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: context.dp(22),
            offset: Offset(0, context.dp(10)),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _DateColumn(
                  first: '16 Jul,',
                  second: '2024',
                  alignment: CrossAxisAlignment.start,
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    Text(
                      'Pray Time',
                      style: poppins(
                        size: context.dp(13.5),
                        weight: FontWeight.w600,
                        color: AppColors.ink,
                      ),
                    ),
                    Text(
                      'Tuesday',
                      style: poppins(
                        size: context.dp(13.5),
                        weight: FontWeight.w600,
                        color: AppColors.ink,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: _DateColumn(
                  first: '09 Muh,',
                  second: '1446',
                  alignment: CrossAxisAlignment.end,
                ),
              ),
            ],
          ),
          SizedBox(height: context.dp(16)),
          Row(
            children: [
              for (
                var index = 0;
                index < AppData.prayerTimes.length;
                index++
              ) ...[
                if (index > 0) SizedBox(width: context.dp(6)),
                Expanded(
                  child: Transform.translate(
                    offset: Offset(0, index == 2 ? -context.dp(5) : 0),
                    child: _PrayerPill(
                      time: AppData.prayerTimes[index],
                      selected: index == 2,
                    ),
                  ),
                ),
              ],
            ],
          ),
          SizedBox(height: context.dp(14)),
          SizedBox(
            height: context.dp(24),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Text(
                  'Next Pray - 02:32',
                  style: poppins(
                    size: context.dp(12.5),
                    weight: FontWeight.w500,
                    color: AppColors.ink,
                  ),
                ),
                const Align(
                  alignment: Alignment.centerRight,
                  child: Icon(
                    Icons.volume_off_rounded,
                    size: 16,
                    color: AppColors.ink,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DateColumn extends StatelessWidget {
  const _DateColumn({
    required this.first,
    required this.second,
    required this.alignment,
  });

  final String first;
  final String second;
  final CrossAxisAlignment alignment;

  @override
  Widget build(BuildContext context) {
    final style = poppins(
      size: context.dp(11.5),
      weight: FontWeight.w500,
      color: AppColors.ink,
      height: 1.45,
    );
    return Column(
      crossAxisAlignment: alignment,
      children: [
        Text(first, style: style),
        Text(second, style: style),
      ],
    );
  }
}

class _PrayerPill extends StatelessWidget {
  const _PrayerPill({required this.time, required this.selected});

  final PrayerTime time;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: context.dp(selected ? 102 : 94),
      decoration: BoxDecoration(
        color: selected ? AppColors.pillSelected : AppColors.pillDark,
        borderRadius: BorderRadius.circular(context.dp(selected ? 20 : 18)),
        border: selected
            ? Border.all(
                color: AppColors.goldDeep.withValues(alpha: 0.55),
                width: 0.8,
              )
            : null,
        boxShadow: selected
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.28),
                  blurRadius: context.dp(14),
                  offset: Offset(0, context.dp(6)),
                ),
              ]
            : null,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            time.name,
            style: poppins(
              size: context.dp(10),
              weight: FontWeight.w500,
              color: AppColors.gold.withValues(alpha: 0.8),
            ),
          ),
          SizedBox(height: context.dp(5)),
          Text(
            time.time,
            style: poppins(
              size: context.dp(selected ? 16.5 : 14.5),
              weight: FontWeight.w600,
              color: AppColors.creamText,
              height: 1,
            ),
          ),
          SizedBox(height: context.dp(2)),
          Text(
            time.period,
            style: poppins(
              size: context.dp(8),
              weight: FontWeight.w500,
              color: AppColors.gold.withValues(alpha: 0.72),
            ),
          ),
        ],
      ),
    );
  }
}

class _AzkarCard extends StatelessWidget {
  const _AzkarCard({required this.azkar});

  final Azkar azkar;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: context.dp(272),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(context.dp(18)),
        border: Border.all(
          color: AppColors.goldDeep.withValues(alpha: 0.5),
          width: 0.8,
        ),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF262019), Color(0xFF191612)],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.22),
            blurRadius: context.dp(14),
            offset: Offset(0, context.dp(6)),
          ),
        ],
      ),
      child: Column(
        children: [
          Expanded(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                context.dp(12),
                context.dp(18),
                context.dp(12),
                0,
              ),
              child: Image.asset(azkar.asset, fit: BoxFit.contain),
            ),
          ),
          SizedBox(height: context.dp(8)),
          Text(
            azkar.title,
            style: poppins(
              size: context.dp(12.5),
              weight: FontWeight.w500,
              color: AppColors.creamText,
            ),
          ),
          SizedBox(height: context.dp(16)),
        ],
      ),
    );
  }
}
