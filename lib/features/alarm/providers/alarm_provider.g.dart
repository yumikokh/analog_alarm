// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'alarm_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$currentAlarmHash() => r'e14d56dd831deffa8cec4c24e4e4926a5a7d0bff';

/// See also [currentAlarm].
@ProviderFor(currentAlarm)
final currentAlarmProvider = AutoDisposeProvider<AlarmModel?>.internal(
  currentAlarm,
  name: r'currentAlarmProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$currentAlarmHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef CurrentAlarmRef = AutoDisposeProviderRef<AlarmModel?>;
String _$alarmsHash() => r'ac105b6a88c49d7dc46937da4b69e464fdd0e22c';

/// See also [Alarms].
@ProviderFor(Alarms)
final alarmsProvider =
    AutoDisposeNotifierProvider<Alarms, List<AlarmModel>>.internal(
      Alarms.new,
      name: r'alarmsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$alarmsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$Alarms = AutoDisposeNotifier<List<AlarmModel>>;
String _$editModeHash() => r'818180751ee2a445c2e2ca1394f8deceb2d190bf';

/// See also [EditMode].
@ProviderFor(EditMode)
final editModeProvider =
    AutoDisposeNotifierProvider<EditMode, AlarmEditMode>.internal(
      EditMode.new,
      name: r'editModeProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$editModeHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$EditMode = AutoDisposeNotifier<AlarmEditMode>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
