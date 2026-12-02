// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'server_urls.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ServerUrls {

/// Address of the authentication API (FlorAccess), without trailing slash.
 String get authUrl;/// Address of the Econoris API, without trailing slash.
 String get dataUrl;
/// Create a copy of ServerUrls
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerUrlsCopyWith<ServerUrls> get copyWith => _$ServerUrlsCopyWithImpl<ServerUrls>(this as ServerUrls, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ServerUrls;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerUrls&&(identical(other.authUrl, _this.authUrl) || other.authUrl == _this.authUrl)&&(identical(other.dataUrl, _this.dataUrl) || other.dataUrl == _this.dataUrl));
}


@override
int get hashCode {
  final _this = this as ServerUrls;
  return Object.hash(runtimeType,_this.authUrl,_this.dataUrl);
}

@override
String toString() {
  final _this = this as ServerUrls;
  return 'ServerUrls(authUrl: ${_this.authUrl}, dataUrl: ${_this.dataUrl})';
}


}

/// @nodoc
abstract mixin class $ServerUrlsCopyWith<$Res>  {
  factory $ServerUrlsCopyWith(ServerUrls value, $Res Function(ServerUrls) _then) = _$ServerUrlsCopyWithImpl;
@useResult
$Res call({
 String authUrl, String dataUrl
});




}
/// @nodoc
class _$ServerUrlsCopyWithImpl<$Res>
    implements $ServerUrlsCopyWith<$Res> {
  _$ServerUrlsCopyWithImpl(this._self, this._then);

  final ServerUrls _self;
  final $Res Function(ServerUrls) _then;

/// Create a copy of ServerUrls
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? authUrl = null,Object? dataUrl = null,}) {
  return _then(ServerUrls(
authUrl: null == authUrl ? _self.authUrl : authUrl // ignore: cast_nullable_to_non_nullable
as String,dataUrl: null == dataUrl ? _self.dataUrl : dataUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ServerUrls].
extension ServerUrlsPatterns on ServerUrls {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServerUrls value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServerUrls() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServerUrls value)  $default,){
final _that = this;
switch (_that) {
case _ServerUrls():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServerUrls value)?  $default,){
final _that = this;
switch (_that) {
case _ServerUrls() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String authUrl,  String dataUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServerUrls() when $default != null:
return $default(_that.authUrl,_that.dataUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String authUrl,  String dataUrl)  $default,) {final _that = this;
switch (_that) {
case _ServerUrls():
return $default(_that.authUrl,_that.dataUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String authUrl,  String dataUrl)?  $default,) {final _that = this;
switch (_that) {
case _ServerUrls() when $default != null:
return $default(_that.authUrl,_that.dataUrl);case _:
  return null;

}
}

}

/// @nodoc


class _ServerUrls implements ServerUrls {
  const _ServerUrls({required this.authUrl, required this.dataUrl});
  

/// Address of the authentication API (FlorAccess), without trailing slash.
@override final  String authUrl;
/// Address of the Econoris API, without trailing slash.
@override final  String dataUrl;

/// Create a copy of ServerUrls
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServerUrlsCopyWith<_ServerUrls> get copyWith => __$ServerUrlsCopyWithImpl<_ServerUrls>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServerUrls&&(identical(other.authUrl, authUrl) || other.authUrl == authUrl)&&(identical(other.dataUrl, dataUrl) || other.dataUrl == dataUrl));
}


@override
int get hashCode {
    return Object.hash(runtimeType,authUrl,dataUrl);
}

@override
String toString() {
    return 'ServerUrls(authUrl: $authUrl, dataUrl: $dataUrl)';
}


}

/// @nodoc
abstract mixin class _$ServerUrlsCopyWith<$Res> implements $ServerUrlsCopyWith<$Res> {
  factory _$ServerUrlsCopyWith(_ServerUrls value, $Res Function(_ServerUrls) _then) = __$ServerUrlsCopyWithImpl;
@override @useResult
$Res call({
 String authUrl, String dataUrl
});




}
/// @nodoc
class __$ServerUrlsCopyWithImpl<$Res>
    implements _$ServerUrlsCopyWith<$Res> {
  __$ServerUrlsCopyWithImpl(this._self, this._then);

  final _ServerUrls _self;
  final $Res Function(_ServerUrls) _then;

/// Create a copy of ServerUrls
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? authUrl = null,Object? dataUrl = null,}) {
  return _then(_ServerUrls(
authUrl: null == authUrl ? _self.authUrl : authUrl // ignore: cast_nullable_to_non_nullable
as String,dataUrl: null == dataUrl ? _self.dataUrl : dataUrl // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
