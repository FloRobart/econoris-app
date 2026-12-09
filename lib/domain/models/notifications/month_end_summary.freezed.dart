// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'month_end_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MonthEndSummary {

/// First day of the financial month: the day of the salary that starts it.
 DateTime get startDate;/// First day of the next financial month: the day of the next salary.
 DateTime get nextStartDate;/// The money left to spend: the incomes of the month minus its expenses.
 double get possibleExpenses;/// Whether the user noted an income in this month: without it, the money left to spend means nothing.
 bool get hasIncome;
/// Create a copy of MonthEndSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonthEndSummaryCopyWith<MonthEndSummary> get copyWith => _$MonthEndSummaryCopyWithImpl<MonthEndSummary>(this as MonthEndSummary, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MonthEndSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonthEndSummary&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.nextStartDate, _this.nextStartDate) || other.nextStartDate == _this.nextStartDate)&&(identical(other.possibleExpenses, _this.possibleExpenses) || other.possibleExpenses == _this.possibleExpenses)&&(identical(other.hasIncome, _this.hasIncome) || other.hasIncome == _this.hasIncome));
}


@override
int get hashCode {
  final _this = this as MonthEndSummary;
  return Object.hash(runtimeType,_this.startDate,_this.nextStartDate,_this.possibleExpenses,_this.hasIncome);
}

@override
String toString() {
  final _this = this as MonthEndSummary;
  return 'MonthEndSummary(startDate: ${_this.startDate}, nextStartDate: ${_this.nextStartDate}, possibleExpenses: ${_this.possibleExpenses}, hasIncome: ${_this.hasIncome})';
}


}

/// @nodoc
abstract mixin class $MonthEndSummaryCopyWith<$Res>  {
  factory $MonthEndSummaryCopyWith(MonthEndSummary value, $Res Function(MonthEndSummary) _then) = _$MonthEndSummaryCopyWithImpl;
@useResult
$Res call({
 DateTime startDate, DateTime nextStartDate, double possibleExpenses, bool hasIncome
});




}
/// @nodoc
class _$MonthEndSummaryCopyWithImpl<$Res>
    implements $MonthEndSummaryCopyWith<$Res> {
  _$MonthEndSummaryCopyWithImpl(this._self, this._then);

  final MonthEndSummary _self;
  final $Res Function(MonthEndSummary) _then;

/// Create a copy of MonthEndSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? startDate = null,Object? nextStartDate = null,Object? possibleExpenses = null,Object? hasIncome = null,}) {
  return _then(MonthEndSummary(
startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,nextStartDate: null == nextStartDate ? _self.nextStartDate : nextStartDate // ignore: cast_nullable_to_non_nullable
as DateTime,possibleExpenses: null == possibleExpenses ? _self.possibleExpenses : possibleExpenses // ignore: cast_nullable_to_non_nullable
as double,hasIncome: null == hasIncome ? _self.hasIncome : hasIncome // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MonthEndSummary].
extension MonthEndSummaryPatterns on MonthEndSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonthEndSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonthEndSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonthEndSummary value)  $default,){
final _that = this;
switch (_that) {
case _MonthEndSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonthEndSummary value)?  $default,){
final _that = this;
switch (_that) {
case _MonthEndSummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime startDate,  DateTime nextStartDate,  double possibleExpenses,  bool hasIncome)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonthEndSummary() when $default != null:
return $default(_that.startDate,_that.nextStartDate,_that.possibleExpenses,_that.hasIncome);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime startDate,  DateTime nextStartDate,  double possibleExpenses,  bool hasIncome)  $default,) {final _that = this;
switch (_that) {
case _MonthEndSummary():
return $default(_that.startDate,_that.nextStartDate,_that.possibleExpenses,_that.hasIncome);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime startDate,  DateTime nextStartDate,  double possibleExpenses,  bool hasIncome)?  $default,) {final _that = this;
switch (_that) {
case _MonthEndSummary() when $default != null:
return $default(_that.startDate,_that.nextStartDate,_that.possibleExpenses,_that.hasIncome);case _:
  return null;

}
}

}

/// @nodoc


class _MonthEndSummary implements MonthEndSummary {
  const _MonthEndSummary({required this.startDate, required this.nextStartDate, required this.possibleExpenses, required this.hasIncome});
  

/// First day of the financial month: the day of the salary that starts it.
@override final  DateTime startDate;
/// First day of the next financial month: the day of the next salary.
@override final  DateTime nextStartDate;
/// The money left to spend: the incomes of the month minus its expenses.
@override final  double possibleExpenses;
/// Whether the user noted an income in this month: without it, the money left to spend means nothing.
@override final  bool hasIncome;

/// Create a copy of MonthEndSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonthEndSummaryCopyWith<_MonthEndSummary> get copyWith => __$MonthEndSummaryCopyWithImpl<_MonthEndSummary>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonthEndSummary&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.nextStartDate, nextStartDate) || other.nextStartDate == nextStartDate)&&(identical(other.possibleExpenses, possibleExpenses) || other.possibleExpenses == possibleExpenses)&&(identical(other.hasIncome, hasIncome) || other.hasIncome == hasIncome));
}


@override
int get hashCode {
    return Object.hash(runtimeType,startDate,nextStartDate,possibleExpenses,hasIncome);
}

@override
String toString() {
    return 'MonthEndSummary(startDate: $startDate, nextStartDate: $nextStartDate, possibleExpenses: $possibleExpenses, hasIncome: $hasIncome)';
}


}

/// @nodoc
abstract mixin class _$MonthEndSummaryCopyWith<$Res> implements $MonthEndSummaryCopyWith<$Res> {
  factory _$MonthEndSummaryCopyWith(_MonthEndSummary value, $Res Function(_MonthEndSummary) _then) = __$MonthEndSummaryCopyWithImpl;
@override @useResult
$Res call({
 DateTime startDate, DateTime nextStartDate, double possibleExpenses, bool hasIncome
});




}
/// @nodoc
class __$MonthEndSummaryCopyWithImpl<$Res>
    implements _$MonthEndSummaryCopyWith<$Res> {
  __$MonthEndSummaryCopyWithImpl(this._self, this._then);

  final _MonthEndSummary _self;
  final $Res Function(_MonthEndSummary) _then;

/// Create a copy of MonthEndSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? startDate = null,Object? nextStartDate = null,Object? possibleExpenses = null,Object? hasIncome = null,}) {
  return _then(_MonthEndSummary(
startDate: null == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime,nextStartDate: null == nextStartDate ? _self.nextStartDate : nextStartDate // ignore: cast_nullable_to_non_nullable
as DateTime,possibleExpenses: null == possibleExpenses ? _self.possibleExpenses : possibleExpenses // ignore: cast_nullable_to_non_nullable
as double,hasIncome: null == hasIncome ? _self.hasIncome : hasIncome // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
