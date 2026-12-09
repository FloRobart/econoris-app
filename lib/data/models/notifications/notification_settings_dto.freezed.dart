// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_settings_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NotificationSettingsDto {

@JsonKey(name: 'reminders_enabled') bool get remindersEnabled;@JsonKey(name: 'reminder_days') List<int> get reminderDays;/// "13:00"
@JsonKey(name: 'reminder_time') String get reminderTime;@JsonKey(name: 'reminder_week_interval') int get reminderWeekInterval;/// "2026-12-07"
@JsonKey(name: 'reminder_week_anchor') String get reminderWeekAnchor;@JsonKey(name: 'month_end_enabled') bool get monthEndEnabled;@JsonKey(name: 'month_end_days_before') int get monthEndDaysBefore;@JsonKey(name: 'time_zone') String get timeZone;
/// Create a copy of NotificationSettingsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationSettingsDtoCopyWith<NotificationSettingsDto> get copyWith => _$NotificationSettingsDtoCopyWithImpl<NotificationSettingsDto>(this as NotificationSettingsDto, _$identity);

  /// Serializes this NotificationSettingsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NotificationSettingsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationSettingsDto&&(identical(other.remindersEnabled, _this.remindersEnabled) || other.remindersEnabled == _this.remindersEnabled)&&const DeepCollectionEquality().equals(other.reminderDays, _this.reminderDays)&&(identical(other.reminderTime, _this.reminderTime) || other.reminderTime == _this.reminderTime)&&(identical(other.reminderWeekInterval, _this.reminderWeekInterval) || other.reminderWeekInterval == _this.reminderWeekInterval)&&(identical(other.reminderWeekAnchor, _this.reminderWeekAnchor) || other.reminderWeekAnchor == _this.reminderWeekAnchor)&&(identical(other.monthEndEnabled, _this.monthEndEnabled) || other.monthEndEnabled == _this.monthEndEnabled)&&(identical(other.monthEndDaysBefore, _this.monthEndDaysBefore) || other.monthEndDaysBefore == _this.monthEndDaysBefore)&&(identical(other.timeZone, _this.timeZone) || other.timeZone == _this.timeZone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NotificationSettingsDto;
  return Object.hash(runtimeType,_this.remindersEnabled,const DeepCollectionEquality().hash(_this.reminderDays),_this.reminderTime,_this.reminderWeekInterval,_this.reminderWeekAnchor,_this.monthEndEnabled,_this.monthEndDaysBefore,_this.timeZone);
}

@override
String toString() {
  final _this = this as NotificationSettingsDto;
  return 'NotificationSettingsDto(remindersEnabled: ${_this.remindersEnabled}, reminderDays: ${_this.reminderDays}, reminderTime: ${_this.reminderTime}, reminderWeekInterval: ${_this.reminderWeekInterval}, reminderWeekAnchor: ${_this.reminderWeekAnchor}, monthEndEnabled: ${_this.monthEndEnabled}, monthEndDaysBefore: ${_this.monthEndDaysBefore}, timeZone: ${_this.timeZone})';
}


}

/// @nodoc
abstract mixin class $NotificationSettingsDtoCopyWith<$Res>  {
  factory $NotificationSettingsDtoCopyWith(NotificationSettingsDto value, $Res Function(NotificationSettingsDto) _then) = _$NotificationSettingsDtoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'reminders_enabled') bool remindersEnabled,@JsonKey(name: 'reminder_days') List<int> reminderDays,@JsonKey(name: 'reminder_time') String reminderTime,@JsonKey(name: 'reminder_week_interval') int reminderWeekInterval,@JsonKey(name: 'reminder_week_anchor') String reminderWeekAnchor,@JsonKey(name: 'month_end_enabled') bool monthEndEnabled,@JsonKey(name: 'month_end_days_before') int monthEndDaysBefore,@JsonKey(name: 'time_zone') String timeZone
});




}
/// @nodoc
class _$NotificationSettingsDtoCopyWithImpl<$Res>
    implements $NotificationSettingsDtoCopyWith<$Res> {
  _$NotificationSettingsDtoCopyWithImpl(this._self, this._then);

  final NotificationSettingsDto _self;
  final $Res Function(NotificationSettingsDto) _then;

/// Create a copy of NotificationSettingsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? remindersEnabled = null,Object? reminderDays = null,Object? reminderTime = null,Object? reminderWeekInterval = null,Object? reminderWeekAnchor = null,Object? monthEndEnabled = null,Object? monthEndDaysBefore = null,Object? timeZone = null,}) {
  return _then(NotificationSettingsDto(
remindersEnabled: null == remindersEnabled ? _self.remindersEnabled : remindersEnabled // ignore: cast_nullable_to_non_nullable
as bool,reminderDays: null == reminderDays ? _self.reminderDays : reminderDays // ignore: cast_nullable_to_non_nullable
as List<int>,reminderTime: null == reminderTime ? _self.reminderTime : reminderTime // ignore: cast_nullable_to_non_nullable
as String,reminderWeekInterval: null == reminderWeekInterval ? _self.reminderWeekInterval : reminderWeekInterval // ignore: cast_nullable_to_non_nullable
as int,reminderWeekAnchor: null == reminderWeekAnchor ? _self.reminderWeekAnchor : reminderWeekAnchor // ignore: cast_nullable_to_non_nullable
as String,monthEndEnabled: null == monthEndEnabled ? _self.monthEndEnabled : monthEndEnabled // ignore: cast_nullable_to_non_nullable
as bool,monthEndDaysBefore: null == monthEndDaysBefore ? _self.monthEndDaysBefore : monthEndDaysBefore // ignore: cast_nullable_to_non_nullable
as int,timeZone: null == timeZone ? _self.timeZone : timeZone // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationSettingsDto].
extension NotificationSettingsDtoPatterns on NotificationSettingsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationSettingsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationSettingsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationSettingsDto value)  $default,){
final _that = this;
switch (_that) {
case _NotificationSettingsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationSettingsDto value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationSettingsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'reminders_enabled')  bool remindersEnabled, @JsonKey(name: 'reminder_days')  List<int> reminderDays, @JsonKey(name: 'reminder_time')  String reminderTime, @JsonKey(name: 'reminder_week_interval')  int reminderWeekInterval, @JsonKey(name: 'reminder_week_anchor')  String reminderWeekAnchor, @JsonKey(name: 'month_end_enabled')  bool monthEndEnabled, @JsonKey(name: 'month_end_days_before')  int monthEndDaysBefore, @JsonKey(name: 'time_zone')  String timeZone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationSettingsDto() when $default != null:
return $default(_that.remindersEnabled,_that.reminderDays,_that.reminderTime,_that.reminderWeekInterval,_that.reminderWeekAnchor,_that.monthEndEnabled,_that.monthEndDaysBefore,_that.timeZone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'reminders_enabled')  bool remindersEnabled, @JsonKey(name: 'reminder_days')  List<int> reminderDays, @JsonKey(name: 'reminder_time')  String reminderTime, @JsonKey(name: 'reminder_week_interval')  int reminderWeekInterval, @JsonKey(name: 'reminder_week_anchor')  String reminderWeekAnchor, @JsonKey(name: 'month_end_enabled')  bool monthEndEnabled, @JsonKey(name: 'month_end_days_before')  int monthEndDaysBefore, @JsonKey(name: 'time_zone')  String timeZone)  $default,) {final _that = this;
switch (_that) {
case _NotificationSettingsDto():
return $default(_that.remindersEnabled,_that.reminderDays,_that.reminderTime,_that.reminderWeekInterval,_that.reminderWeekAnchor,_that.monthEndEnabled,_that.monthEndDaysBefore,_that.timeZone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'reminders_enabled')  bool remindersEnabled, @JsonKey(name: 'reminder_days')  List<int> reminderDays, @JsonKey(name: 'reminder_time')  String reminderTime, @JsonKey(name: 'reminder_week_interval')  int reminderWeekInterval, @JsonKey(name: 'reminder_week_anchor')  String reminderWeekAnchor, @JsonKey(name: 'month_end_enabled')  bool monthEndEnabled, @JsonKey(name: 'month_end_days_before')  int monthEndDaysBefore, @JsonKey(name: 'time_zone')  String timeZone)?  $default,) {final _that = this;
switch (_that) {
case _NotificationSettingsDto() when $default != null:
return $default(_that.remindersEnabled,_that.reminderDays,_that.reminderTime,_that.reminderWeekInterval,_that.reminderWeekAnchor,_that.monthEndEnabled,_that.monthEndDaysBefore,_that.timeZone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NotificationSettingsDto implements NotificationSettingsDto {
  const _NotificationSettingsDto({@JsonKey(name: 'reminders_enabled') required this.remindersEnabled, @JsonKey(name: 'reminder_days') required  List<int> reminderDays, @JsonKey(name: 'reminder_time') required this.reminderTime, @JsonKey(name: 'reminder_week_interval') required this.reminderWeekInterval, @JsonKey(name: 'reminder_week_anchor') required this.reminderWeekAnchor, @JsonKey(name: 'month_end_enabled') required this.monthEndEnabled, @JsonKey(name: 'month_end_days_before') required this.monthEndDaysBefore, @JsonKey(name: 'time_zone') required this.timeZone}): _reminderDays = reminderDays;
  factory _NotificationSettingsDto.fromJson(Map<String, dynamic> json) => _$NotificationSettingsDtoFromJson(json);

@override@JsonKey(name: 'reminders_enabled') final  bool remindersEnabled;
 final  List<int> _reminderDays;
@override@JsonKey(name: 'reminder_days') List<int> get reminderDays {
  if (_reminderDays is EqualUnmodifiableListView) return _reminderDays;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reminderDays);
}

/// "13:00"
@override@JsonKey(name: 'reminder_time') final  String reminderTime;
@override@JsonKey(name: 'reminder_week_interval') final  int reminderWeekInterval;
/// "2026-12-07"
@override@JsonKey(name: 'reminder_week_anchor') final  String reminderWeekAnchor;
@override@JsonKey(name: 'month_end_enabled') final  bool monthEndEnabled;
@override@JsonKey(name: 'month_end_days_before') final  int monthEndDaysBefore;
@override@JsonKey(name: 'time_zone') final  String timeZone;

/// Create a copy of NotificationSettingsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationSettingsDtoCopyWith<_NotificationSettingsDto> get copyWith => __$NotificationSettingsDtoCopyWithImpl<_NotificationSettingsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotificationSettingsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationSettingsDto&&(identical(other.remindersEnabled, remindersEnabled) || other.remindersEnabled == remindersEnabled)&&const DeepCollectionEquality().equals(other.reminderDays, _reminderDays)&&(identical(other.reminderTime, reminderTime) || other.reminderTime == reminderTime)&&(identical(other.reminderWeekInterval, reminderWeekInterval) || other.reminderWeekInterval == reminderWeekInterval)&&(identical(other.reminderWeekAnchor, reminderWeekAnchor) || other.reminderWeekAnchor == reminderWeekAnchor)&&(identical(other.monthEndEnabled, monthEndEnabled) || other.monthEndEnabled == monthEndEnabled)&&(identical(other.monthEndDaysBefore, monthEndDaysBefore) || other.monthEndDaysBefore == monthEndDaysBefore)&&(identical(other.timeZone, timeZone) || other.timeZone == timeZone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,remindersEnabled,const DeepCollectionEquality().hash(_reminderDays),reminderTime,reminderWeekInterval,reminderWeekAnchor,monthEndEnabled,monthEndDaysBefore,timeZone);
}

@override
String toString() {
    return 'NotificationSettingsDto(remindersEnabled: $remindersEnabled, reminderDays: $reminderDays, reminderTime: $reminderTime, reminderWeekInterval: $reminderWeekInterval, reminderWeekAnchor: $reminderWeekAnchor, monthEndEnabled: $monthEndEnabled, monthEndDaysBefore: $monthEndDaysBefore, timeZone: $timeZone)';
}


}

/// @nodoc
abstract mixin class _$NotificationSettingsDtoCopyWith<$Res> implements $NotificationSettingsDtoCopyWith<$Res> {
  factory _$NotificationSettingsDtoCopyWith(_NotificationSettingsDto value, $Res Function(_NotificationSettingsDto) _then) = __$NotificationSettingsDtoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'reminders_enabled') bool remindersEnabled,@JsonKey(name: 'reminder_days') List<int> reminderDays,@JsonKey(name: 'reminder_time') String reminderTime,@JsonKey(name: 'reminder_week_interval') int reminderWeekInterval,@JsonKey(name: 'reminder_week_anchor') String reminderWeekAnchor,@JsonKey(name: 'month_end_enabled') bool monthEndEnabled,@JsonKey(name: 'month_end_days_before') int monthEndDaysBefore,@JsonKey(name: 'time_zone') String timeZone
});




}
/// @nodoc
class __$NotificationSettingsDtoCopyWithImpl<$Res>
    implements _$NotificationSettingsDtoCopyWith<$Res> {
  __$NotificationSettingsDtoCopyWithImpl(this._self, this._then);

  final _NotificationSettingsDto _self;
  final $Res Function(_NotificationSettingsDto) _then;

/// Create a copy of NotificationSettingsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? remindersEnabled = null,Object? reminderDays = null,Object? reminderTime = null,Object? reminderWeekInterval = null,Object? reminderWeekAnchor = null,Object? monthEndEnabled = null,Object? monthEndDaysBefore = null,Object? timeZone = null,}) {
  return _then(_NotificationSettingsDto(
remindersEnabled: null == remindersEnabled ? _self.remindersEnabled : remindersEnabled // ignore: cast_nullable_to_non_nullable
as bool,reminderDays: null == reminderDays ? _self._reminderDays : reminderDays // ignore: cast_nullable_to_non_nullable
as List<int>,reminderTime: null == reminderTime ? _self.reminderTime : reminderTime // ignore: cast_nullable_to_non_nullable
as String,reminderWeekInterval: null == reminderWeekInterval ? _self.reminderWeekInterval : reminderWeekInterval // ignore: cast_nullable_to_non_nullable
as int,reminderWeekAnchor: null == reminderWeekAnchor ? _self.reminderWeekAnchor : reminderWeekAnchor // ignore: cast_nullable_to_non_nullable
as String,monthEndEnabled: null == monthEndEnabled ? _self.monthEndEnabled : monthEndEnabled // ignore: cast_nullable_to_non_nullable
as bool,monthEndDaysBefore: null == monthEndDaysBefore ? _self.monthEndDaysBefore : monthEndDaysBefore // ignore: cast_nullable_to_non_nullable
as int,timeZone: null == timeZone ? _self.timeZone : timeZone // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
