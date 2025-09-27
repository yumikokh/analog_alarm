import 'package:flutter/material.dart';
import 'dart:math' as math;

class ClockHandPainter extends CustomPainter {
  final double angle;
  final double handLength;
  final double handWidth;
  final Color handColor;
  final bool showCircle;
  final double circleRadius;

  ClockHandPainter({
    required this.angle,
    required this.handLength,
    required this.handWidth,
    required this.handColor,
    this.showCircle = false,
    this.circleRadius = 8,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    final handPaint = Paint()
      ..color = handColor
      ..strokeWidth = handWidth
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final endX = center.dx + handLength * math.cos(angle);
    final endY = center.dy + handLength * math.sin(angle);

    canvas.drawLine(center, Offset(endX, endY), handPaint);

    if (showCircle) {
      final circlePaint = Paint()
        ..color = handColor
        ..style = PaintingStyle.fill;

      canvas.drawCircle(center, circleRadius, circlePaint);

      final innerCirclePaint = Paint()
        ..color = Colors.white
        ..style = PaintingStyle.fill;

      canvas.drawCircle(center, circleRadius * 0.3, innerCirclePaint);
    }
  }

  @override
  bool shouldRepaint(ClockHandPainter oldDelegate) {
    return oldDelegate.angle != angle ||
        oldDelegate.handLength != handLength ||
        oldDelegate.handWidth != handWidth ||
        oldDelegate.handColor != handColor;
  }
}

class AlarmHandPainter extends CustomPainter {
  final double angle;
  final double handLength;
  final Color handColor;

  AlarmHandPainter({
    required this.angle,
    required this.handLength,
    required this.handColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    final handPaint = Paint()
      ..color = handColor
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final endX = center.dx + handLength * math.cos(angle);
    final endY = center.dy + handLength * math.sin(angle);

    canvas.drawLine(center, Offset(endX, endY), handPaint);

    final circlePaint = Paint()
      ..color = handColor
      ..style = PaintingStyle.fill;

    canvas.drawCircle(Offset(endX, endY), 6, circlePaint);
  }

  @override
  bool shouldRepaint(AlarmHandPainter oldDelegate) {
    return oldDelegate.angle != angle ||
        oldDelegate.handLength != handLength ||
        oldDelegate.handColor != handColor;
  }
}