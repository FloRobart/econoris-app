// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NotificationSettings {

 bool get remindersEnabled;/// Days of the reminders, from 1 (Monday) to 7 (Sunday), like [DateTime.weekday].
 List<int> get reminderDays;/// Time of the reminders, and of the notification of the end of the month.
 int get reminderHour; int get reminderMinute;/// The reminders come back every this number of weeks: 1 every week, 2 every other week...
 int get reminderWeekInterval;/// Monday of a week with reminders: the next ones come every [reminderWeekInterval] weeks from it.
 DateTime get reminderWeekAnchor; bool get monthEndEnabled;/// The notification of the end of the month comes this number of days before the next salary.
 int get monthEndDaysBefore;/// IANA time zone of the user, "Europe/Paris": the server sends the notifications of the browsers
/// at the times of this time zone.
 String get timeZone;
/// Create a copy of NotificationSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationSettingsCopyWith<NotificationSettings> get copyWith => _$NotificationSettingsCopyWithImpl<NotificationSettings>(this as NotificationSettings, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NotificationSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationSettings&&(identical(other.remindersEnabled, _this.remindersEnabled) || other.remindersEnabled == _this.remindersEnabled)&&const DeepCollectionEquality().equals(other.reminderDays, _this.reminderDays)&&(identical(other.reminderHour, _this.reminderHour) || other.reminderHour == _this.reminderHour)&&(identical(other.reminderMinute, _this.reminderMinute) || other.reminderMinute == _this.reminderMinute)&&(identical(other.reminderWeekInterval, _this.reminderWeekInterval) || other.reminderWeekInterval == _this.reminderWeekInterval)&&(identical(other.reminderWeekAnchor, _this.reminderWeekAnchor) || other.reminderWeekAnchor == _this.reminderWeekAnchor)&&(identical(other.monthEndEnabled, _this.monthEndEnabled) || other.monthEndEnabled == _this.monthEndEnabled)&&(identical(other.monthEndDaysBefore, _this.monthEndDaysBefore) || other.monthEndDaysBefore == _this.monthEndDaysBefore)&&(identical(other.timeZone, _this.timeZone) || other.timeZone == _this.timeZone));
}


@override
int get hashCode {
  final _this = this as NotificationSettings;
  return Object.hash(runtimeType,_this.remindersEnabled,const DeepCollectionEquality().hash(_this.reminderDays),_this.reminderHour,_this.reminderMinute,_this.reminderWeekInterval,_this.reminderWeekAnchor,_this.monthEndEnabled,_this.monthEndDaysBefore,_this.timeZone);
}

@override
String toString() {
  final _this = this as NotificationSettings;
  return 'NotificationSettings(remindersEnabled: ${_this.remindersEnabled}, reminderDays: ${_this.reminderDays}, reminderHour: ${_this.reminderHour}, reminderMinute: ${_this.reminderMinute}, reminderWeekInterval: ${_this.reminderWeekInterval}, reminderWeekAnchor: ${_this.reminderWeekAnchor}, monthEndEnabled: ${_this.monthEndEnabled}, monthEndDaysBefore: ${_this.monthEndDaysBefore}, timeZone: ${_this.timeZone})';
}


}

/// @nodoc
abstract mixin class $NotificationSettingsCopyWith<$Res>  {
  factory $NotificationSettingsCopyWith(NotificationSettings value, $Res Function(NotificationSettings) _then) = _$NotificationSettingsCopyWithImpl;
@useResult
$Res call({
 bool remindersEnabled, List<int> reminderDays, int reminderHour, int reminderMinute, int reminderWeekInterval, DateTime reminderWeekAnchor, bool monthEndEnabled, int monthEndDaysBefore, String timeZone
});




}
/// @nodoc
class _$NotificationSettingsCopyWithImpl<$Res>
    implements $NotificationSettingsCopyWith<$Res> {
  _$NotificationSettingsCopyWithImpl(this._self, this._then);

  final NotificationSettings _self;
  final $Res Function(NotificationSettings) _then;

/// Create a copy of NotificationSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? remindersEnabled = null,Object? reminderDays = null,Object? reminderHour = null,Object? reminderMinute = null,Object? reminderWeekInterval = null,Object? reminderWeekAnchor = null,Object? monthEndEnabled = null,Object? monthEndDaysBefore = null,Object? timeZone = null,}) {
  return _then(NotificationSettings(
remindersEnabled: null == remindersEnabled ? _self.remindersEnabled : remindersEnabled // ignore: cast_nullable_to_non_nullable
as bool,reminderDays: null == reminderDays ? _self.reminderDays : reminderDays // ignore: cast_nullable_to_non_nullable
as List<int>,reminderHour: null == reminderHour ? _self.reminderHour : reminderHour // ignore: cast_nullable_to_non_nullable
as int,reminderMinute: null == reminderMinute ? _self.reminderMinute : reminderMinute // ignore: cast_nullable_to_non_nullable
as int,reminderWeekInterval: null == reminderWeekInterval ? _self.reminderWeekInterval : reminderWeekInterval // ignore: cast_nullable_to_non_nullable
as int,reminderWeekAnchor: null == reminderWeekAnchor ? _self.reminderWeekAnchor : reminderWeekAnchor // ignore: cast_nullable_to_non_nullable
as DateTime,monthEndEnabled: null == monthEndEnabled ? _self.monthEndEnabled : monthEndEnabled // ignore: cast_nullable_to_non_nullable
as bool,monthEndDaysBefore: null == monthEndDaysBefore ? _self.monthEndDaysBefore : monthEndDaysBefore // ignore: cast_nullable_to_non_nullable
as int,timeZone: null == timeZone ? _self.timeZone : timeZone // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationSettings].
extension NotificationSettingsPatterns on NotificationSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationSettings value)  $default,){
final _that = this;
switch (_that) {
case _NotificationSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationSettings value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool remindersEnabled,  List<int> reminderDays,  int reminderHour,  int reminderMinute,  int reminderWeekInterval,  DateTime reminderWeekAnchor,  bool monthEndEnabled,  int monthEndDaysBefore,  String timeZone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationSettings() when $default != null:
return $default(_that.remindersEnabled,_that.reminderDays,_that.reminderHour,_that.reminderMinute,_that.reminderWeekInterval,_that.reminderWeekAnchor,_that.monthEndEnabled,_that.monthEndDaysBefore,_that.timeZone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool remindersEnabled,  List<int> reminderDays,  int reminderHour,  int reminderMinute,  int reminderWeekInterval,  DateTime reminderWeekAnchor,  bool monthEndEnabled,  int monthEndDaysBefore,  String timeZone)  $default,) {final _that = this;
switch (_that) {
case _NotificationSettings():
return $default(_that.remindersEnabled,_that.reminderDays,_that.reminderHour,_that.reminderMinute,_that.reminderWeekInterval,_that.reminderWeekAnchor,_that.monthEndEnabled,_that.monthEndDaysBefore,_that.timeZone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool remindersEnabled,  List<int> reminderDays,  int reminderHour,  int reminderMinute,  int reminderWeekInterval,  DateTime reminderWeekAnchor,  bool monthEndEnabled,  int monthEndDaysBefore,  String timeZone)?  $default,) {final _that = this;
switch (_that) {
case _NotificationSettings() when $default != null:
return $default(_that.remindersEnabled,_that.reminderDays,_that.reminderHour,_that.reminderMinute,_that.reminderWeekInterval,_that.reminderWeekAnchor,_that.monthEndEnabled,_that.monthEndDaysBefore,_that.timeZone);case _:
  return null;

}
}

}

/// @nodoc


class _NotificationSettings implements NotificationSettings {
  const _NotificationSettings({required this.remindersEnabled, required  List<int> reminderDays, required this.reminderHour, required this.reminderMinute, required this.reminderWeekInterval, required this.reminderWeekAnchor, required this.monthEndEnabled, required this.monthEndDaysBefore, required this.timeZone}): _reminderDays = reminderDays;
  

@override final  bool remindersEnabled;
/// Days of the reminders, from 1 (Monday) to 7 (Sunday), like [DateTime.weekday].
 final  List<int> _reminderDays;
/// Days of the reminders, from 1 (Monday) to 7 (Sunday), like [DateTime.weekday].
@override List<int> get reminderDays {
  if (_reminderDays is EqualUnmodifiableListView) return _reminderDays;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reminderDays);
}

/// Time of the reminders, and of the notification of the end of the month.
@override final  int reminderHour;
@override final  int reminderMinute;
/// The reminders come back every this number of weeks: 1 every week, 2 every other week...
@override final  int reminderWeekInterval;
/// Monday of a week with reminders: the next ones come every [reminderWeekInterval] weeks from it.
@override final  DateTime reminderWeekAnchor;
@override final  bool monthEndEnabled;
/// The notification of the end of the month comes this number of days before the next salary.
@override final  int monthEndDaysBefore;
/// IANA time zone of the user, "Europe/Paris": the server sends the notifications of the browsers
/// at the times of this time zone.
@override final  String timeZone;

/// Create a copy of NotificationSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationSettingsCopyWith<_NotificationSettings> get copyWith => __$NotificationSettingsCopyWithImpl<_NotificationSettings>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationSettings&&(identical(other.remindersEnabled, remindersEnabled) || other.remindersEnabled == remindersEnabled)&&const DeepCollectionEquality().equals(other.reminderDays, _reminderDays)&&(identical(other.reminderHour, reminderHour) || other.reminderHour == reminderHour)&&(identical(other.reminderMinute, reminderMinute) || other.reminderMinute == reminderMinute)&&(identical(other.reminderWeekInterval, reminderWeekInterval) || other.reminderWeekInterval == reminderWeekInterval)&&(identical(other.reminderWeekAnchor, reminderWeekAnchor) || other.reminderWeekAnchor == reminderWeekAnchor)&&(identical(other.monthEndEnabled, monthEndEnabled) || other.monthEndEnabled == monthEndEnabled)&&(identical(other.monthEndDaysBefore, monthEndDaysBefore) || other.monthEndDaysBefore == monthEndDaysBefore)&&(identical(other.timeZone, timeZone) || other.timeZone == timeZone));
}


@override
int get hashCode {
    return Object.hash(runtimeType,remindersEnabled,const DeepCollectionEquality().hash(_reminderDays),reminderHour,reminderMinute,reminderWeekInterval,reminderWeekAnchor,monthEndEnabled,monthEndDaysBefore,timeZone);
}

@override
String toString() {
    return 'NotificationSettings(remindersEnabled: $remindersEnabled, reminderDays: $reminderDays, reminderHour: $reminderHour, reminderMinute: $reminderMinute, reminderWeekInterval: $reminderWeekInterval, reminderWeekAnchor: $reminderWeekAnchor, monthEndEnabled: $monthEndEnabled, monthEndDaysBefore: $monthEndDaysBefore, timeZone: $timeZone)';
}


}

/// @nodoc
abstract mixin class _$NotificationSettingsCopyWith<$Res> implements $NotificationSettingsCopyWith<$Res> {
  factory _$NotificationSettingsCopyWith(_NotificationSettings value, $Res Function(_NotificationSettings) _then) = __$NotificationSettingsCopyWithImpl;
@override @useResult
$Res call({
 bool remindersEnabled, List<int> reminderDays, int reminderHour, int reminderMinute, int reminderWeekInterval, DateTime reminderWeekAnchor, bool monthEndEnabled, int monthEndDaysBefore, String timeZone
});




}
/// @nodoc
class __$NotificationSettingsCopyWithImpl<$Res>
    implements _$NotificationSettingsCopyWith<$Res> {
  __$NotificationSettingsCopyWithImpl(this._self, this._then);

  final _NotificationSettings _self;
  final $Res Function(_NotificationSettings) _then;

/// Create a copy of NotificationSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? remindersEnabled = null,Object? reminderDays = null,Object? reminderHour = null,Object? reminderMinute = null,Object? reminderWeekInterval = null,Object? reminderWeekAnchor = null,Object? monthEndEnabled = null,Object? monthEndDaysBefore = null,Object? timeZone = null,}) {
  return _then(_NotificationSettings(
remindersEnabled: null == remindersEnabled ? _self.remindersEnabled : remindersEnabled // ignore: cast_nullable_to_non_nullable
as bool,reminderDays: null == reminderDays ? _self._reminderDays : reminderDays // ignore: cast_nullable_to_non_nullable
as List<int>,reminderHour: null == reminderHour ? _self.reminderHour : reminderHour // ignore: cast_nullable_to_non_nullable
as int,reminderMinute: null == reminderMinute ? _self.reminderMinute : reminderMinute // ignore: cast_nullable_to_non_nullable
as int,reminderWeekInterval: null == reminderWeekInterval ? _self.reminderWeekInterval : reminderWeekInterval // ignore: cast_nullable_to_non_nullable
as int,reminderWeekAnchor: null == reminderWeekAnchor ? _self.reminderWeekAnchor : reminderWeekAnchor // ignore: cast_nullable_to_non_nullable
as DateTime,monthEndEnabled: null == monthEndEnabled ? _self.monthEndEnabled : monthEndEnabled // ignore: cast_nullable_to_non_nullable
as bool,monthEndDaysBefore: null == monthEndDaysBefore ? _self.monthEndDaysBefore : monthEndDaysBefore // ignore: cast_nullable_to_non_nullable
as int,timeZone: null == timeZone ? _self.timeZone : timeZone // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
