import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math' as math;
import '../../../utils/time_utils.dart';
import 'analog_clock.dart';

class InteractiveClock extends StatefulWidget {
  final DateTime? alarmTime;
  final bool isEditMode;
  final Function(DateTime)? onAlarmTimeChanged;

  const InteractiveClock({
    super.key,
    this.alarmTime,
    this.isEditMode = false,
    this.onAlarmTimeChanged,
  });

  @override
  State<InteractiveClock> createState() => _InteractiveClockState();
}

class _InteractiveClockState extends State<InteractiveClock> {
  bool _isDraggingAlarm = false;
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

  void _handlePanStart(DragStartDetails details, Size size) {
    // 実際の時計の中心を計算（CustomPaintと同じ座標系）
    final center = Offset(size.width / 2, size.height / 2);
    final touchPoint = details.localPosition;

    final alarmHandLength = size.width * 0.3;
    final hourHandLength = size.width * 0.25;
    final minuteHandLength = size.width * 0.35;

    // アラーム針のチェック（編集モード関係なく操作可能）
    if (_tempAlarmTime != null) {
      final alarmAngle = TimeUtils.hoursToRadians(
        _tempAlarmTime!.hour,
        _tempAlarmTime!.minute,
      );

      // 針全体での判定（線分と点の距離）
      final alarmHandEnd = Offset(
        center.dx + alarmHandLength * math.cos(alarmAngle),
        center.dy + alarmHandLength * math.sin(alarmAngle),
      );

      // 線分と点の距離を計算
      final lineVec = alarmHandEnd - center;
      final toPoint = touchPoint - center;
      final lineLength = lineVec.distance;

      // 線分上の最近点を計算
      final dotProduct = toPoint.dx * lineVec.dx + toPoint.dy * lineVec.dy;
      final t = (dotProduct / (lineLength * lineLength)).clamp(0.0, 1.0);
      final closestPoint = center + lineVec * t;
      final distance = (touchPoint - closestPoint).distance;

      // タッチエリアは針の太さを考慮（15ピクセル）
      if (distance < 15.0) {
        setState(() {
          _isDraggingAlarm = true;
          _lastAngle = math.atan2(
            touchPoint.dy - center.dy,
            touchPoint.dx - center.dx,
          );
        });
        HapticFeedback.selectionClick();
        return;
      }
    }

    // 時針・分針のチェック（編集モードのみ）
    if (widget.isEditMode && _tempAlarmTime != null) {
      final hourAngle = TimeUtils.hoursToRadians(
        _tempAlarmTime!.hour,
        _tempAlarmTime!.minute,
      );
      final minuteAngle = TimeUtils.minutesToRadians(_tempAlarmTime!.minute, 0);

      // 時針の線分判定
      final hourHandEnd = Offset(
        center.dx + hourHandLength * math.cos(hourAngle),
        center.dy + hourHandLength * math.sin(hourAngle),
      );

      final hourLineVec = hourHandEnd - center;
      final toPointH = touchPoint - center;
      final hourLineLength = hourLineVec.distance;
      final hourDotProduct = toPointH.dx * hourLineVec.dx + toPointH.dy * hourLineVec.dy;
      final hourT = (hourDotProduct / (hourLineLength * hourLineLength)).clamp(0.0, 1.0);
      final hourClosestPoint = center + hourLineVec * hourT;
      final hourDistance = (touchPoint - hourClosestPoint).distance;

      // 分針の線分判定
      final minuteHandEnd = Offset(
        center.dx + minuteHandLength * math.cos(minuteAngle),
        center.dy + minuteHandLength * math.sin(minuteAngle),
      );

      final minuteLineVec = minuteHandEnd - center;
      final toPointM = touchPoint - center;
      final minuteLineLength = minuteLineVec.distance;
      final minuteDotProduct = toPointM.dx * minuteLineVec.dx + toPointM.dy * minuteLineVec.dy;
      final minuteT = (minuteDotProduct / (minuteLineLength * minuteLineLength)).clamp(0.0, 1.0);
      final minuteClosestPoint = center + minuteLineVec * minuteT;
      final minuteDistance = (touchPoint - minuteClosestPoint).distance;

      const threshold = 15.0;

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
  }

  void _handlePanUpdate(DragUpdateDetails details, Size size) {
    if (!_isDraggingAlarm && !_isDraggingHour && !_isDraggingMinute) return;
    if (_tempAlarmTime == null) return;

    final center = Offset(size.width / 2, size.height / 2);
    final touchPoint = details.localPosition;

    final angle = math.atan2(
      touchPoint.dy - center.dy,
      touchPoint.dx - center.dx,
    );

    if (_isDraggingAlarm) {
      // アラーム針専用の処理 - 分単位での設定
      // 角度から総分数を計算（12時間 = 720分）
      var totalMinutes = ((angle + math.pi / 2) % (2 * math.pi)) / (2 * math.pi) * 720;

      // AM/PMの切り替え判定
      if (_lastAngle != null) {
        var angleDiff = angle - _lastAngle!;

        // 角度の差が180度を超えたら反対側から回ったと判定
        if (angleDiff > math.pi) {
          angleDiff -= 2 * math.pi;
        } else if (angleDiff < -math.pi) {
          angleDiff += 2 * math.pi;
        }

        // 12時を跨いだかチェック
        final lastTotalMinutes = (((_lastAngle! + math.pi / 2) % (2 * math.pi)) / (2 * math.pi) * 720);
        final lastHours = (lastTotalMinutes / 60).floor() % 12;
        final currentHours = (totalMinutes / 60).floor() % 12;

        // 11時台から0時台、または0時台から11時台への変化を検出
        if ((lastHours == 11 && currentHours == 0) ||
            (lastHours == 0 && currentHours == 11)) {
          // AM/PM切り替え
          final isCurrentlyPM = _tempAlarmTime!.hour >= 12;
          if (lastHours == 11 && currentHours == 0) {
            // 時計回り: PM->AM or AM->PM
            totalMinutes = isCurrentlyPM ? totalMinutes : totalMinutes + 720;
          } else {
            // 反時計回り: AM->PM or PM->AM
            totalMinutes = isCurrentlyPM ? totalMinutes + 720 : totalMinutes;
          }
        } else {
          // 通常の調整（現在のAM/PM状態を維持）
          if (_tempAlarmTime!.hour >= 12) {
            totalMinutes += 720;
          }
        }
      } else {
        // 初回は現在のAM/PM状態を維持
        if (_tempAlarmTime!.hour >= 12) {
          totalMinutes += 720;
        }
      }

      // 5分刻みに丸める（より細かくしたい場合は1にする）
      final roundedMinutes = (totalMinutes / 5).round() * 5;
      final hours = (roundedMinutes ~/ 60) % 24;
      final minutes = roundedMinutes % 60;

      setState(() {
        _tempAlarmTime = DateTime(
          _tempAlarmTime!.year,
          _tempAlarmTime!.month,
          _tempAlarmTime!.day,
          hours,
          minutes,
        );
        _lastAngle = angle;
      });

      HapticFeedback.selectionClick();
    } else if (_isDraggingHour) {
      // 時針のみ動かす（分は保持）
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
    if (_isDraggingAlarm || _isDraggingHour || _isDraggingMinute) {
      HapticFeedback.mediumImpact();
      widget.onAlarmTimeChanged?.call(_tempAlarmTime!);
      setState(() {
        _isDraggingAlarm = false;
        _isDraggingHour = false;
        _isDraggingMinute = false;
        _lastAngle = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = Size(
          constraints.maxWidth * 0.8,
          constraints.maxWidth * 0.8,
        );

        return Center(
          child: SizedBox(
            width: size.width,
            height: size.height,
            child: GestureDetector(
              onPanStart: (details) => _handlePanStart(details, size),
              onPanUpdate: (details) => _handlePanUpdate(details, size),
              onPanEnd: _handlePanEnd,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                child: Transform.scale(
                  scale: (widget.isEditMode || _isDraggingAlarm) ? 1.05 : 1.0,
                  child: AnalogClock(
                    alarmTime: _tempAlarmTime ?? widget.alarmTime,
                    isEditMode: widget.isEditMode || _isDraggingAlarm,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}