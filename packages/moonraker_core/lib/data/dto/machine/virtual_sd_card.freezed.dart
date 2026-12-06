// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'virtual_sd_card.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VirtualSdCard {

 double get progress;@JsonKey(name: 'is_active') bool get isActive;@JsonKey(name: 'file_position') int get filePosition;/// Creality nexusp extension: current layer, -1 while preparing / unknown (K1C Lite).
 int get layer;
/// Create a copy of VirtualSdCard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VirtualSdCardCopyWith<VirtualSdCard> get copyWith => _$VirtualSdCardCopyWithImpl<VirtualSdCard>(this as VirtualSdCard, _$identity);

  /// Serializes this VirtualSdCard to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VirtualSdCard&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.filePosition, filePosition) || other.filePosition == filePosition)&&(identical(other.layer, layer) || other.layer == layer));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,progress,isActive,filePosition,layer);

@override
String toString() {
  return 'VirtualSdCard(progress: $progress, isActive: $isActive, filePosition: $filePosition, layer: $layer)';
}


}

/// @nodoc
abstract mixin class $VirtualSdCardCopyWith<$Res>  {
  factory $VirtualSdCardCopyWith(VirtualSdCard value, $Res Function(VirtualSdCard) _then) = _$VirtualSdCardCopyWithImpl;
@useResult
$Res call({
 double progress,@JsonKey(name: 'is_active') bool isActive,@JsonKey(name: 'file_position') int filePosition, int layer
});




}
/// @nodoc
class _$VirtualSdCardCopyWithImpl<$Res>
    implements $VirtualSdCardCopyWith<$Res> {
  _$VirtualSdCardCopyWithImpl(this._self, this._then);

  final VirtualSdCard _self;
  final $Res Function(VirtualSdCard) _then;

/// Create a copy of VirtualSdCard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? progress = null,Object? isActive = null,Object? filePosition = null,Object? layer = null,}) {
  return _then(_self.copyWith(
progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,filePosition: null == filePosition ? _self.filePosition : filePosition // ignore: cast_nullable_to_non_nullable
as int,layer: null == layer ? _self.layer : layer // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [VirtualSdCard].
extension VirtualSdCardPatterns on VirtualSdCard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VirtualSdCard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VirtualSdCard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VirtualSdCard value)  $default,){
final _that = this;
switch (_that) {
case _VirtualSdCard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VirtualSdCard value)?  $default,){
final _that = this;
switch (_that) {
case _VirtualSdCard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double progress, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'file_position')  int filePosition,  int layer)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VirtualSdCard() when $default != null:
return $default(_that.progress,_that.isActive,_that.filePosition,_that.layer);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double progress, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'file_position')  int filePosition,  int layer)  $default,) {final _that = this;
switch (_that) {
case _VirtualSdCard():
return $default(_that.progress,_that.isActive,_that.filePosition,_that.layer);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double progress, @JsonKey(name: 'is_active')  bool isActive, @JsonKey(name: 'file_position')  int filePosition,  int layer)?  $default,) {final _that = this;
switch (_that) {
case _VirtualSdCard() when $default != null:
return $default(_that.progress,_that.isActive,_that.filePosition,_that.layer);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()
@StringIntegerConverter()
@StringDoubleConverter()
class _VirtualSdCard implements VirtualSdCard {
  const _VirtualSdCard({this.progress = 0, @JsonKey(name: 'is_active') this.isActive = false, @JsonKey(name: 'file_position') this.filePosition = 0, this.layer = -1});
  factory _VirtualSdCard.fromJson(Map<String, dynamic> json) => _$VirtualSdCardFromJson(json);

@override@JsonKey() final  double progress;
@override@JsonKey(name: 'is_active') final  bool isActive;
@override@JsonKey(name: 'file_position') final  int filePosition;
/// Creality nexusp extension: current layer, -1 while preparing / unknown (K1C Lite).
@override@JsonKey() final  int layer;

/// Create a copy of VirtualSdCard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VirtualSdCardCopyWith<_VirtualSdCard> get copyWith => __$VirtualSdCardCopyWithImpl<_VirtualSdCard>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VirtualSdCardToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VirtualSdCard&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.filePosition, filePosition) || other.filePosition == filePosition)&&(identical(other.layer, layer) || other.layer == layer));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,progress,isActive,filePosition,layer);

@override
String toString() {
  return 'VirtualSdCard(progress: $progress, isActive: $isActive, filePosition: $filePosition, layer: $layer)';
}


}

/// @nodoc
abstract mixin class _$VirtualSdCardCopyWith<$Res> implements $VirtualSdCardCopyWith<$Res> {
  factory _$VirtualSdCardCopyWith(_VirtualSdCard value, $Res Function(_VirtualSdCard) _then) = __$VirtualSdCardCopyWithImpl;
@override @useResult
$Res call({
 double progress,@JsonKey(name: 'is_active') bool isActive,@JsonKey(name: 'file_position') int filePosition, int layer
});




}
/// @nodoc
class __$VirtualSdCardCopyWithImpl<$Res>
    implements _$VirtualSdCardCopyWith<$Res> {
  __$VirtualSdCardCopyWithImpl(this._self, this._then);

  final _VirtualSdCard _self;
  final $Res Function(_VirtualSdCard) _then;

/// Create a copy of VirtualSdCard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? progress = null,Object? isActive = null,Object? filePosition = null,Object? layer = null,}) {
  return _then(_VirtualSdCard(
progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,filePosition: null == filePosition ? _self.filePosition : filePosition // ignore: cast_nullable_to_non_nullable
as int,layer: null == layer ? _self.layer : layer // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
