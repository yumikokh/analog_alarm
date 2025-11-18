import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../models/alarm_model.dart';

part 'alarm_provider.g.dart';

@riverpod
class Alarms extends _$Alarms {
  @override
  List<AlarmModel> build() {
    return [
      AlarmModel(
        id: '1',
        time: DateTime.now().add(const Duration(hours: 2, minutes: 15)),
        isEnabled: true,
        isAM: DateTime.now().hour < 12,
      ),
    ];
  }

  void addAlarm(AlarmModel alarm) {
    state = [...state, alarm];
  }

  void updateAlarm(String id, AlarmModel alarm) {
    state = state.map((a) => a.id == id ? alarm : a).toList();
  }

  void deleteAlarm(String id) {
    state = state.where((a) => a.id != id).toList();
  }

  void toggleAlarm(String id) {
    state = state.map((a) {
      if (a.id == id) {
        return a.copyWith(isEnabled: !a.isEnabled);
      }
      return a;
    }).toList();
  }

  void updateAlarmTime(String id, DateTime newTime) {
    state = state.map((a) {
      if (a.id == id) {
        return a.copyWith(
          time: newTime,
          isAM: newTime.hour < 12,
        );
      }
      return a;
    }).toList();
  }
}

@riverpod
class EditMode extends _$EditMode {
  @override
  AlarmEditMode build() {
    return const AlarmEditMode(isEditing: false);
  }

  void startEditing(String? alarmId) {
    state = AlarmEditMode(
      isEditing: true,
      editingAlarmId: alarmId,
    );
  }

  void stopEditing() {
    state = const AlarmEditMode(isEditing: false);
  }

  void setDraggingHour(bool isDragging) {
    state = state.copyWith(isDraggingHour: isDragging);
  }

  void setDraggingMinute(bool isDragging) {
    state = state.copyWith(isDraggingMinute: isDragging);
  }
}

@riverpod
AlarmModel? currentAlarm(Ref ref) {
  final alarms = ref.watch(alarmsProvider);
  if (alarms.isEmpty) return null;
  return alarms.first;
}