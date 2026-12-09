// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'device_notification_plan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DeviceNotificationPlan {

 List<DeviceNotification> get notifications;/// The notification of the end of the month to remember, null to forget it.
 PlannedMonthEndNotification? get plannedMonthEnd;
/// Create a copy of DeviceNotificationPlan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceNotificationPlanCopyWith<DeviceNotificationPlan> get copyWith => _$DeviceNotificationPlanCopyWithImpl<DeviceNotificationPlan>(this as DeviceNotificationPlan, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DeviceNotificationPlan;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceNotificationPlan&&const DeepCollectionEquality().equals(other.notifications, _this.notifications)&&(identical(other.plannedMonthEnd, _this.plannedMonthEnd) || other.plannedMonthEnd == _this.plannedMonthEnd));
}


@override
int get hashCode {
  final _this = this as DeviceNotificationPlan;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.notifications),_this.plannedMonthEnd);
}

@override
String toString() {
  final _this = this as DeviceNotificationPlan;
  return 'DeviceNotificationPlan(notifications: ${_this.notifications}, plannedMonthEnd: ${_this.plannedMonthEnd})';
}


}

/// @nodoc
abstract mixin class $DeviceNotificationPlanCopyWith<$Res>  {
  factory $DeviceNotificationPlanCopyWith(DeviceNotificationPlan value, $Res Function(DeviceNotificationPlan) _then) = _$DeviceNotificationPlanCopyWithImpl;
@useResult
$Res call({
 List<DeviceNotification> notifications, PlannedMonthEndNotification? plannedMonthEnd
});


$PlannedMonthEndNotificationCopyWith<$Res>? get plannedMonthEnd;

}
/// @nodoc
class _$DeviceNotificationPlanCopyWithImpl<$Res>
    implements $DeviceNotificationPlanCopyWith<$Res> {
  _$DeviceNotificationPlanCopyWithImpl(this._self, this._then);

  final DeviceNotificationPlan _self;
  final $Res Function(DeviceNotificationPlan) _then;

/// Create a copy of DeviceNotificationPlan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? notifications = null,Object? plannedMonthEnd = freezed,}) {
  return _then(DeviceNotificationPlan(
notifications: null == notifications ? _self.notifications : notifications // ignore: cast_nullable_to_non_nullable
as List<DeviceNotification>,plannedMonthEnd: freezed == plannedMonthEnd ? _self.plannedMonthEnd : plannedMonthEnd // ignore: cast_nullable_to_non_nullable
as PlannedMonthEndNotification?,
  ));
}
/// Create a copy of DeviceNotificationPlan
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlannedMonthEndNotificationCopyWith<$Res>? get plannedMonthEnd {
    if (_self.plannedMonthEnd == null) {
    return null;
  }

  return $PlannedMonthEndNotificationCopyWith<$Res>(_self.plannedMonthEnd!, (value) {
    return _then(_self.copyWith(plannedMonthEnd: value));
  });
}
}


/// Adds pattern-matching-related methods to [DeviceNotificationPlan].
extension DeviceNotificationPlanPatterns on DeviceNotificationPlan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeviceNotificationPlan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeviceNotificationPlan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceNotificationPlan value)  $default,){
final _that = this;
switch (_that) {
case _DeviceNotificationPlan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceNotificationPlan value)?  $default,){
final _that = this;
switch (_that) {
case _DeviceNotificationPlan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<DeviceNotification> notifications,  PlannedMonthEndNotification? plannedMonthEnd)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeviceNotificationPlan() when $default != null:
return $default(_that.notifications,_that.plannedMonthEnd);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<DeviceNotification> notifications,  PlannedMonthEndNotification? plannedMonthEnd)  $default,) {final _that = this;
switch (_that) {
case _DeviceNotificationPlan():
return $default(_that.notifications,_that.plannedMonthEnd);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<DeviceNotification> notifications,  PlannedMonthEndNotification? plannedMonthEnd)?  $default,) {final _that = this;
switch (_that) {
case _DeviceNotificationPlan() when $default != null:
return $default(_that.notifications,_that.plannedMonthEnd);case _:
  return null;

}
}

}

/// @nodoc


class _DeviceNotificationPlan implements DeviceNotificationPlan {
  const _DeviceNotificationPlan({required  List<DeviceNotification> notifications, required this.plannedMonthEnd}): _notifications = notifications;
  

 final  List<DeviceNotification> _notifications;
@override List<DeviceNotification> get notifications {
  if (_notifications is EqualUnmodifiableListView) return _notifications;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_notifications);
}

/// The notification of the end of the month to remember, null to forget it.
@override final  PlannedMonthEndNotification? plannedMonthEnd;

/// Create a copy of DeviceNotificationPlan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeviceNotificationPlanCopyWith<_DeviceNotificationPlan> get copyWith => __$DeviceNotificationPlanCopyWithImpl<_DeviceNotificationPlan>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeviceNotificationPlan&&const DeepCollectionEquality().equals(other.notifications, _notifications)&&(identical(other.plannedMonthEnd, plannedMonthEnd) || other.plannedMonthEnd == plannedMonthEnd));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_notifications),plannedMonthEnd);
}

@override
String toString() {
    return 'DeviceNotificationPlan(notifications: $notifications, plannedMonthEnd: $plannedMonthEnd)';
}


}

/// @nodoc
abstract mixin class _$DeviceNotificationPlanCopyWith<$Res> implements $DeviceNotificationPlanCopyWith<$Res> {
  factory _$DeviceNotificationPlanCopyWith(_DeviceNotificationPlan value, $Res Function(_DeviceNotificationPlan) _then) = __$DeviceNotificationPlanCopyWithImpl;
@override @useResult
$Res call({
 List<DeviceNotification> notifications, PlannedMonthEndNotification? plannedMonthEnd
});


@override $PlannedMonthEndNotificationCopyWith<$Res>? get plannedMonthEnd;

}
/// @nodoc
class __$DeviceNotificationPlanCopyWithImpl<$Res>
    implements _$DeviceNotificationPlanCopyWith<$Res> {
  __$DeviceNotificationPlanCopyWithImpl(this._self, this._then);

  final _DeviceNotificationPlan _self;
  final $Res Function(_DeviceNotificationPlan) _then;

/// Create a copy of DeviceNotificationPlan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? notifications = null,Object? plannedMonthEnd = freezed,}) {
  return _then(_DeviceNotificationPlan(
notifications: null == notifications ? _self._notifications : notifications // ignore: cast_nullable_to_non_nullable
as List<DeviceNotification>,plannedMonthEnd: freezed == plannedMonthEnd ? _self.plannedMonthEnd : plannedMonthEnd // ignore: cast_nullable_to_non_nullable
as PlannedMonthEndNotification?,
  ));
}

/// Create a copy of DeviceNotificationPlan
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlannedMonthEndNotificationCopyWith<$Res>? get plannedMonthEnd {
    if (_self.plannedMonthEnd == null) {
    return null;
  }

  return $PlannedMonthEndNotificationCopyWith<$Res>(_self.plannedMonthEnd!, (value) {
    return _then(_self.copyWith(plannedMonthEnd: value));
  });
}
}

// dart format on
