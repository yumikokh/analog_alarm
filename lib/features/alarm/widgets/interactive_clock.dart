import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math' as math;
import '../../../utils/time_utils.dart';
import '../../common/theme/app_colors.dart';
import 'analog_clock.dart';

class InteractiveClock extends StatefulWidget {
  final DateTime? alarmTime;
  final bool isEditMode;
  final Function(DateTime)? onAlarmTimeChanged;
  final VoidCallback? onEditModeToggle;

  const InteractiveClock({
    super.key,
    this.alarmTime,
    this.isEditMode = false,
    this.onAlarmTimeChanged,
    this.onEditModeToggle,
  });

  @override
  State<InteractiveClock> createState() => _InteractiveClockState();
}

class _InteractiveClockState extends State<InteractiveClock> {
  bool _isDraggingHour = false;
  bool _isDraggingMinute = false;
  DateTime? _tempAlarmTime;
  double? _lastAngle;

  @override
  void initState() {
    super.initState();
    _tempAlarmTime = widget.alarmTime;
  }

  @override
  void didUpdateWidget(InteractiveClock oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.alarmTime != oldWidget.alarmTime) {
      _tempAlarmTime = widget.alarmTime;
    }
  }

  void _handleLongPress() {
    if (!widget.isEditMode) {
      HapticFeedback.mediumImpact();
      widget.onEditModeToggle?.call();
    }
  }

  void _handlePanStart(DragStartDetails details, Size size) {
    if (!widget.isEditMode || _tempAlarmTime == null) return;

    final center = Offset(size.width / 2, size.height / 2);
    final touchPoint = details.localPosition;
    final distance = (touchPoint - center).distance;

    final hourHandLength = size.width * 0.25;
    final minuteHandLength = size.width * 0.35;

    final hourAngle = TimeUtils.hoursToRadians(
      _tempAlarmTime!.hour,
      _tempAlarmTime!.minute,
    );
    final minuteAngle = TimeUtils.minutesToRadians(
      _tempAlarmTime!.minute,
      0,
    );

    final hourHandEnd = Offset(
      center.dx + hourHandLength * math.cos(hourAngle),
      center.dy + hourHandLength * math.sin(hourAngle),
    );
    final minuteHandEnd = Offset(
      center.dx + minuteHandLength * math.cos(minuteAngle),
      center.dy + minuteHandLength * math.sin(minuteAngle),
    );

    final hourDistance = (touchPoint - hourHandEnd).distance;
    final minuteDistance = (touchPoint - minuteHandEnd).distance;

    const threshold = 30.0;

    if (hourDistance < threshold) {
      setState(() {
        _isDraggingHour = true;
        _lastAngle = null;
      });
      HapticFeedback.selectionClick();
    } else if (minuteDistance < threshold) {
      setState(() {
        _isDraggingMinute = true;
        _lastAngle = null;
      });
      HapticFeedback.selectionClick();
    }
  }

  void _handlePanUpdate(DragUpdateDetails details, Size size) {
    if (!widget.isEditMode || _tempAlarmTime == null) return;
    if (!_isDraggingHour && !_isDraggingMinute) return;

    final center = Offset(size.width / 2, size.height / 2);
    final touchPoint = details.localPosition;

    final angle = math.atan2(
      touchPoint.dy - center.dy,
      touchPoint.dx - center.dx,
    );

    if (_isDraggingHour) {
      var hours = ((angle + math.pi / 2) % (2 * math.pi)) / (2 * math.pi) * 12;

      if (_lastAngle != null) {
        final angleDiff = angle - _lastAngle!;
        if (angleDiff.abs() > math.pi) {
          if (angleDiff > 0) {
            hours = (hours - 12) % 24;
          } else {
            hours = (hours + 12) % 24;
          }
        }
      }

      hours = hours.round() % 12;
      if (_tempAlarmTime!.hour >= 12 && hours < 12) {
        hours += 12;
      }

      setState(() {
        _tempAlarmTime = DateTime(
          _tempAlarmTime!.year,
          _tempAlarmTime!.month,
          _tempAlarmTime!.day,
          hours.toInt(),
          _tempAlarmTime!.minute,
        );
        _lastAngle = angle;
      });

      HapticFeedback.selectionClick();
    } else if (_isDraggingMinute) {
      var minutes = ((angle + math.pi / 2) % (2 * math.pi)) / (2 * math.pi) * 60;
      minutes = minutes.round() % 60;

      setState(() {
        _tempAlarmTime = DateTime(
          _tempAlarmTime!.year,
          _tempAlarmTime!.month,
          _tempAlarmTime!.day,
          _tempAlarmTime!.hour,
          minutes.toInt(),
        );
      });

      HapticFeedback.selectionClick();
    }
  }

  void _handlePanEnd(DragEndDetails details) {
    if (_isDraggingHour || _isDraggingMinute) {
      HapticFeedback.mediumImpact();
      widget.onAlarmTimeChanged?.call(_tempAlarmTime!);
      setState(() {
        _isDraggingHour = false;
        _isDraggingMinute = false;
        _lastAngle = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: _handleLongPress,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final size = Size(
            constraints.maxWidth * 0.8,
            constraints.maxWidth * 0.8,
          );

          return GestureDetector(
            onPanStart: widget.isEditMode
                ? (details) => _handlePanStart(details, size)
                : null,
            onPanUpdate: widget.isEditMode
                ? (details) => _handlePanUpdate(details, size)
                : null,
            onPanEnd: widget.isEditMode ? _handlePanEnd : null,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              child: Transform.scale(
                scale: widget.isEditMode ? 1.05 : 1.0,
                child: AnalogClock(
                  alarmTime: _tempAlarmTime ?? widget.alarmTime,
                  isEditMode: widget.isEditMode,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}