// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_info.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductInfo implements DiagnosticableTreeMixin {

 String get machineType; List<double> get nozzleDiameter; String get serialNumber; String get deviceName; String get firmwareVersion; String get softwareVersion;
/// Create a copy of ProductInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductInfoCopyWith<ProductInfo> get copyWith => _$ProductInfoCopyWithImpl<ProductInfo>(this as ProductInfo, _$identity);

  /// Serializes this ProductInfo to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ProductInfo'))
    ..add(DiagnosticsProperty('machineType', machineType))..add(DiagnosticsProperty('nozzleDiameter', nozzleDiameter))..add(DiagnosticsProperty('serialNumber', serialNumber))..add(DiagnosticsProperty('deviceName', deviceName))..add(DiagnosticsProperty('firmwareVersion', firmwareVersion))..add(DiagnosticsProperty('softwareVersion', softwareVersion));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductInfo&&(identical(other.machineType, machineType) || other.machineType == machineType)&&const DeepCollectionEquality().equals(other.nozzleDiameter, nozzleDiameter)&&(identical(other.serialNumber, serialNumber) || other.serialNumber == serialNumber)&&(identical(other.deviceName, deviceName) || other.deviceName == deviceName)&&(identical(other.firmwareVersion, firmwareVersion) || other.firmwareVersion == firmwareVersion)&&(identical(other.softwareVersion, softwareVersion) || other.softwareVersion == softwareVersion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,machineType,const DeepCollectionEquality().hash(nozzleDiameter),serialNumber,deviceName,firmwareVersion,softwareVersion);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ProductInfo(machineType: $machineType, nozzleDiameter: $nozzleDiameter, serialNumber: $serialNumber, deviceName: $deviceName, firmwareVersion: $firmwareVersion, softwareVersion: $softwareVersion)';
}


}

/// @nodoc
abstract mixin class $ProductInfoCopyWith<$Res>  {
  factory $ProductInfoCopyWith(ProductInfo value, $Res Function(ProductInfo) _then) = _$ProductInfoCopyWithImpl;
@useResult
$Res call({
 String machineType, List<double> nozzleDiameter, String serialNumber, String deviceName, String firmwareVersion, String softwareVersion
});




}
/// @nodoc
class _$ProductInfoCopyWithImpl<$Res>
    implements $ProductInfoCopyWith<$Res> {
  _$ProductInfoCopyWithImpl(this._self, this._then);

  final ProductInfo _self;
  final $Res Function(ProductInfo) _then;

/// Create a copy of ProductInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? machineType = null,Object? nozzleDiameter = null,Object? serialNumber = null,Object? deviceName = null,Object? firmwareVersion = null,Object? softwareVersion = null,}) {
  return _then(_self.copyWith(
machineType: null == machineType ? _self.machineType : machineType // ignore: cast_nullable_to_non_nullable
as String,nozzleDiameter: null == nozzleDiameter ? _self.nozzleDiameter : nozzleDiameter // ignore: cast_nullable_to_non_nullable
as List<double>,serialNumber: null == serialNumber ? _self.serialNumber : serialNumber // ignore: cast_nullable_to_non_nullable
as String,deviceName: null == deviceName ? _self.deviceName : deviceName // ignore: cast_nullable_to_non_nullable
as String,firmwareVersion: null == firmwareVersion ? _self.firmwareVersion : firmwareVersion // ignore: cast_nullable_to_non_nullable
as String,softwareVersion: null == softwareVersion ? _self.softwareVersion : softwareVersion // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductInfo].
extension ProductInfoPatterns on ProductInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductInfo value)  $default,){
final _that = this;
switch (_that) {
case _ProductInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductInfo value)?  $default,){
final _that = this;
switch (_that) {
case _ProductInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String machineType,  List<double> nozzleDiameter,  String serialNumber,  String deviceName,  String firmwareVersion,  String softwareVersion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductInfo() when $default != null:
return $default(_that.machineType,_that.nozzleDiameter,_that.serialNumber,_that.deviceName,_that.firmwareVersion,_that.softwareVersion);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String machineType,  List<double> nozzleDiameter,  String serialNumber,  String deviceName,  String firmwareVersion,  String softwareVersion)  $default,) {final _that = this;
switch (_that) {
case _ProductInfo():
return $default(_that.machineType,_that.nozzleDiameter,_that.serialNumber,_that.deviceName,_that.firmwareVersion,_that.softwareVersion);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String machineType,  List<double> nozzleDiameter,  String serialNumber,  String deviceName,  String firmwareVersion,  String softwareVersion)?  $default,) {final _that = this;
switch (_that) {
case _ProductInfo() when $default != null:
return $default(_that.machineType,_that.nozzleDiameter,_that.serialNumber,_that.deviceName,_that.firmwareVersion,_that.softwareVersion);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _ProductInfo with DiagnosticableTreeMixin implements ProductInfo {
  const _ProductInfo({required this.machineType, required final  List<double> nozzleDiameter, required this.serialNumber, required this.deviceName, required this.firmwareVersion, required this.softwareVersion}): _nozzleDiameter = nozzleDiameter;
  factory _ProductInfo.fromJson(Map<String, dynamic> json) => _$ProductInfoFromJson(json);

@override final  String machineType;
 final  List<double> _nozzleDiameter;
@override List<double> get nozzleDiameter {
  if (_nozzleDiameter is EqualUnmodifiableListView) return _nozzleDiameter;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_nozzleDiameter);
}

@override final  String serialNumber;
@override final  String deviceName;
@override final  String firmwareVersion;
@override final  String softwareVersion;

/// Create a copy of ProductInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductInfoCopyWith<_ProductInfo> get copyWith => __$ProductInfoCopyWithImpl<_ProductInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductInfoToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ProductInfo'))
    ..add(DiagnosticsProperty('machineType', machineType))..add(DiagnosticsProperty('nozzleDiameter', nozzleDiameter))..add(DiagnosticsProperty('serialNumber', serialNumber))..add(DiagnosticsProperty('deviceName', deviceName))..add(DiagnosticsProperty('firmwareVersion', firmwareVersion))..add(DiagnosticsProperty('softwareVersion', softwareVersion));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductInfo&&(identical(other.machineType, machineType) || other.machineType == machineType)&&const DeepCollectionEquality().equals(other._nozzleDiameter, _nozzleDiameter)&&(identical(other.serialNumber, serialNumber) || other.serialNumber == serialNumber)&&(identical(other.deviceName, deviceName) || other.deviceName == deviceName)&&(identical(other.firmwareVersion, firmwareVersion) || other.firmwareVersion == firmwareVersion)&&(identical(other.softwareVersion, softwareVersion) || other.softwareVersion == softwareVersion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,machineType,const DeepCollectionEquality().hash(_nozzleDiameter),serialNumber,deviceName,firmwareVersion,softwareVersion);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ProductInfo(machineType: $machineType, nozzleDiameter: $nozzleDiameter, serialNumber: $serialNumber, deviceName: $deviceName, firmwareVersion: $firmwareVersion, softwareVersion: $softwareVersion)';
}


}

/// @nodoc
abstract mixin class _$ProductInfoCopyWith<$Res> implements $ProductInfoCopyWith<$Res> {
  factory _$ProductInfoCopyWith(_ProductInfo value, $Res Function(_ProductInfo) _then) = __$ProductInfoCopyWithImpl;
@override @useResult
$Res call({
 String machineType, List<double> nozzleDiameter, String serialNumber, String deviceName, String firmwareVersion, String softwareVersion
});




}
/// @nodoc
class __$ProductInfoCopyWithImpl<$Res>
    implements _$ProductInfoCopyWith<$Res> {
  __$ProductInfoCopyWithImpl(this._self, this._then);

  final _ProductInfo _self;
  final $Res Function(_ProductInfo) _then;

/// Create a copy of ProductInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? machineType = null,Object? nozzleDiameter = null,Object? serialNumber = null,Object? deviceName = null,Object? firmwareVersion = null,Object? softwareVersion = null,}) {
  return _then(_ProductInfo(
machineType: null == machineType ? _self.machineType : machineType // ignore: cast_nullable_to_non_nullable
as String,nozzleDiameter: null == nozzleDiameter ? _self._nozzleDiameter : nozzleDiameter // ignore: cast_nullable_to_non_nullable
as List<double>,serialNumber: null == serialNumber ? _self.serialNumber : serialNumber // ignore: cast_nullable_to_non_nullable
as String,deviceName: null == deviceName ? _self.deviceName : deviceName // ignore: cast_nullable_to_non_nullable
as String,firmwareVersion: null == firmwareVersion ? _self.firmwareVersion : firmwareVersion // ignore: cast_nullable_to_non_nullable
as String,softwareVersion: null == softwareVersion ? _self.softwareVersion : softwareVersion // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
