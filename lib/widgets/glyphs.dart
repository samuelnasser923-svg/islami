import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../core/app_tab.dart';

/// Custom glyphs that match the filled icons of the design.
class NavGlyph extends StatelessWidget {
  const NavGlyph({
    super.key,
    required this.tab,
    required this.color,
    required this.size,
  });

  final AppTab tab;
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _NavGlyphPainter(tab: tab, color: color),
      ),
    );
  }
}

class _NavGlyphPainter extends CustomPainter {
  _NavGlyphPainter({required this.tab, required this.color});

  final AppTab tab;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 24;
    final fill = Paint()..color = color;

    switch (tab) {
      case AppTab.quran:
        _paintQuranGlyph(canvas, size, color);
      case AppTab.hadith:
        _paintHadith(canvas, s, fill);
      case AppTab.sebha:
        _paintSebha(canvas, s, color);
      case AppTab.radio:
        _paintRadio(canvas, s, color);
      case AppTab.time:
        _paintTime(canvas, s, color);
    }
  }

  void _paintHadith(Canvas canvas, double s, Paint fill) {
    final left = Path()
      ..moveTo(3.2 * s, 6.6 * s)
      ..quadraticBezierTo(6.6 * s, 5.6 * s, 11.2 * s, 7.2 * s)
      ..lineTo(11.2 * s, 19.8 * s)
      ..quadraticBezierTo(6.6 * s, 18.2 * s, 3.2 * s, 19.2 * s)
      ..close();
    final right = Path()
      ..moveTo(20.8 * s, 6.6 * s)
      ..quadraticBezierTo(17.4 * s, 5.6 * s, 12.8 * s, 7.2 * s)
      ..lineTo(12.8 * s, 19.8 * s)
      ..quadraticBezierTo(17.4 * s, 18.2 * s, 20.8 * s, 19.2 * s)
      ..close();
    canvas.drawPath(left, fill);
    canvas.drawPath(right, fill);
  }

  void _paintSebha(Canvas canvas, double s, Color color) {
    final loop = Path()
      ..moveTo(7.2 * s, 5.4 * s)
      ..cubicTo(11.0 * s, 3.4 * s, 17.2 * s, 4.4 * s, 18.8 * s, 8.4 * s)
      ..cubicTo(20.4 * s, 12.4 * s, 16.8 * s, 15.8 * s, 12.6 * s, 15.4 * s)
      ..cubicTo(8.0 * s, 15.0 * s, 4.2 * s, 11.8 * s, 4.8 * s, 8.4 * s)
      ..cubicTo(5.0 * s, 6.8 * s, 5.8 * s, 5.9 * s, 7.2 * s, 5.4 * s)
      ..close();

    final dashPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5 * s
      ..strokeCap = StrokeCap.round;
    const dash = 0.9;
    const gap = 1.25;
    for (final metric in loop.computeMetrics()) {
      var distance = 0.0;
      while (distance < metric.length) {
        final end = math.min(distance + dash * s, metric.length);
        canvas.drawPath(metric.extractPath(distance, end), dashPaint);
        distance += (dash + gap) * s;
      }
    }

    final tail = Path()
      ..moveTo(16.2 * s, 14.4 * s)
      ..quadraticBezierTo(18.4 * s, 15.6 * s, 18.0 * s, 18.4 * s);
    canvas.drawPath(tail, dashPaint);
    canvas.drawCircle(
      Offset(18.0 * s, 19.3 * s),
      1.15 * s,
      Paint()..color = color,
    );
  }

  void _paintRadio(Canvas canvas, double s, Color color) {
    final body = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(3.2 * s, 8.2 * s, 17.6 * s, 10.8 * s),
          Radius.circular(2.4 * s),
        ),
      );
    final dial = Path()
      ..addOval(
        Rect.fromCircle(center: Offset(8.6 * s, 13.6 * s), radius: 3.1 * s),
      );
    final upperLine = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(14.2 * s, 11.2 * s, 4.0 * s, 1.2 * s),
          Radius.circular(0.6 * s),
        ),
      );
    final lowerLine = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(14.2 * s, 14.6 * s, 4.0 * s, 1.2 * s),
          Radius.circular(0.6 * s),
        ),
      );

    var cut = Path.combine(PathOperation.difference, body, dial);
    cut = Path.combine(PathOperation.difference, cut, upperLine);
    cut = Path.combine(PathOperation.difference, cut, lowerLine);
    canvas.drawPath(cut, Paint()..color = color);

    final antenna = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5 * s
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(16.4 * s, 8.2 * s),
      Offset(19.6 * s, 4.1 * s),
      antenna,
    );
  }

  void _paintTime(Canvas canvas, double s, Color color) {
    final frame = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(3.2 * s, 4.4 * s, 17.6 * s, 15.6 * s),
          Radius.circular(4 * s),
        ),
      );
    final bars = [
      Path()..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(7.6 * s, 13.0 * s, 2.0 * s, 5.2 * s),
          Radius.circular(1 * s),
        ),
      ),
      Path()..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(11.0 * s, 10.6 * s, 2.0 * s, 7.6 * s),
          Radius.circular(1 * s),
        ),
      ),
      Path()..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(14.4 * s, 12.0 * s, 2.0 * s, 6.2 * s),
          Radius.circular(1 * s),
        ),
      ),
    ];

    var cut = frame;
    for (final bar in bars) {
      cut = Path.combine(PathOperation.difference, cut, bar);
    }
    canvas.drawPath(cut, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _NavGlyphPainter oldDelegate) {
    return oldDelegate.tab != tab || oldDelegate.color != color;
  }
}

/// The filled Quran glyph used by the nav bar and the search field.
class QuranSearchGlyph extends StatelessWidget {
  const QuranSearchGlyph({
    super.key,
    this.size = 24,
    this.color = AppColors.gold,
  });

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _QuranSearchPainter(color: color)),
    );
  }
}

class _QuranSearchPainter extends CustomPainter {
  _QuranSearchPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    _paintQuranGlyph(canvas, size, color);
  }

  @override
  bool shouldRepaint(covariant _QuranSearchPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}

void _paintQuranGlyph(Canvas canvas, Size size, Color color) {
  final s = size.width / 24;

  final book = Path()
    ..addRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(4.6 * s, 2.8 * s, 14.8 * s, 18.4 * s),
        Radius.circular(2.4 * s),
      ),
    );
  final spine = Path()
    ..addRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(7.6 * s, 3.8 * s, 1.5 * s, 16.4 * s),
        Radius.circular(0.75 * s),
      ),
    );
  final crescentOuter = Path()
    ..addOval(
      Rect.fromCircle(center: Offset(14.3 * s, 10.7 * s), radius: 4.1 * s),
    );
  final crescentInner = Path()
    ..addOval(
      Rect.fromCircle(center: Offset(16.0 * s, 9.5 * s), radius: 3.5 * s),
    );
  final crescent = Path.combine(
    PathOperation.difference,
    crescentOuter,
    crescentInner,
  );
  final dot = Path()
    ..addOval(
      Rect.fromCircle(center: Offset(15.3 * s, 16.6 * s), radius: 1.35 * s),
    );

  var cut = Path.combine(PathOperation.difference, book, spine);
  cut = Path.combine(PathOperation.difference, cut, crescent);
  cut = Path.combine(PathOperation.difference, cut, dot);
  canvas.drawPath(cut, Paint()..color = color);
}
