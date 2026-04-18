import 'package:flutter/material.dart';

class CircularPainter extends CustomPainter {
  final double progress;
  final Color unfinishedCircleColor;
  final Color finishedCircleColor;

  // CONST
  final Paint _paintBackground = Paint();
  final Paint _paintCircle = Paint();

  final Radius barRadius = const Radius.circular(10);

  CircularPainter({required this.progress, required this.unfinishedCircleColor, required this.finishedCircleColor});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    _paintBackground
      ..color = progress >= 1 ? finishedCircleColor : unfinishedCircleColor
      ..strokeWidth = 2
      ..style = PaintingStyle.fill;

    _paintCircle
      ..color = finishedCircleColor.withOpacity(progress)
      ..strokeWidth = 0
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, size.width * 1 / 4, _paintBackground);
    canvas.drawCircle(center, size.width * 1 / 4, _paintCircle);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}
