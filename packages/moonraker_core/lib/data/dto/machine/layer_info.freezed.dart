// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'layer_info.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LayerInfo implements DiagnosticableTreeMixin {

 int? get currentLayer; int? get totalLayer;
/// Create a copy of LayerInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LayerInfoCopyWith<LayerInfo> get copyWith => _$LayerInfoCopyWithImpl<LayerInfo>(this as LayerInfo, _$identity);

  /// Serializes this LayerInfo to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'LayerInfo'))
    ..add(DiagnosticsProperty('currentLayer', currentLayer))..add(DiagnosticsProperty('totalLayer', totalLayer));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LayerInfo&&(identical(other.currentLayer, currentLayer) || other.currentLayer == currentLayer)&&(identical(other.totalLayer, totalLayer) || other.totalLayer == totalLayer));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,currentLayer,totalLayer);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'LayerInfo(currentLayer: $currentLayer, totalLayer: $totalLayer)';
}


}

/// @nodoc
abstract mixin class $LayerInfoCopyWith<$Res>  {
  factory $LayerInfoCopyWith(LayerInfo value, $Res Function(LayerInfo) _then) = _$LayerInfoCopyWithImpl;
@useResult
$Res call({
 int? currentLayer, int? totalLayer
});




}
/// @nodoc
class _$LayerInfoCopyWithImpl<$Res>
    implements $LayerInfoCopyWith<$Res> {
  _$LayerInfoCopyWithImpl(this._self, this._then);

  final LayerInfo _self;
  final $Res Function(LayerInfo) _then;

/// Create a copy of LayerInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentLayer = freezed,Object? totalLayer = freezed,}) {
  return _then(_self.copyWith(
currentLayer: freezed == currentLayer ? _self.currentLayer : currentLayer // ignore: cast_nullable_to_non_nullable
as int?,totalLayer: freezed == totalLayer ? _self.totalLayer : totalLayer // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [LayerInfo].
extension LayerInfoPatterns on LayerInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LayerInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LayerInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LayerInfo value)  $default,){
final _that = this;
switch (_that) {
case _LayerInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LayerInfo value)?  $default,){
final _that = this;
switch (_that) {
case _LayerInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? currentLayer,  int? totalLayer)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LayerInfo() when $default != null:
return $default(_that.currentLayer,_that.totalLayer);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? currentLayer,  int? totalLayer)  $default,) {final _that = this;
switch (_that) {
case _LayerInfo():
return $default(_that.currentLayer,_that.totalLayer);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? currentLayer,  int? totalLayer)?  $default,) {final _that = this;
switch (_that) {
case _LayerInfo() when $default != null:
return $default(_that.currentLayer,_that.totalLayer);case _:
  return null;

}
}

}

/// @nodoc

@StringIntegerConverter()
@JsonSerializable(fieldRename: FieldRename.snake)
class _LayerInfo with DiagnosticableTreeMixin implements LayerInfo {
  const _LayerInfo({this.currentLayer, this.totalLayer});
  factory _LayerInfo.fromJson(Map<String, dynamic> json) => _$LayerInfoFromJson(json);

@override final  int? currentLayer;
@override final  int? totalLayer;

/// Create a copy of LayerInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LayerInfoCopyWith<_LayerInfo> get copyWith => __$LayerInfoCopyWithImpl<_LayerInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LayerInfoToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'LayerInfo'))
    ..add(DiagnosticsProperty('currentLayer', currentLayer))..add(DiagnosticsProperty('totalLayer', totalLayer));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LayerInfo&&(identical(other.currentLayer, currentLayer) || other.currentLayer == currentLayer)&&(identical(other.totalLayer, totalLayer) || other.totalLayer == totalLayer));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,currentLayer,totalLayer);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'LayerInfo(currentLayer: $currentLayer, totalLayer: $totalLayer)';
}


}

/// @nodoc
abstract mixin class _$LayerInfoCopyWith<$Res> implements $LayerInfoCopyWith<$Res> {
  factory _$LayerInfoCopyWith(_LayerInfo value, $Res Function(_LayerInfo) _then) = __$LayerInfoCopyWithImpl;
@override @useResult
$Res call({
 int? currentLayer, int? totalLayer
});




}
/// @nodoc
class __$LayerInfoCopyWithImpl<$Res>
    implements _$LayerInfoCopyWith<$Res> {
  __$LayerInfoCopyWithImpl(this._self, this._then);

  final _LayerInfo _self;
  final $Res Function(_LayerInfo) _then;

/// Create a copy of LayerInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentLayer = freezed,Object? totalLayer = freezed,}) {
  return _then(_LayerInfo(
currentLayer: freezed == currentLayer ? _self.currentLayer : currentLayer // ignore: cast_nullable_to_non_nullable
as int?,totalLayer: freezed == totalLayer ? _self.totalLayer : totalLayer // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
