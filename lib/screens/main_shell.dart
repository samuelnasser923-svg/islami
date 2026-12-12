import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../core/app_tab.dart';
import '../widgets/islami_bottom_nav.dart';
import 'hadith_screen.dart';
import 'quran_screen.dart';
import 'radio_screen.dart';
import 'sebha_screen.dart';
import 'time_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  static const _screens = <Widget>[
    QuranScreen(),
    HadithScreen(),
    SebhaScreen(),
    RadioScreen(),
    TimeScreen(),
  ];

  var _selected = AppTab.quran;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: IndexedStack(
        index: AppTab.values.indexOf(_selected),
        children: _screens,
      ),
      bottomNavigationBar: IslamiBottomNav(
        current: _selected,
        onChanged: (tab) => setState(() => _selected = tab),
      ),
    );
  }
}
