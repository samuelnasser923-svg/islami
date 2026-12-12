import 'package:flutter/widgets.dart';

/// The Figma frames are designed at 430 x 932 logical pixels.
/// Everything in the UI is scaled from that reference width.
extension DesignScale on BuildContext {
  double get uiScale {
    final width = MediaQuery.sizeOf(this).width;
    return (width / 430.0).clamp(0.78, 1.2).toDouble();
  }

  double dp(double value) => value * uiScale;
}
