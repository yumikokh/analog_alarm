// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'alarm_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AlarmModel {

 String get id; DateTime get time; bool get isEnabled; bool get isAM; bool get isRepeating; List<int> get repeatDays; bool get hasSnooze; int get snoozeInterval; String get soundName; String get clockStyle; String? get label;
/// Create a copy of AlarmModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlarmModelCopyWith<AlarmModel> get copyWith => _$AlarmModelCopyWithImpl<AlarmModel>(this as AlarmModel, _$identity);

  /// Serializes this AlarmModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AlarmModel&&(identical(other.id, id) || other.id == id)&&(identical(other.time, time) || other.time == time)&&(identical(other.isEnabled, isEnabled) || other.isEnabled == isEnabled)&&(identical(other.isAM, isAM) || other.isAM == isAM)&&(identical(other.isRepeating, isRepeating) || other.isRepeating == isRepeating)&&const DeepCollectionEquality().equals(other.repeatDays, repeatDays)&&(identical(other.hasSnooze, hasSnooze) || other.hasSnooze == hasSnooze)&&(identical(other.snoozeInterval, snoozeInterval) || other.snoozeInterval == snoozeInterval)&&(identical(other.soundName, soundName) || other.soundName == soundName)&&(identical(other.clockStyle, clockStyle) || other.clockStyle == clockStyle)&&(identical(other.label, label) || other.label == label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,time,isEnabled,isAM,isRepeating,const DeepCollectionEquality().hash(repeatDays),hasSnooze,snoozeInterval,soundName,clockStyle,label);

@override
String toString() {
  return 'AlarmModel(id: $id, time: $time, isEnabled: $isEnabled, isAM: $isAM, isRepeating: $isRepeating, repeatDays: $repeatDays, hasSnooze: $hasSnooze, snoozeInterval: $snoozeInterval, soundName: $soundName, clockStyle: $clockStyle, label: $label)';
}


}

/// @nodoc
abstract mixin class $AlarmModelCopyWith<$Res>  {
  factory $AlarmModelCopyWith(AlarmModel value, $Res Function(AlarmModel) _then) = _$AlarmModelCopyWithImpl;
@useResult
$Res call({
 String id, DateTime time, bool isEnabled, bool isAM, bool isRepeating, List<int> repeatDays, bool hasSnooze, int snoozeInterval, String soundName, String clockStyle, String? label
});




}
/// @nodoc
class _$AlarmModelCopyWithImpl<$Res>
    implements $AlarmModelCopyWith<$Res> {
  _$AlarmModelCopyWithImpl(this._self, this._then);

  final AlarmModel _self;
  final $Res Function(AlarmModel) _then;

/// Create a copy of AlarmModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? time = null,Object? isEnabled = null,Object? isAM = null,Object? isRepeating = null,Object? repeatDays = null,Object? hasSnooze = null,Object? snoozeInterval = null,Object? soundName = null,Object? clockStyle = null,Object? label = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as DateTime,isEnabled: null == isEnabled ? _self.isEnabled : isEnabled // ignore: cast_nullable_to_non_nullable
as bool,isAM: null == isAM ? _self.isAM : isAM // ignore: cast_nullable_to_non_nullable
as bool,isRepeating: null == isRepeating ? _self.isRepeating : isRepeating // ignore: cast_nullable_to_non_nullable
as bool,repeatDays: null == repeatDays ? _self.repeatDays : repeatDays // ignore: cast_nullable_to_non_nullable
as List<int>,hasSnooze: null == hasSnooze ? _self.hasSnooze : hasSnooze // ignore: cast_nullable_to_non_nullable
as bool,snoozeInterval: null == snoozeInterval ? _self.snoozeInterval : snoozeInterval // ignore: cast_nullable_to_non_nullable
as int,soundName: null == soundName ? _self.soundName : soundName // ignore: cast_nullable_to_non_nullable
as String,clockStyle: null == clockStyle ? _self.clockStyle : clockStyle // ignore: cast_nullable_to_non_nullable
as String,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AlarmModel].
extension AlarmModelPatterns on AlarmModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AlarmModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AlarmModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AlarmModel value)  $default,){
final _that = this;
switch (_that) {
case _AlarmModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AlarmModel value)?  $default,){
final _that = this;
switch (_that) {
case _AlarmModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  DateTime time,  bool isEnabled,  bool isAM,  bool isRepeating,  List<int> repeatDays,  bool hasSnooze,  int snoozeInterval,  String soundName,  String clockStyle,  String? label)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AlarmModel() when $default != null:
return $default(_that.id,_that.time,_that.isEnabled,_that.isAM,_that.isRepeating,_that.repeatDays,_that.hasSnooze,_that.snoozeInterval,_that.soundName,_that.clockStyle,_that.label);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  DateTime time,  bool isEnabled,  bool isAM,  bool isRepeating,  List<int> repeatDays,  bool hasSnooze,  int snoozeInterval,  String soundName,  String clockStyle,  String? label)  $default,) {final _that = this;
switch (_that) {
case _AlarmModel():
return $default(_that.id,_that.time,_that.isEnabled,_that.isAM,_that.isRepeating,_that.repeatDays,_that.hasSnooze,_that.snoozeInterval,_that.soundName,_that.clockStyle,_that.label);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  DateTime time,  bool isEnabled,  bool isAM,  bool isRepeating,  List<int> repeatDays,  bool hasSnooze,  int snoozeInterval,  String soundName,  String clockStyle,  String? label)?  $default,) {final _that = this;
switch (_that) {
case _AlarmModel() when $default != null:
return $default(_that.id,_that.time,_that.isEnabled,_that.isAM,_that.isRepeating,_that.repeatDays,_that.hasSnooze,_that.snoozeInterval,_that.soundName,_that.clockStyle,_that.label);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AlarmModel implements AlarmModel {
  const _AlarmModel({required this.id, required this.time, required this.isEnabled, required this.isAM, this.isRepeating = false, final  List<int> repeatDays = const [], this.hasSnooze = true, this.snoozeInterval = 5, this.soundName = 'default', this.clockStyle = 'default', this.label}): _repeatDays = repeatDays;
  factory _AlarmModel.fromJson(Map<String, dynamic> json) => _$AlarmModelFromJson(json);

@override final  String id;
@override final  DateTime time;
@override final  bool isEnabled;
@override final  bool isAM;
@override@JsonKey() final  bool isRepeating;
 final  List<int> _repeatDays;
@override@JsonKey() List<int> get repeatDays {
  if (_repeatDays is EqualUnmodifiableListView) return _repeatDays;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_repeatDays);
}

@override@JsonKey() final  bool hasSnooze;
@override@JsonKey() final  int snoozeInterval;
@override@JsonKey() final  String soundName;
@override@JsonKey() final  String clockStyle;
@override final  String? label;

/// Create a copy of AlarmModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AlarmModelCopyWith<_AlarmModel> get copyWith => __$AlarmModelCopyWithImpl<_AlarmModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AlarmModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AlarmModel&&(identical(other.id, id) || other.id == id)&&(identical(other.time, time) || other.time == time)&&(identical(other.isEnabled, isEnabled) || other.isEnabled == isEnabled)&&(identical(other.isAM, isAM) || other.isAM == isAM)&&(identical(other.isRepeating, isRepeating) || other.isRepeating == isRepeating)&&const DeepCollectionEquality().equals(other._repeatDays, _repeatDays)&&(identical(other.hasSnooze, hasSnooze) || other.hasSnooze == hasSnooze)&&(identical(other.snoozeInterval, snoozeInterval) || other.snoozeInterval == snoozeInterval)&&(identical(other.soundName, soundName) || other.soundName == soundName)&&(identical(other.clockStyle, clockStyle) || other.clockStyle == clockStyle)&&(identical(other.label, label) || other.label == label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,time,isEnabled,isAM,isRepeating,const DeepCollectionEquality().hash(_repeatDays),hasSnooze,snoozeInterval,soundName,clockStyle,label);

@override
String toString() {
  return 'AlarmModel(id: $id, time: $time, isEnabled: $isEnabled, isAM: $isAM, isRepeating: $isRepeating, repeatDays: $repeatDays, hasSnooze: $hasSnooze, snoozeInterval: $snoozeInterval, soundName: $soundName, clockStyle: $clockStyle, label: $label)';
}


}

/// @nodoc
abstract mixin class _$AlarmModelCopyWith<$Res> implements $AlarmModelCopyWith<$Res> {
  factory _$AlarmModelCopyWith(_AlarmModel value, $Res Function(_AlarmModel) _then) = __$AlarmModelCopyWithImpl;
@override @useResult
$Res call({
 String id, DateTime time, bool isEnabled, bool isAM, bool isRepeating, List<int> repeatDays, bool hasSnooze, int snoozeInterval, String soundName, String clockStyle, String? label
});




}
/// @nodoc
class __$AlarmModelCopyWithImpl<$Res>
    implements _$AlarmModelCopyWith<$Res> {
  __$AlarmModelCopyWithImpl(this._self, this._then);

  final _AlarmModel _self;
  final $Res Function(_AlarmModel) _then;

/// Create a copy of AlarmModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? time = null,Object? isEnabled = null,Object? isAM = null,Object? isRepeating = null,Object? repeatDays = null,Object? hasSnooze = null,Object? snoozeInterval = null,Object? soundName = null,Object? clockStyle = null,Object? label = freezed,}) {
  return _then(_AlarmModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as DateTime,isEnabled: null == isEnabled ? _self.isEnabled : isEnabled // ignore: cast_nullable_to_non_nullable
as bool,isAM: null == isAM ? _self.isAM : isAM // ignore: cast_nullable_to_non_nullable
as bool,isRepeating: null == isRepeating ? _self.isRepeating : isRepeating // ignore: cast_nullable_to_non_nullable
as bool,repeatDays: null == repeatDays ? _self._repeatDays : repeatDays // ignore: cast_nullable_to_non_nullable
as List<int>,hasSnooze: null == hasSnooze ? _self.hasSnooze : hasSnooze // ignore: cast_nullable_to_non_nullable
as bool,snoozeInterval: null == snoozeInterval ? _self.snoozeInterval : snoozeInterval // ignore: cast_nullable_to_non_nullable
as int,soundName: null == soundName ? _self.soundName : soundName // ignore: cast_nullable_to_non_nullable
as String,clockStyle: null == clockStyle ? _self.clockStyle : clockStyle // ignore: cast_nullable_to_non_nullable
as String,label: freezed == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$AlarmEditMode {

 bool get isEditing; String? get editingAlarmId; bool get isDraggingHour; bool get isDraggingMinute;
/// Create a copy of AlarmEditMode
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AlarmEditModeCopyWith<AlarmEditMode> get copyWith => _$AlarmEditModeCopyWithImpl<AlarmEditMode>(this as AlarmEditMode, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AlarmEditMode&&(identical(other.isEditing, isEditing) || other.isEditing == isEditing)&&(identical(other.editingAlarmId, editingAlarmId) || other.editingAlarmId == editingAlarmId)&&(identical(other.isDraggingHour, isDraggingHour) || other.isDraggingHour == isDraggingHour)&&(identical(other.isDraggingMinute, isDraggingMinute) || other.isDraggingMinute == isDraggingMinute));
}


@override
int get hashCode => Object.hash(runtimeType,isEditing,editingAlarmId,isDraggingHour,isDraggingMinute);

@override
String toString() {
  return 'AlarmEditMode(isEditing: $isEditing, editingAlarmId: $editingAlarmId, isDraggingHour: $isDraggingHour, isDraggingMinute: $isDraggingMinute)';
}


}

/// @nodoc
abstract mixin class $AlarmEditModeCopyWith<$Res>  {
  factory $AlarmEditModeCopyWith(AlarmEditMode value, $Res Function(AlarmEditMode) _then) = _$AlarmEditModeCopyWithImpl;
@useResult
$Res call({
 bool isEditing, String? editingAlarmId, bool isDraggingHour, bool isDraggingMinute
});




}
/// @nodoc
class _$AlarmEditModeCopyWithImpl<$Res>
    implements $AlarmEditModeCopyWith<$Res> {
  _$AlarmEditModeCopyWithImpl(this._self, this._then);

  final AlarmEditMode _self;
  final $Res Function(AlarmEditMode) _then;

/// Create a copy of AlarmEditMode
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isEditing = null,Object? editingAlarmId = freezed,Object? isDraggingHour = null,Object? isDraggingMinute = null,}) {
  return _then(_self.copyWith(
isEditing: null == isEditing ? _self.isEditing : isEditing // ignore: cast_nullable_to_non_nullable
as bool,editingAlarmId: freezed == editingAlarmId ? _self.editingAlarmId : editingAlarmId // ignore: cast_nullable_to_non_nullable
as String?,isDraggingHour: null == isDraggingHour ? _self.isDraggingHour : isDraggingHour // ignore: cast_nullable_to_non_nullable
as bool,isDraggingMinute: null == isDraggingMinute ? _self.isDraggingMinute : isDraggingMinute // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AlarmEditMode].
extension AlarmEditModePatterns on AlarmEditMode {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AlarmEditMode value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AlarmEditMode() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AlarmEditMode value)  $default,){
final _that = this;
switch (_that) {
case _AlarmEditMode():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AlarmEditMode value)?  $default,){
final _that = this;
switch (_that) {
case _AlarmEditMode() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isEditing,  String? editingAlarmId,  bool isDraggingHour,  bool isDraggingMinute)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AlarmEditMode() when $default != null:
return $default(_that.isEditing,_that.editingAlarmId,_that.isDraggingHour,_that.isDraggingMinute);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isEditing,  String? editingAlarmId,  bool isDraggingHour,  bool isDraggingMinute)  $default,) {final _that = this;
switch (_that) {
case _AlarmEditMode():
return $default(_that.isEditing,_that.editingAlarmId,_that.isDraggingHour,_that.isDraggingMinute);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isEditing,  String? editingAlarmId,  bool isDraggingHour,  bool isDraggingMinute)?  $default,) {final _that = this;
switch (_that) {
case _AlarmEditMode() when $default != null:
return $default(_that.isEditing,_that.editingAlarmId,_that.isDraggingHour,_that.isDraggingMinute);case _:
  return null;

}
}

}

/// @nodoc


class _AlarmEditMode implements AlarmEditMode {
  const _AlarmEditMode({required this.isEditing, this.editingAlarmId = null, this.isDraggingHour = false, this.isDraggingMinute = false});
  

@override final  bool isEditing;
@override@JsonKey() final  String? editingAlarmId;
@override@JsonKey() final  bool isDraggingHour;
@override@JsonKey() final  bool isDraggingMinute;

/// Create a copy of AlarmEditMode
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AlarmEditModeCopyWith<_AlarmEditMode> get copyWith => __$AlarmEditModeCopyWithImpl<_AlarmEditMode>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AlarmEditMode&&(identical(other.isEditing, isEditing) || other.isEditing == isEditing)&&(identical(other.editingAlarmId, editingAlarmId) || other.editingAlarmId == editingAlarmId)&&(identical(other.isDraggingHour, isDraggingHour) || other.isDraggingHour == isDraggingHour)&&(identical(other.isDraggingMinute, isDraggingMinute) || other.isDraggingMinute == isDraggingMinute));
}


@override
int get hashCode => Object.hash(runtimeType,isEditing,editingAlarmId,isDraggingHour,isDraggingMinute);

@override
String toString() {
  return 'AlarmEditMode(isEditing: $isEditing, editingAlarmId: $editingAlarmId, isDraggingHour: $isDraggingHour, isDraggingMinute: $isDraggingMinute)';
}


}

/// @nodoc
abstract mixin class _$AlarmEditModeCopyWith<$Res> implements $AlarmEditModeCopyWith<$Res> {
  factory _$AlarmEditModeCopyWith(_AlarmEditMode value, $Res Function(_AlarmEditMode) _then) = __$AlarmEditModeCopyWithImpl;
@override @useResult
$Res call({
 bool isEditing, String? editingAlarmId, bool isDraggingHour, bool isDraggingMinute
});




}
/// @nodoc
class __$AlarmEditModeCopyWithImpl<$Res>
    implements _$AlarmEditModeCopyWith<$Res> {
  __$AlarmEditModeCopyWithImpl(this._self, this._then);

  final _AlarmEditMode _self;
  final $Res Function(_AlarmEditMode) _then;

/// Create a copy of AlarmEditMode
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isEditing = null,Object? editingAlarmId = freezed,Object? isDraggingHour = null,Object? isDraggingMinute = null,}) {
  return _then(_AlarmEditMode(
isEditing: null == isEditing ? _self.isEditing : isEditing // ignore: cast_nullable_to_non_nullable
as bool,editingAlarmId: freezed == editingAlarmId ? _self.editingAlarmId : editingAlarmId // ignore: cast_nullable_to_non_nullable
as String?,isDraggingHour: null == isDraggingHour ? _self.isDraggingHour : isDraggingHour // ignore: cast_nullable_to_non_nullable
as bool,isDraggingMinute: null == isDraggingMinute ? _self.isDraggingMinute : isDraggingMinute // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
