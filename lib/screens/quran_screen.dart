import 'package:flutter/material.dart';

import '../core/app_assets.dart';
import '../core/app_colors.dart';
import '../core/responsive.dart';
import '../core/text_styles.dart';
import '../data/app_data.dart';
import '../widgets/glyphs.dart';
import '../widgets/islami_logo.dart';
import '../widgets/star_badge.dart';

class QuranScreen extends StatelessWidget {
  const QuranScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.paddingOf(context).top;

    return ColoredBox(
      color: AppColors.background,
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(child: _Header(topPadding: topPadding)),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) =>
                  _SurahRow(surah: AppData.surahs[index], number: index + 1),
              childCount: AppData.surahs.length,
            ),
          ),
          SliverToBoxAdapter(child: SizedBox(height: context.dp(18))),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.topPadding});

  final double topPadding;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset(
            AppAssets.homeBg,
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
          ),
        ),
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  const Color(0xB3121110),
                  const Color(0x33191817),
                  AppColors.background.withValues(alpha: 0.92),
                  AppColors.background,
                ],
                stops: const [0, 0.32, 0.8, 1],
              ),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(top: topPadding + context.dp(3)),
          child: Column(
            children: [
              const IslamiLogo(),
              SizedBox(height: context.dp(6)),
              const _SearchBar(),
              SizedBox(height: context.dp(22)),
              const _SectionTitle('Most Recently'),
              SizedBox(height: context.dp(12)),
              SizedBox(
                height: context.dp(168),
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.symmetric(horizontal: context.dp(20)),
                  itemCount: AppData.recentSurahs.length,
                  separatorBuilder: (_, _) => SizedBox(width: context.dp(13)),
                  itemBuilder: (context, index) =>
                      _RecentSurahCard(surah: AppData.recentSurahs[index]),
                ),
              ),
              SizedBox(height: context.dp(22)),
              const _SectionTitle('Suras List'),
              SizedBox(height: context.dp(4)),
            ],
          ),
        ),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: context.dp(20)),
        child: Text(
          title,
          style: poppins(
            size: context.dp(17),
            weight: FontWeight.w600,
            color: AppColors.creamText,
          ),
        ),
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: context.dp(46),
      margin: EdgeInsets.symmetric(horizontal: context.dp(20)),
      padding: EdgeInsets.symmetric(horizontal: context.dp(13)),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.32),
        borderRadius: BorderRadius.circular(context.dp(14)),
        border: Border.all(
          color: AppColors.gold.withValues(alpha: 0.85),
          width: context.dp(1),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: context.dp(12),
            offset: Offset(0, context.dp(4)),
          ),
        ],
      ),
      child: Row(
        children: [
          QuranSearchGlyph(size: context.dp(23)),
          SizedBox(width: context.dp(10)),
          Text(
            'Sura Name',
            style: poppins(
              size: context.dp(13.5),
              color: AppColors.creamText.withValues(alpha: 0.85),
            ),
          ),
        ],
      ),
    );
  }
}

class _RecentSurahCard extends StatelessWidget {
  const _RecentSurahCard({required this.surah});

  final Surah surah;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.dp(282),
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
          Positioned(
            right: -context.dp(8),
            bottom: -context.dp(4),
            width: context.dp(188),
            child: Opacity(
              opacity: 0.92,
              child: Image.asset(AppAssets.quranArt, fit: BoxFit.contain),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(
              context.dp(16),
              context.dp(14),
              context.dp(16),
              context.dp(13),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  surah.name,
                  style: poppins(
                    size: context.dp(19),
                    weight: FontWeight.w600,
                    color: AppColors.ink,
                  ),
                ),
                SizedBox(height: context.dp(3)),
                Text(
                  surah.arabicName,
                  textDirection: TextDirection.rtl,
                  style: amiri(
                    size: context.dp(26),
                    weight: FontWeight.w700,
                    color: AppColors.ink,
                    height: 1.15,
                  ),
                ),
                const Spacer(),
                Text(
                  '${surah.verses} Verses',
                  style: poppins(
                    size: context.dp(12),
                    weight: FontWeight.w500,
                    color: AppColors.ink.withValues(alpha: 0.9),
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

class _SurahRow extends StatelessWidget {
  const _SurahRow({required this.surah, required this.number});

  final Surah surah;
  final int number;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.dp(20)),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: context.dp(12)),
            child: Row(
              children: [
                StarBadge(size: context.dp(40), number: number),
                SizedBox(width: context.dp(13)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        surah.name,
                        style: poppins(
                          size: context.dp(15.5),
                          weight: FontWeight.w600,
                          color: AppColors.creamText,
                        ),
                      ),
                      SizedBox(height: context.dp(1)),
                      Text(
                        '${surah.verses} Verses',
                        style: poppins(
                          size: context.dp(11),
                          color: AppColors.creamText.withValues(alpha: 0.58),
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  surah.arabicName,
                  textDirection: TextDirection.rtl,
                  style: amiri(
                    size: context.dp(20),
                    color: AppColors.creamText,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: context.dp(53)),
            child: Divider(
              height: 0.7,
              thickness: 0.7,
              color: AppColors.creamText.withValues(alpha: 0.16),
            ),
          ),
        ],
      ),
    );
  }
}
