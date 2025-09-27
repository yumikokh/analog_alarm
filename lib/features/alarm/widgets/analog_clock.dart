import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math' as math;
import '../../../utils/time_utils.dart';
import '../../common/theme/app_colors.dart';
import 'clock_hand.dart';

class AnalogClock extends StatefulWidget {
  final DateTime? alarmTime;
  final bool isEditMode;
  final Function(DateTime)? onAlarmTimeChanged;

  const AnalogClock({
    super.key,
    this.alarmTime,
    this.isEditMode = false,
    this.onAlarmTimeChanged,
  });

  @override
  State<AnalogClock> createState() => _AnalogClockState();
}

class _AnalogClockState extends State<AnalogClock> with SingleTickerProviderStateMixin {
  late Timer _timer;
  late DateTime _currentTime;
  late AnimationController _secondHandController;
  late Animation<double> _secondHandAnimation;

  @override
  void initState() {
    super.initState();
    _currentTime = DateTime.now();
    _startClock();

    _secondHandController = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );

    _secondHandAnimation = Tween<double>(
      begin: 0,
      end: 2 * math.pi / 60,
    ).animate(CurvedAnimation(
      parent: _secondHandController,
      curve: Curves.elasticOut,
    ));
  }

  void _startClock() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          _currentTime = DateTime.now();
        });
        _secondHandController.forward(from: 0);
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _secondHandController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size.width * 0.8;

    return Column(
      children: [
        _buildDigitalTime(),
        const SizedBox(height: 20),
        SizedBox(
          width: size,
          height: size,
          child: CustomPaint(
            painter: _ClockFacePainter(),
            child: Stack(
              children: [
                if (widget.alarmTime != null)
                  CustomPaint(
                    size: Size(size, size),
                    painter: AlarmHandPainter(
                      angle: TimeUtils.hoursToRadians(
                        widget.alarmTime!.hour,
                        widget.alarmTime!.minute,
                      ),
                      handLength: size * 0.25,
                      handColor: AppColors.alarmHand,
                      isAM: widget.alarmTime!.hour < 12,
                    ),
                  ),
                AnimatedBuilder(
                  animation: _secondHandAnimation,
                  builder: (context, child) {
                    return CustomPaint(
                      size: Size(size, size),
                      painter: ClockHandPainter(
                        angle: TimeUtils.secondsToRadians(_currentTime.second) +
                               _secondHandAnimation.value,
                        handLength: size * 0.4,
                        handWidth: 1,
                        handColor: AppColors.secondHand,
                      ),
                    );
                  },
                ),
                CustomPaint(
                  size: Size(size, size),
                  painter: ClockHandPainter(
                    angle: TimeUtils.minutesToRadians(
                      _currentTime.minute,
                      _currentTime.second,
                    ),
                    handLength: size * 0.35,
                    handWidth: 3,
                    handColor: AppColors.minuteHand,
                    showCircle: true,
                    circleRadius: 6,
                  ),
                ),
                CustomPaint(
                  size: Size(size, size),
                  painter: ClockHandPainter(
                    angle: TimeUtils.hoursToRadians(
                      _currentTime.hour,
                      _currentTime.minute,
                    ),
                    handLength: size * 0.25,
                    handWidth: 4,
                    handColor: AppColors.hourHand,
                    showCircle: true,
                    circleRadius: 6,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDigitalTime() {
    String formatTime(DateTime time) {
      final hour = time.hour.toString().padLeft(2, '0');
      final minute = time.minute.toString().padLeft(2, '0');
      return '$hour:$minute';
    }

    return Column(
      children: [
        if (widget.alarmTime != null) ...[
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.alarm,
                color: AppColors.textSecondary,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                formatTime(widget.alarmTime!),
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: AppColors.textPrimary,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 8),
        ] else
          Text(
            formatTime(_currentTime),
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  color: AppColors.textPrimary,
                ),
          ),
      ],
    );
  }
}

class _ClockFacePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    final outlinePaint = Paint()
      ..color = AppColors.clockMarks
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    canvas.drawCircle(center, radius * 0.95, outlinePaint);

    for (int i = 0; i < 60; i++) {
      final angle = TimeUtils.degreesToRadians(i * 6 - 90);
      final isHour = i % 5 == 0;

      final startRadius = radius * (isHour ? 0.85 : 0.9);
      final endRadius = radius * 0.95;

      final startX = center.dx + startRadius * math.cos(angle);
      final startY = center.dy + startRadius * math.sin(angle);
      final endX = center.dx + endRadius * math.cos(angle);
      final endY = center.dy + endRadius * math.sin(angle);

      final paint = Paint()
        ..color = isHour ? AppColors.clockNumbers : AppColors.clockMarks
        ..strokeWidth = isHour ? 2 : 1
        ..strokeCap = StrokeCap.round;

      canvas.drawLine(Offset(startX, startY), Offset(endX, endY), paint);
    }

    for (int i = 1; i <= 12; i++) {
      final angle = TimeUtils.degreesToRadians(i * 30 - 90);
      final textRadius = radius * 0.7;
      final x = center.dx + textRadius * math.cos(angle);
      final y = center.dy + textRadius * math.sin(angle);

      final textPainter = TextPainter(
        text: TextSpan(
          text: i.toString(),
          style: const TextStyle(
            color: AppColors.clockNumbers,
            fontSize: 18,
            fontWeight: FontWeight.w400,
          ),
        ),
        textDirection: TextDirection.ltr,
      );

      textPainter.layout();
      textPainter.paint(
        canvas,
        Offset(x - textPainter.width / 2, y - textPainter.height / 2),
      );
    }
  }

  @override
  bool shouldRepaint(_ClockFacePainter oldDelegate) => false;
}