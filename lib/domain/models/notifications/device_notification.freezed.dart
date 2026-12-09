// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'device_notification.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DeviceNotification {

/// A notification replaces the shown notification that has the same identifier.
 int get id; DeviceNotificationChannel get channel;/// Day and time of the notification, in the time of the device.
 DateTime get date;/// Whether the notification comes back every week, on the same day at the same time.
 bool get repeatsWeekly; NotificationMessage get message;
/// Create a copy of DeviceNotification
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceNotificationCopyWith<DeviceNotification> get copyWith => _$DeviceNotificationCopyWithImpl<DeviceNotification>(this as DeviceNotification, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DeviceNotification;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceNotification&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.channel, _this.channel) || other.channel == _this.channel)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.repeatsWeekly, _this.repeatsWeekly) || other.repeatsWeekly == _this.repeatsWeekly)&&(identical(other.message, _this.message) || other.message == _this.message));
}


@override
int get hashCode {
  final _this = this as DeviceNotification;
  return Object.hash(runtimeType,_this.id,_this.channel,_this.date,_this.repeatsWeekly,_this.message);
}

@override
String toString() {
  final _this = this as DeviceNotification;
  return 'DeviceNotification(id: ${_this.id}, channel: ${_this.channel}, date: ${_this.date}, repeatsWeekly: ${_this.repeatsWeekly}, message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $DeviceNotificationCopyWith<$Res>  {
  factory $DeviceNotificationCopyWith(DeviceNotification value, $Res Function(DeviceNotification) _then) = _$DeviceNotificationCopyWithImpl;
@useResult
$Res call({
 int id, DeviceNotificationChannel channel, DateTime date, bool repeatsWeekly, NotificationMessage message
});


$NotificationMessageCopyWith<$Res> get message;

}
/// @nodoc
class _$DeviceNotificationCopyWithImpl<$Res>
    implements $DeviceNotificationCopyWith<$Res> {
  _$DeviceNotificationCopyWithImpl(this._self, this._then);

  final DeviceNotification _self;
  final $Res Function(DeviceNotification) _then;

/// Create a copy of DeviceNotification
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? channel = null,Object? date = null,Object? repeatsWeekly = null,Object? message = null,}) {
  return _then(DeviceNotification(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,channel: null == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as DeviceNotificationChannel,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,repeatsWeekly: null == repeatsWeekly ? _self.repeatsWeekly : repeatsWeekly // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as NotificationMessage,
  ));
}
/// Create a copy of DeviceNotification
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationMessageCopyWith<$Res> get message {
  
  return $NotificationMessageCopyWith<$Res>(_self.message, (value) {
    return _then(_self.copyWith(message: value));
  });
}
}


/// Adds pattern-matching-related methods to [DeviceNotification].
extension DeviceNotificationPatterns on DeviceNotification {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeviceNotification value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeviceNotification() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceNotification value)  $default,){
final _that = this;
switch (_that) {
case _DeviceNotification():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceNotification value)?  $default,){
final _that = this;
switch (_that) {
case _DeviceNotification() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  DeviceNotificationChannel channel,  DateTime date,  bool repeatsWeekly,  NotificationMessage message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeviceNotification() when $default != null:
return $default(_that.id,_that.channel,_that.date,_that.repeatsWeekly,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  DeviceNotificationChannel channel,  DateTime date,  bool repeatsWeekly,  NotificationMessage message)  $default,) {final _that = this;
switch (_that) {
case _DeviceNotification():
return $default(_that.id,_that.channel,_that.date,_that.repeatsWeekly,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  DeviceNotificationChannel channel,  DateTime date,  bool repeatsWeekly,  NotificationMessage message)?  $default,) {final _that = this;
switch (_that) {
case _DeviceNotification() when $default != null:
return $default(_that.id,_that.channel,_that.date,_that.repeatsWeekly,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _DeviceNotification implements DeviceNotification {
  const _DeviceNotification({required this.id, required this.channel, required this.date, this.repeatsWeekly = false, required this.message});
  

/// A notification replaces the shown notification that has the same identifier.
@override final  int id;
@override final  DeviceNotificationChannel channel;
/// Day and time of the notification, in the time of the device.
@override final  DateTime date;
/// Whether the notification comes back every week, on the same day at the same time.
@override@JsonKey() final  bool repeatsWeekly;
@override final  NotificationMessage message;

/// Create a copy of DeviceNotification
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeviceNotificationCopyWith<_DeviceNotification> get copyWith => __$DeviceNotificationCopyWithImpl<_DeviceNotification>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeviceNotification&&(identical(other.id, id) || other.id == id)&&(identical(other.channel, channel) || other.channel == channel)&&(identical(other.date, date) || other.date == date)&&(identical(other.repeatsWeekly, repeatsWeekly) || other.repeatsWeekly == repeatsWeekly)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,channel,date,repeatsWeekly,message);
}

@override
String toString() {
    return 'DeviceNotification(id: $id, channel: $channel, date: $date, repeatsWeekly: $repeatsWeekly, message: $message)';
}


}

/// @nodoc
abstract mixin class _$DeviceNotificationCopyWith<$Res> implements $DeviceNotificationCopyWith<$Res> {
  factory _$DeviceNotificationCopyWith(_DeviceNotification value, $Res Function(_DeviceNotification) _then) = __$DeviceNotificationCopyWithImpl;
@override @useResult
$Res call({
 int id, DeviceNotificationChannel channel, DateTime date, bool repeatsWeekly, NotificationMessage message
});


@override $NotificationMessageCopyWith<$Res> get message;

}
/// @nodoc
class __$DeviceNotificationCopyWithImpl<$Res>
    implements _$DeviceNotificationCopyWith<$Res> {
  __$DeviceNotificationCopyWithImpl(this._self, this._then);

  final _DeviceNotification _self;
  final $Res Function(_DeviceNotification) _then;

/// Create a copy of DeviceNotification
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? channel = null,Object? date = null,Object? repeatsWeekly = null,Object? message = null,}) {
  return _then(_DeviceNotification(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,channel: null == channel ? _self.channel : channel // ignore: cast_nullable_to_non_nullable
as DeviceNotificationChannel,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,repeatsWeekly: null == repeatsWeekly ? _self.repeatsWeekly : repeatsWeekly // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as NotificationMessage,
  ));
}

/// Create a copy of DeviceNotification
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotificationMessageCopyWith<$Res> get message {
  
  return $NotificationMessageCopyWith<$Res>(_self.message, (value) {
    return _then(_self.copyWith(message: value));
  });
}
}

// dart format on
