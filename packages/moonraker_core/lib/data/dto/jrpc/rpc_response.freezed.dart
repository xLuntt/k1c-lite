// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rpc_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
RpcResponse _$RpcResponseFromJson(
  Map<String, dynamic> json
) {
    return _RpcReponse.fromJson(
      json
    );
}

/// @nodoc
mixin _$RpcResponse {

 String get jsonrpc; int get id; Map<String, dynamic> get result;
/// Create a copy of RpcResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RpcResponseCopyWith<RpcResponse> get copyWith => _$RpcResponseCopyWithImpl<RpcResponse>(this as RpcResponse, _$identity);

  /// Serializes this RpcResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RpcResponse&&(identical(other.jsonrpc, jsonrpc) || other.jsonrpc == jsonrpc)&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.result, result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,jsonrpc,id,const DeepCollectionEquality().hash(result));

@override
String toString() {
  return 'RpcResponse(jsonrpc: $jsonrpc, id: $id, result: $result)';
}


}

/// @nodoc
abstract mixin class $RpcResponseCopyWith<$Res>  {
  factory $RpcResponseCopyWith(RpcResponse value, $Res Function(RpcResponse) _then) = _$RpcResponseCopyWithImpl;
@useResult
$Res call({
 String jsonrpc, int id, Map<String, dynamic> result
});




}
/// @nodoc
class _$RpcResponseCopyWithImpl<$Res>
    implements $RpcResponseCopyWith<$Res> {
  _$RpcResponseCopyWithImpl(this._self, this._then);

  final RpcResponse _self;
  final $Res Function(RpcResponse) _then;

/// Create a copy of RpcResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? jsonrpc = null,Object? id = null,Object? result = null,}) {
  return _then(_self.copyWith(
jsonrpc: null == jsonrpc ? _self.jsonrpc : jsonrpc // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [RpcResponse].
extension RpcResponsePatterns on RpcResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RpcReponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RpcReponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RpcReponse value)  $default,){
final _that = this;
switch (_that) {
case _RpcReponse():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RpcReponse value)?  $default,){
final _that = this;
switch (_that) {
case _RpcReponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String jsonrpc,  int id,  Map<String, dynamic> result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RpcReponse() when $default != null:
return $default(_that.jsonrpc,_that.id,_that.result);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String jsonrpc,  int id,  Map<String, dynamic> result)  $default,) {final _that = this;
switch (_that) {
case _RpcReponse():
return $default(_that.jsonrpc,_that.id,_that.result);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String jsonrpc,  int id,  Map<String, dynamic> result)?  $default,) {final _that = this;
switch (_that) {
case _RpcReponse() when $default != null:
return $default(_that.jsonrpc,_that.id,_that.result);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()
@StringIntegerConverter()
class _RpcReponse extends RpcResponse {
  const _RpcReponse({required this.jsonrpc, required this.id, required final  Map<String, dynamic> result}): _result = result,super._();
  factory _RpcReponse.fromJson(Map<String, dynamic> json) => _$RpcReponseFromJson(json);

@override final  String jsonrpc;
@override final  int id;
 final  Map<String, dynamic> _result;
@override Map<String, dynamic> get result {
  if (_result is EqualUnmodifiableMapView) return _result;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_result);
}


/// Create a copy of RpcResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RpcReponseCopyWith<_RpcReponse> get copyWith => __$RpcReponseCopyWithImpl<_RpcReponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RpcReponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RpcReponse&&(identical(other.jsonrpc, jsonrpc) || other.jsonrpc == jsonrpc)&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other._result, _result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,jsonrpc,id,const DeepCollectionEquality().hash(_result));

@override
String toString() {
  return 'RpcResponse(jsonrpc: $jsonrpc, id: $id, result: $result)';
}


}

/// @nodoc
abstract mixin class _$RpcReponseCopyWith<$Res> implements $RpcResponseCopyWith<$Res> {
  factory _$RpcReponseCopyWith(_RpcReponse value, $Res Function(_RpcReponse) _then) = __$RpcReponseCopyWithImpl;
@override @useResult
$Res call({
 String jsonrpc, int id, Map<String, dynamic> result
});




}
/// @nodoc
class __$RpcReponseCopyWithImpl<$Res>
    implements _$RpcReponseCopyWith<$Res> {
  __$RpcReponseCopyWithImpl(this._self, this._then);

  final _RpcReponse _self;
  final $Res Function(_RpcReponse) _then;

/// Create a copy of RpcResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? jsonrpc = null,Object? id = null,Object? result = null,}) {
  return _then(_RpcReponse(
jsonrpc: null == jsonrpc ? _self.jsonrpc : jsonrpc // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,result: null == result ? _self._result : result // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

// dart format on
