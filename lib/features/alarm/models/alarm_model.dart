import 'package:freezed_annotation/freezed_annotation.dart';

part 'alarm_model.freezed.dart';
part 'alarm_model.g.dart';

@freezed
abstract class AlarmModel with _$AlarmModel {
  const factory AlarmModel({
    required String id,
    required DateTime time,
    required bool isEnabled,
    required bool isAM,
    @Default(false) bool isRepeating,
    @Default([]) List<int> repeatDays,
    @Default(true) bool hasSnooze,
    @Default(5) int snoozeInterval,
    @Default('default') String soundName,
    @Default('default') String clockStyle,
    String? label,
  }) = _AlarmModel;

  factory AlarmModel.fromJson(Map<String, dynamic> json) =>
      _$AlarmModelFromJson(json);
}

@freezed
abstract class AlarmEditMode with _$AlarmEditMode {
  const factory AlarmEditMode({
    required bool isEditing,
    @Default(null) String? editingAlarmId,
    @Default(false) bool isDraggingHour,
    @Default(false) bool isDraggingMinute,
  }) = _AlarmEditMode;
}