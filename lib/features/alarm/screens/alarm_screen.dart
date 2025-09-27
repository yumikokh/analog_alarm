import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../common/theme/app_colors.dart';
import '../widgets/analog_clock.dart';
import '../providers/alarm_provider.dart';

class AlarmScreen extends ConsumerWidget {
  const AlarmScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentAlarm = ref.watch(currentAlarmProvider);
    final editMode = ref.watch(editModeProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context, ref),
            Expanded(
              child: Center(
                child: AnalogClock(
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
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, WidgetRef ref) {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextButton(
            onPressed: () {},
            child: const Text(
              '編集',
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
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}