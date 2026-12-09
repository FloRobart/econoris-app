// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'browser_push_subscription.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BrowserPushSubscription {

 String get endpoint;/// Public key of the browser, in base64url.
 String get p256dhKey;/// Secret shared with the browser, in base64url.
 String get authSecret;
/// Create a copy of BrowserPushSubscription
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BrowserPushSubscriptionCopyWith<BrowserPushSubscription> get copyWith => _$BrowserPushSubscriptionCopyWithImpl<BrowserPushSubscription>(this as BrowserPushSubscription, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BrowserPushSubscription;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BrowserPushSubscription&&(identical(other.endpoint, _this.endpoint) || other.endpoint == _this.endpoint)&&(identical(other.p256dhKey, _this.p256dhKey) || other.p256dhKey == _this.p256dhKey)&&(identical(other.authSecret, _this.authSecret) || other.authSecret == _this.authSecret));
}


@override
int get hashCode {
  final _this = this as BrowserPushSubscription;
  return Object.hash(runtimeType,_this.endpoint,_this.p256dhKey,_this.authSecret);
}

@override
String toString() {
  final _this = this as BrowserPushSubscription;
  return 'BrowserPushSubscription(endpoint: ${_this.endpoint}, p256dhKey: ${_this.p256dhKey}, authSecret: ${_this.authSecret})';
}


}

/// @nodoc
abstract mixin class $BrowserPushSubscriptionCopyWith<$Res>  {
  factory $BrowserPushSubscriptionCopyWith(BrowserPushSubscription value, $Res Function(BrowserPushSubscription) _then) = _$BrowserPushSubscriptionCopyWithImpl;
@useResult
$Res call({
 String endpoint, String p256dhKey, String authSecret
});




}
/// @nodoc
class _$BrowserPushSubscriptionCopyWithImpl<$Res>
    implements $BrowserPushSubscriptionCopyWith<$Res> {
  _$BrowserPushSubscriptionCopyWithImpl(this._self, this._then);

  final BrowserPushSubscription _self;
  final $Res Function(BrowserPushSubscription) _then;

/// Create a copy of BrowserPushSubscription
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? endpoint = null,Object? p256dhKey = null,Object? authSecret = null,}) {
  return _then(BrowserPushSubscription(
endpoint: null == endpoint ? _self.endpoint : endpoint // ignore: cast_nullable_to_non_nullable
as String,p256dhKey: null == p256dhKey ? _self.p256dhKey : p256dhKey // ignore: cast_nullable_to_non_nullable
as String,authSecret: null == authSecret ? _self.authSecret : authSecret // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BrowserPushSubscription].
extension BrowserPushSubscriptionPatterns on BrowserPushSubscription {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BrowserPushSubscription value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BrowserPushSubscription() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BrowserPushSubscription value)  $default,){
final _that = this;
switch (_that) {
case _BrowserPushSubscription():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BrowserPushSubscription value)?  $default,){
final _that = this;
switch (_that) {
case _BrowserPushSubscription() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String endpoint,  String p256dhKey,  String authSecret)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BrowserPushSubscription() when $default != null:
return $default(_that.endpoint,_that.p256dhKey,_that.authSecret);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String endpoint,  String p256dhKey,  String authSecret)  $default,) {final _that = this;
switch (_that) {
case _BrowserPushSubscription():
return $default(_that.endpoint,_that.p256dhKey,_that.authSecret);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String endpoint,  String p256dhKey,  String authSecret)?  $default,) {final _that = this;
switch (_that) {
case _BrowserPushSubscription() when $default != null:
return $default(_that.endpoint,_that.p256dhKey,_that.authSecret);case _:
  return null;

}
}

}

/// @nodoc


class _BrowserPushSubscription implements BrowserPushSubscription {
  const _BrowserPushSubscription({required this.endpoint, required this.p256dhKey, required this.authSecret});
  

@override final  String endpoint;
/// Public key of the browser, in base64url.
@override final  String p256dhKey;
/// Secret shared with the browser, in base64url.
@override final  String authSecret;

/// Create a copy of BrowserPushSubscription
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BrowserPushSubscriptionCopyWith<_BrowserPushSubscription> get copyWith => __$BrowserPushSubscriptionCopyWithImpl<_BrowserPushSubscription>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BrowserPushSubscription&&(identical(other.endpoint, endpoint) || other.endpoint == endpoint)&&(identical(other.p256dhKey, p256dhKey) || other.p256dhKey == p256dhKey)&&(identical(other.authSecret, authSecret) || other.authSecret == authSecret));
}


@override
int get hashCode {
    return Object.hash(runtimeType,endpoint,p256dhKey,authSecret);
}

@override
String toString() {
    return 'BrowserPushSubscription(endpoint: $endpoint, p256dhKey: $p256dhKey, authSecret: $authSecret)';
}


}

/// @nodoc
abstract mixin class _$BrowserPushSubscriptionCopyWith<$Res> implements $BrowserPushSubscriptionCopyWith<$Res> {
  factory _$BrowserPushSubscriptionCopyWith(_BrowserPushSubscription value, $Res Function(_BrowserPushSubscription) _then) = __$BrowserPushSubscriptionCopyWithImpl;
@override @useResult
$Res call({
 String endpoint, String p256dhKey, String authSecret
});




}
/// @nodoc
class __$BrowserPushSubscriptionCopyWithImpl<$Res>
    implements _$BrowserPushSubscriptionCopyWith<$Res> {
  __$BrowserPushSubscriptionCopyWithImpl(this._self, this._then);

  final _BrowserPushSubscription _self;
  final $Res Function(_BrowserPushSubscription) _then;

/// Create a copy of BrowserPushSubscription
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? endpoint = null,Object? p256dhKey = null,Object? authSecret = null,}) {
  return _then(_BrowserPushSubscription(
endpoint: null == endpoint ? _self.endpoint : endpoint // ignore: cast_nullable_to_non_nullable
as String,p256dhKey: null == p256dhKey ? _self.p256dhKey : p256dhKey // ignore: cast_nullable_to_non_nullable
as String,authSecret: null == authSecret ? _self.authSecret : authSecret // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
