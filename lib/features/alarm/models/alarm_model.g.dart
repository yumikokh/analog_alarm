// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'alarm_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AlarmModel _$AlarmModelFromJson(Map<String, dynamic> json) => _AlarmModel(
  id: json['id'] as String,
  time: DateTime.parse(json['time'] as String),
  isEnabled: json['isEnabled'] as bool,
  isAM: json['isAM'] as bool,
  isRepeating: json['isRepeating'] as bool? ?? false,
  repeatDays:
      (json['repeatDays'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList() ??
      const [],
  hasSnooze: json['hasSnooze'] as bool? ?? true,
  snoozeInterval: (json['snoozeInterval'] as num?)?.toInt() ?? 5,
  soundName: json['soundName'] as String? ?? 'default',
  clockStyle: json['clockStyle'] as String? ?? 'default',
  label: json['label'] as String?,
);

Map<String, dynamic> _$AlarmModelToJson(_AlarmModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'time': instance.time.toIso8601String(),
      'isEnabled': instance.isEnabled,
      'isAM': instance.isAM,
      'isRepeating': instance.isRepeating,
      'repeatDays': instance.repeatDays,
      'hasSnooze': instance.hasSnooze,
      'snoozeInterval': instance.snoozeInterval,
      'soundName': instance.soundName,
      'clockStyle': instance.clockStyle,
      'label': instance.label,
    };
