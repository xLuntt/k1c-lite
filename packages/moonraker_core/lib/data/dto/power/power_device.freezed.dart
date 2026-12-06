// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'power_device.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PowerDevice {

@JsonKey(name: 'device') String get name; PowerState get status;@JsonKey(unknownEnumValue: PowerDeviceType.gpio) PowerDeviceType get type;@JsonKey(name: 'locked_while_printing') bool get lockedWhilePrinting;
/// Create a copy of PowerDevice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PowerDeviceCopyWith<PowerDevice> get copyWith => _$PowerDeviceCopyWithImpl<PowerDevice>(this as PowerDevice, _$identity);

  /// Serializes this PowerDevice to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PowerDevice&&(identical(other.name, name) || other.name == name)&&(identical(other.status, status) || other.status == status)&&(identical(other.type, type) || other.type == type)&&(identical(other.lockedWhilePrinting, lockedWhilePrinting) || other.lockedWhilePrinting == lockedWhilePrinting));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,status,type,lockedWhilePrinting);

@override
String toString() {
  return 'PowerDevice(name: $name, status: $status, type: $type, lockedWhilePrinting: $lockedWhilePrinting)';
}


}

/// @nodoc
abstract mixin class $PowerDeviceCopyWith<$Res>  {
  factory $PowerDeviceCopyWith(PowerDevice value, $Res Function(PowerDevice) _then) = _$PowerDeviceCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'device') String name, PowerState status,@JsonKey(unknownEnumValue: PowerDeviceType.gpio) PowerDeviceType type,@JsonKey(name: 'locked_while_printing') bool lockedWhilePrinting
});




}
/// @nodoc
class _$PowerDeviceCopyWithImpl<$Res>
    implements $PowerDeviceCopyWith<$Res> {
  _$PowerDeviceCopyWithImpl(this._self, this._then);

  final PowerDevice _self;
  final $Res Function(PowerDevice) _then;

/// Create a copy of PowerDevice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? status = null,Object? type = null,Object? lockedWhilePrinting = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PowerState,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as PowerDeviceType,lockedWhilePrinting: null == lockedWhilePrinting ? _self.lockedWhilePrinting : lockedWhilePrinting // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PowerDevice].
extension PowerDevicePatterns on PowerDevice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PowerDevice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PowerDevice() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PowerDevice value)  $default,){
final _that = this;
switch (_that) {
case _PowerDevice():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PowerDevice value)?  $default,){
final _that = this;
switch (_that) {
case _PowerDevice() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'device')  String name,  PowerState status, @JsonKey(unknownEnumValue: PowerDeviceType.gpio)  PowerDeviceType type, @JsonKey(name: 'locked_while_printing')  bool lockedWhilePrinting)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PowerDevice() when $default != null:
return $default(_that.name,_that.status,_that.type,_that.lockedWhilePrinting);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'device')  String name,  PowerState status, @JsonKey(unknownEnumValue: PowerDeviceType.gpio)  PowerDeviceType type, @JsonKey(name: 'locked_while_printing')  bool lockedWhilePrinting)  $default,) {final _that = this;
switch (_that) {
case _PowerDevice():
return $default(_that.name,_that.status,_that.type,_that.lockedWhilePrinting);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'device')  String name,  PowerState status, @JsonKey(unknownEnumValue: PowerDeviceType.gpio)  PowerDeviceType type, @JsonKey(name: 'locked_while_printing')  bool lockedWhilePrinting)?  $default,) {final _that = this;
switch (_that) {
case _PowerDevice() when $default != null:
return $default(_that.name,_that.status,_that.type,_that.lockedWhilePrinting);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PowerDevice implements PowerDevice {
  const _PowerDevice({@JsonKey(name: 'device') required this.name, required this.status, @JsonKey(unknownEnumValue: PowerDeviceType.gpio) required this.type, @JsonKey(name: 'locked_while_printing') this.lockedWhilePrinting = false});
  factory _PowerDevice.fromJson(Map<String, dynamic> json) => _$PowerDeviceFromJson(json);

@override@JsonKey(name: 'device') final  String name;
@override final  PowerState status;
@override@JsonKey(unknownEnumValue: PowerDeviceType.gpio) final  PowerDeviceType type;
@override@JsonKey(name: 'locked_while_printing') final  bool lockedWhilePrinting;

/// Create a copy of PowerDevice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PowerDeviceCopyWith<_PowerDevice> get copyWith => __$PowerDeviceCopyWithImpl<_PowerDevice>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PowerDeviceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PowerDevice&&(identical(other.name, name) || other.name == name)&&(identical(other.status, status) || other.status == status)&&(identical(other.type, type) || other.type == type)&&(identical(other.lockedWhilePrinting, lockedWhilePrinting) || other.lockedWhilePrinting == lockedWhilePrinting));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,status,type,lockedWhilePrinting);

@override
String toString() {
  return 'PowerDevice(name: $name, status: $status, type: $type, lockedWhilePrinting: $lockedWhilePrinting)';
}


}

/// @nodoc
abstract mixin class _$PowerDeviceCopyWith<$Res> implements $PowerDeviceCopyWith<$Res> {
  factory _$PowerDeviceCopyWith(_PowerDevice value, $Res Function(_PowerDevice) _then) = __$PowerDeviceCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'device') String name, PowerState status,@JsonKey(unknownEnumValue: PowerDeviceType.gpio) PowerDeviceType type,@JsonKey(name: 'locked_while_printing') bool lockedWhilePrinting
});




}
/// @nodoc
class __$PowerDeviceCopyWithImpl<$Res>
    implements _$PowerDeviceCopyWith<$Res> {
  __$PowerDeviceCopyWithImpl(this._self, this._then);

  final _PowerDevice _self;
  final $Res Function(_PowerDevice) _then;

/// Create a copy of PowerDevice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? status = null,Object? type = null,Object? lockedWhilePrinting = null,}) {
  return _then(_PowerDevice(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as PowerState,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as PowerDeviceType,lockedWhilePrinting: null == lockedWhilePrinting ? _self.lockedWhilePrinting : lockedWhilePrinting // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
