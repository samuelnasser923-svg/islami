import 'package:flutter/material.dart';

import 'app_colors.dart';

TextStyle poppins({
  required double size,
  FontWeight weight = FontWeight.w400,
  Color color = AppColors.creamText,
  double? height,
  double? letterSpacing,
}) {
  return TextStyle(
    fontFamily: 'Poppins',
    fontSize: size,
    fontWeight: weight,
    color: color,
    height: height,
    letterSpacing: letterSpacing,
  );
}

TextStyle amiri({
  required double size,
  FontWeight weight = FontWeight.w400,
  Color color = AppColors.ink,
  double? height,
  List<Shadow>? shadows,
}) {
  return TextStyle(
    fontFamily: 'Amiri',
    fontSize: size,
    fontWeight: weight,
    color: color,
    height: height,
    shadows: shadows,
  );
}

TextStyle lalezar({
  required double size,
  Color color = AppColors.gold,
  double? height,
  List<Shadow>? shadows,
}) {
  return TextStyle(
    fontFamily: 'Lalezar',
    fontSize: size,
    color: color,
    height: height,
    shadows: shadows,
  );
}
