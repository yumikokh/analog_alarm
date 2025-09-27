import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../common/theme/app_colors.dart';
import '../widgets/interactive_clock.dart';
import '../providers/alarm_provider.dart';
import '../models/alarm_model.dart';

class AlarmScreen extends ConsumerWidget {
  const AlarmScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentAlarm = ref.watch(currentAlarmProvider);
    final editMode = ref.watch(editModeProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context, ref),
            Expanded(
              child: Stack(
                children: [
                  Center(
                    child: InteractiveClock(
                      alarmTime: currentAlarm?.time,
                      isEditMode: editMode.isEditing,
                      onAlarmTimeChanged: currentAlarm != null
                          ? (newTime) {
                              ref.read(alarmsProvider.notifier)
                                  .updateAlarmTime(currentAlarm.id, newTime);
                            }
                          : null,
                    ),
                  ),
                  if (editMode.isEditing)
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: _buildEditPanel(context, ref, currentAlarm),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, WidgetRef ref) {
    final editMode = ref.watch(editModeProvider);
    final currentAlarm = ref.watch(currentAlarmProvider);

    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextButton(
            onPressed: () {
              if (editMode.isEditing) {
                ref.read(editModeProvider.notifier).stopEditing();
              } else if (currentAlarm != null) {
                ref.read(editModeProvider.notifier)
                    .startEditing(currentAlarm.id);
              }
            },
            child: Text(
              editMode.isEditing ? '完了' : '編集',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 17,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          const Text(
            'アラーム',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 17,
              fontWeight: FontWeight.w600,
            ),
          ),
          IconButton(
            icon: const Icon(
              Icons.add,
              color: AppColors.primary,
              size: 28,
            ),
            onPressed: () {
              final newAlarm = AlarmModel(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                time: DateTime.now().add(const Duration(hours: 8)),
                isEnabled: true,
                isAM: true,
              );
              ref.read(alarmsProvider.notifier).addAlarm(newAlarm);
              ref.read(editModeProvider.notifier).startEditing(newAlarm.id);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildEditPanel(BuildContext context, WidgetRef ref, AlarmModel? alarm) {
    if (alarm == null) return const SizedBox();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                onPressed: () {
                  ref.read(editModeProvider.notifier).stopEditing();
                },
                child: const Text(
                  '繰り返し',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 15,
                  ),
                ),
              ),
              TextButton(
                onPressed: () {
                  ref.read(editModeProvider.notifier).stopEditing();
                },
                child: const Text(
                  'しない',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 15,
                  ),
                ),
              ),
            ],
          ),
          const Divider(color: AppColors.divider, height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'ラベル',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 15,
                ),
              ),
              Text(
                alarm.label ?? 'アラーム',
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 15,
                ),
              ),
            ],
          ),
          const Divider(color: AppColors.divider, height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'サウンド',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 15,
                ),
              ),
              Row(
                children: [
                  const Text(
                    'ステップ',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(
                    Icons.chevron_right,
                    color: AppColors.textSecondary,
                    size: 20,
                  ),
                ],
              ),
            ],
          ),
          const Divider(color: AppColors.divider, height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'スヌーズ',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 15,
                ),
              ),
              Switch(
                value: alarm.hasSnooze,
                onChanged: (value) {
                  ref.read(alarmsProvider.notifier).updateAlarm(
                        alarm.id,
                        alarm.copyWith(hasSnooze: value),
                      );
                },
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () {
                ref.read(alarmsProvider.notifier).deleteAlarm(alarm.id);
                ref.read(editModeProvider.notifier).stopEditing();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade600,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'アラームを削除',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}