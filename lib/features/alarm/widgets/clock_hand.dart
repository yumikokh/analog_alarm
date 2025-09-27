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
  final bool isAM;

  AlarmHandPainter({
    required this.angle,
    required this.handLength,
    required this.handColor,
    required this.isAM,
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

    final triangleSize = 12.0;
    final triangleDistance = handLength - 5;
    final triangleX = center.dx + triangleDistance * math.cos(angle);
    final triangleY = center.dy + triangleDistance * math.sin(angle);

    final trianglePath = Path();
    trianglePath.moveTo(
      triangleX + triangleSize * math.cos(angle),
      triangleY + triangleSize * math.sin(angle),
    );
    trianglePath.lineTo(
      triangleX + triangleSize * 0.6 * math.cos(angle + math.pi * 0.7),
      triangleY + triangleSize * 0.6 * math.sin(angle + math.pi * 0.7),
    );
    trianglePath.lineTo(
      triangleX + triangleSize * 0.6 * math.cos(angle - math.pi * 0.7),
      triangleY + triangleSize * 0.6 * math.sin(angle - math.pi * 0.7),
    );
    trianglePath.close();

    final trianglePaint = Paint()
      ..color = handColor
      ..style = PaintingStyle.fill;

    canvas.drawPath(trianglePath, trianglePaint);

    final textPainter = TextPainter(
      text: TextSpan(
        text: isAM ? 'AM' : 'PM',
        style: TextStyle(
          color: handColor,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();

    final labelDistance = handLength * 0.5;
    final labelX = center.dx + labelDistance * math.cos(angle) - textPainter.width / 2;
    final labelY = center.dy + labelDistance * math.sin(angle) - textPainter.height / 2;

    textPainter.paint(canvas, Offset(labelX, labelY));
  }

  @override
  bool shouldRepaint(AlarmHandPainter oldDelegate) {
    return oldDelegate.angle != angle ||
        oldDelegate.handLength != handLength ||
        oldDelegate.handColor != handColor ||
        oldDelegate.isAM != isAM;
  }
}