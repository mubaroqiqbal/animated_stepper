import 'package:flutter/material.dart';

class LinearPainter extends CustomPainter {
  final double progress;
  final Color unfinishedBarColor;
  final Color finishedBarColor;

  // CONST
  final Paint _paintBackground = Paint();
  final Paint _paintLine = Paint();

  final Radius barRadius = const Radius.circular(10);

  LinearPainter({
    required this.progress,
    required this.unfinishedBarColor,
    required this.finishedBarColor,
  }) {
    _paintBackground.color = unfinishedBarColor;
    _paintLine.color = progress == 0 ? finishedBarColor.withOpacity(0.0) : finishedBarColor;
  }

  @override
  void paint(Canvas canvas, Size size) {
    // Draw background first
    Path backgroundPath = Path();
    backgroundPath.addRRect(RRect.fromRectAndRadius(Rect.fromLTWH(0, 0, size.width, 6), barRadius));
    canvas.drawPath(backgroundPath, _paintBackground);
    canvas.clipPath(backgroundPath);

    // Then draw progress line
    final xProgress = size.width * progress;
    Path linePath = Path();

    linePath.addRRect(RRect.fromRectAndRadius(Rect.fromLTWH(0, 0, xProgress, 6), barRadius));

    canvas.drawPath(linePath, _paintLine);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}
