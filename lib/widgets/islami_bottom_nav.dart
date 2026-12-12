import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../core/app_tab.dart';
import '../core/responsive.dart';
import 'glyphs.dart';

/// Cream tab bar with a dark pill behind the selected icon.
class IslamiBottomNav extends StatelessWidget {
  const IslamiBottomNav({
    super.key,
    required this.current,
    required this.onChanged,
  });

  final AppTab current;
  final ValueChanged<AppTab> onChanged;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Container(
      height: context.dp(70) + bottomInset,
      padding: EdgeInsets.only(bottom: bottomInset),
      decoration: BoxDecoration(
        color: AppColors.gold,
        border: Border(
          top: BorderSide(
            color: AppColors.ink.withValues(alpha: 0.15),
            width: 0.5,
          ),
        ),
      ),
      child: Row(
        children: [
          for (final tab in AppTab.values)
            Expanded(
              child: _NavItem(
                tab: tab,
                isActive: tab == current,
                onTap: () => onChanged(tab),
              ),
            ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.tab,
    required this.isActive,
    required this.onTap,
  });

  final AppTab tab;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Center(
        child: Container(
          width: context.dp(isActive ? 75 : 54),
          height: context.dp(52),
          decoration: isActive
              ? BoxDecoration(
                  color: AppColors.navActive,
                  borderRadius: BorderRadius.circular(context.dp(15)),
                  border: Border.all(
                    color: AppColors.goldLight.withValues(alpha: 0.22),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.22),
                      blurRadius: context.dp(10),
                      offset: Offset(0, context.dp(4)),
                    ),
                  ],
                )
              : null,
          child: Center(
            child: NavGlyph(
              tab: tab,
              color: isActive ? AppColors.creamText : AppColors.ink,
              size: context.dp(28),
            ),
          ),
        ),
      ),
    );
  }
}
