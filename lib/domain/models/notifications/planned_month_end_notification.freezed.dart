// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'planned_month_end_notification.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PlannedMonthEndNotification {

/// First day of the financial month whose end the notification announces.
 DateTime get monthStartDate;/// Day and time the notification is shown.
 DateTime get date;
/// Create a copy of PlannedMonthEndNotification
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlannedMonthEndNotificationCopyWith<PlannedMonthEndNotification> get copyWith => _$PlannedMonthEndNotificationCopyWithImpl<PlannedMonthEndNotification>(this as PlannedMonthEndNotification, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PlannedMonthEndNotification;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlannedMonthEndNotification&&(identical(other.monthStartDate, _this.monthStartDate) || other.monthStartDate == _this.monthStartDate)&&(identical(other.date, _this.date) || other.date == _this.date));
}


@override
int get hashCode {
  final _this = this as PlannedMonthEndNotification;
  return Object.hash(runtimeType,_this.monthStartDate,_this.date);
}

@override
String toString() {
  final _this = this as PlannedMonthEndNotification;
  return 'PlannedMonthEndNotification(monthStartDate: ${_this.monthStartDate}, date: ${_this.date})';
}


}

/// @nodoc
abstract mixin class $PlannedMonthEndNotificationCopyWith<$Res>  {
  factory $PlannedMonthEndNotificationCopyWith(PlannedMonthEndNotification value, $Res Function(PlannedMonthEndNotification) _then) = _$PlannedMonthEndNotificationCopyWithImpl;
@useResult
$Res call({
 DateTime monthStartDate, DateTime date
});




}
/// @nodoc
class _$PlannedMonthEndNotificationCopyWithImpl<$Res>
    implements $PlannedMonthEndNotificationCopyWith<$Res> {
  _$PlannedMonthEndNotificationCopyWithImpl(this._self, this._then);

  final PlannedMonthEndNotification _self;
  final $Res Function(PlannedMonthEndNotification) _then;

/// Create a copy of PlannedMonthEndNotification
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? monthStartDate = null,Object? date = null,}) {
  return _then(PlannedMonthEndNotification(
monthStartDate: null == monthStartDate ? _self.monthStartDate : monthStartDate // ignore: cast_nullable_to_non_nullable
as DateTime,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [PlannedMonthEndNotification].
extension PlannedMonthEndNotificationPatterns on PlannedMonthEndNotification {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlannedMonthEndNotification value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlannedMonthEndNotification() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlannedMonthEndNotification value)  $default,){
final _that = this;
switch (_that) {
case _PlannedMonthEndNotification():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlannedMonthEndNotification value)?  $default,){
final _that = this;
switch (_that) {
case _PlannedMonthEndNotification() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime monthStartDate,  DateTime date)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlannedMonthEndNotification() when $default != null:
return $default(_that.monthStartDate,_that.date);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime monthStartDate,  DateTime date)  $default,) {final _that = this;
switch (_that) {
case _PlannedMonthEndNotification():
return $default(_that.monthStartDate,_that.date);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime monthStartDate,  DateTime date)?  $default,) {final _that = this;
switch (_that) {
case _PlannedMonthEndNotification() when $default != null:
return $default(_that.monthStartDate,_that.date);case _:
  return null;

}
}

}

/// @nodoc


class _PlannedMonthEndNotification implements PlannedMonthEndNotification {
  const _PlannedMonthEndNotification({required this.monthStartDate, required this.date});
  

/// First day of the financial month whose end the notification announces.
@override final  DateTime monthStartDate;
/// Day and time the notification is shown.
@override final  DateTime date;

/// Create a copy of PlannedMonthEndNotification
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlannedMonthEndNotificationCopyWith<_PlannedMonthEndNotification> get copyWith => __$PlannedMonthEndNotificationCopyWithImpl<_PlannedMonthEndNotification>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlannedMonthEndNotification&&(identical(other.monthStartDate, monthStartDate) || other.monthStartDate == monthStartDate)&&(identical(other.date, date) || other.date == date));
}


@override
int get hashCode {
    return Object.hash(runtimeType,monthStartDate,date);
}

@override
String toString() {
    return 'PlannedMonthEndNotification(monthStartDate: $monthStartDate, date: $date)';
}


}

/// @nodoc
abstract mixin class _$PlannedMonthEndNotificationCopyWith<$Res> implements $PlannedMonthEndNotificationCopyWith<$Res> {
  factory _$PlannedMonthEndNotificationCopyWith(_PlannedMonthEndNotification value, $Res Function(_PlannedMonthEndNotification) _then) = __$PlannedMonthEndNotificationCopyWithImpl;
@override @useResult
$Res call({
 DateTime monthStartDate, DateTime date
});




}
/// @nodoc
class __$PlannedMonthEndNotificationCopyWithImpl<$Res>
    implements _$PlannedMonthEndNotificationCopyWith<$Res> {
  __$PlannedMonthEndNotificationCopyWithImpl(this._self, this._then);

  final _PlannedMonthEndNotification _self;
  final $Res Function(_PlannedMonthEndNotification) _then;

/// Create a copy of PlannedMonthEndNotification
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? monthStartDate = null,Object? date = null,}) {
  return _then(_PlannedMonthEndNotification(
monthStartDate: null == monthStartDate ? _self.monthStartDate : monthStartDate // ignore: cast_nullable_to_non_nullable
as DateTime,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
