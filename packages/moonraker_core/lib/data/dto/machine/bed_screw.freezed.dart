// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bed_screw.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BedScrew {

@JsonKey(name: 'is_active') bool get isActive; BedScrewMode? get state;@JsonKey(name: 'accepted_screws') int get acceptedScrews;@JsonKey(name: 'current_screw') int get currentScrew;
/// Create a copy of BedScrew
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BedScrewCopyWith<BedScrew> get copyWith => _$BedScrewCopyWithImpl<BedScrew>(this as BedScrew, _$identity);

  /// Serializes this BedScrew to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BedScrew&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.state, state) || other.state == state)&&(identical(other.acceptedScrews, acceptedScrews) || other.acceptedScrews == acceptedScrews)&&(identical(other.currentScrew, currentScrew) || other.currentScrew == currentScrew));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isActive,state,acceptedScrews,currentScrew);

@override
String toString() {
  return 'BedScrew(isActive: $isActive, state: $state, acceptedScrews: $acceptedScrews, currentScrew: $currentScrew)';
}


}

/// @nodoc
abstract mixin class $BedScrewCopyWith<$Res>  {
  factory $BedScrewCopyWith(BedScrew value, $Res Function(BedScrew) _then) = _$BedScrewCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'is_active') bool isActive, BedScrewMode? state,@JsonKey(name: 'accepted_screws') int acceptedScrews,@JsonKey(name: 'current_screw') int currentScrew
});




}
/// @nodoc
class _$BedScrewCopyWithImpl<$Res>
    implements $BedScrewCopyWith<$Res> {
  _$BedScrewCopyWithImpl(this._self, this._then);

  final BedScrew _self;
  final $Res Function(BedScrew) _then;

/// Create a copy of BedScrew
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isActive = null,Object? state = freezed,Object? acceptedScrews = null,Object? currentScrew = null,}) {
  return _then(_self.copyWith(
isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as BedScrewMode?,acceptedScrews: null == acceptedScrews ? _self.acceptedScrews : acceptedScrews // ignore: cast_nullable_to_non_nullable
as int,currentScrew: null == currentScrew ? _self.currentScrew : currentScrew // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [BedScrew].
extension BedScrewPatterns on BedScrew {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BedScrew value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BedScrew() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BedScrew value)  $default,){
final _that = this;
switch (_that) {
case _BedScrew():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BedScrew value)?  $default,){
final _that = this;
switch (_that) {
case _BedScrew() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'is_active')  bool isActive,  BedScrewMode? state, @JsonKey(name: 'accepted_screws')  int acceptedScrews, @JsonKey(name: 'current_screw')  int currentScrew)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BedScrew() when $default != null:
return $default(_that.isActive,_that.state,_that.acceptedScrews,_that.currentScrew);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'is_active')  bool isActive,  BedScrewMode? state, @JsonKey(name: 'accepted_screws')  int acceptedScrews, @JsonKey(name: 'current_screw')  int currentScrew)  $default,) {final _that = this;
switch (_that) {
case _BedScrew():
return $default(_that.isActive,_that.state,_that.acceptedScrews,_that.currentScrew);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'is_active')  bool isActive,  BedScrewMode? state, @JsonKey(name: 'accepted_screws')  int acceptedScrews, @JsonKey(name: 'current_screw')  int currentScrew)?  $default,) {final _that = this;
switch (_that) {
case _BedScrew() when $default != null:
return $default(_that.isActive,_that.state,_that.acceptedScrews,_that.currentScrew);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()
@StringIntegerConverter()
class _BedScrew implements BedScrew {
  const _BedScrew({@JsonKey(name: 'is_active') this.isActive = false, this.state, @JsonKey(name: 'accepted_screws') this.acceptedScrews = 0, @JsonKey(name: 'current_screw') this.currentScrew = 0});
  factory _BedScrew.fromJson(Map<String, dynamic> json) => _$BedScrewFromJson(json);

@override@JsonKey(name: 'is_active') final  bool isActive;
@override final  BedScrewMode? state;
@override@JsonKey(name: 'accepted_screws') final  int acceptedScrews;
@override@JsonKey(name: 'current_screw') final  int currentScrew;

/// Create a copy of BedScrew
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BedScrewCopyWith<_BedScrew> get copyWith => __$BedScrewCopyWithImpl<_BedScrew>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BedScrewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BedScrew&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.state, state) || other.state == state)&&(identical(other.acceptedScrews, acceptedScrews) || other.acceptedScrews == acceptedScrews)&&(identical(other.currentScrew, currentScrew) || other.currentScrew == currentScrew));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isActive,state,acceptedScrews,currentScrew);

@override
String toString() {
  return 'BedScrew(isActive: $isActive, state: $state, acceptedScrews: $acceptedScrews, currentScrew: $currentScrew)';
}


}

/// @nodoc
abstract mixin class _$BedScrewCopyWith<$Res> implements $BedScrewCopyWith<$Res> {
  factory _$BedScrewCopyWith(_BedScrew value, $Res Function(_BedScrew) _then) = __$BedScrewCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'is_active') bool isActive, BedScrewMode? state,@JsonKey(name: 'accepted_screws') int acceptedScrews,@JsonKey(name: 'current_screw') int currentScrew
});




}
/// @nodoc
class __$BedScrewCopyWithImpl<$Res>
    implements _$BedScrewCopyWith<$Res> {
  __$BedScrewCopyWithImpl(this._self, this._then);

  final _BedScrew _self;
  final $Res Function(_BedScrew) _then;

/// Create a copy of BedScrew
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isActive = null,Object? state = freezed,Object? acceptedScrews = null,Object? currentScrew = null,}) {
  return _then(_BedScrew(
isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as BedScrewMode?,acceptedScrews: null == acceptedScrews ? _self.acceptedScrews : acceptedScrews // ignore: cast_nullable_to_non_nullable
as int,currentScrew: null == currentScrew ? _self.currentScrew : currentScrew // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
