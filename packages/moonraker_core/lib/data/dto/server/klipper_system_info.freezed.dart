// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'klipper_system_info.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$KlipperSystemInfo implements DiagnosticableTreeMixin {

 List<String> get availableServices;@JsonKey(toJson: _serializeServiceStatus, fromJson: _parseServiceStatus) Map<String, ServiceStatus> get serviceState; ProductInfo? get productInfo;
/// Create a copy of KlipperSystemInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KlipperSystemInfoCopyWith<KlipperSystemInfo> get copyWith => _$KlipperSystemInfoCopyWithImpl<KlipperSystemInfo>(this as KlipperSystemInfo, _$identity);

  /// Serializes this KlipperSystemInfo to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'KlipperSystemInfo'))
    ..add(DiagnosticsProperty('availableServices', availableServices))..add(DiagnosticsProperty('serviceState', serviceState))..add(DiagnosticsProperty('productInfo', productInfo));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KlipperSystemInfo&&const DeepCollectionEquality().equals(other.availableServices, availableServices)&&const DeepCollectionEquality().equals(other.serviceState, serviceState)&&(identical(other.productInfo, productInfo) || other.productInfo == productInfo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(availableServices),const DeepCollectionEquality().hash(serviceState),productInfo);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'KlipperSystemInfo(availableServices: $availableServices, serviceState: $serviceState, productInfo: $productInfo)';
}


}

/// @nodoc
abstract mixin class $KlipperSystemInfoCopyWith<$Res>  {
  factory $KlipperSystemInfoCopyWith(KlipperSystemInfo value, $Res Function(KlipperSystemInfo) _then) = _$KlipperSystemInfoCopyWithImpl;
@useResult
$Res call({
 List<String> availableServices,@JsonKey(toJson: _serializeServiceStatus, fromJson: _parseServiceStatus) Map<String, ServiceStatus> serviceState, ProductInfo? productInfo
});


$ProductInfoCopyWith<$Res>? get productInfo;

}
/// @nodoc
class _$KlipperSystemInfoCopyWithImpl<$Res>
    implements $KlipperSystemInfoCopyWith<$Res> {
  _$KlipperSystemInfoCopyWithImpl(this._self, this._then);

  final KlipperSystemInfo _self;
  final $Res Function(KlipperSystemInfo) _then;

/// Create a copy of KlipperSystemInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? availableServices = null,Object? serviceState = null,Object? productInfo = freezed,}) {
  return _then(_self.copyWith(
availableServices: null == availableServices ? _self.availableServices : availableServices // ignore: cast_nullable_to_non_nullable
as List<String>,serviceState: null == serviceState ? _self.serviceState : serviceState // ignore: cast_nullable_to_non_nullable
as Map<String, ServiceStatus>,productInfo: freezed == productInfo ? _self.productInfo : productInfo // ignore: cast_nullable_to_non_nullable
as ProductInfo?,
  ));
}
/// Create a copy of KlipperSystemInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductInfoCopyWith<$Res>? get productInfo {
    if (_self.productInfo == null) {
    return null;
  }

  return $ProductInfoCopyWith<$Res>(_self.productInfo!, (value) {
    return _then(_self.copyWith(productInfo: value));
  });
}
}


/// Adds pattern-matching-related methods to [KlipperSystemInfo].
extension KlipperSystemInfoPatterns on KlipperSystemInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KlipperSystemInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KlipperSystemInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KlipperSystemInfo value)  $default,){
final _that = this;
switch (_that) {
case _KlipperSystemInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KlipperSystemInfo value)?  $default,){
final _that = this;
switch (_that) {
case _KlipperSystemInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> availableServices, @JsonKey(toJson: _serializeServiceStatus, fromJson: _parseServiceStatus)  Map<String, ServiceStatus> serviceState,  ProductInfo? productInfo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KlipperSystemInfo() when $default != null:
return $default(_that.availableServices,_that.serviceState,_that.productInfo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> availableServices, @JsonKey(toJson: _serializeServiceStatus, fromJson: _parseServiceStatus)  Map<String, ServiceStatus> serviceState,  ProductInfo? productInfo)  $default,) {final _that = this;
switch (_that) {
case _KlipperSystemInfo():
return $default(_that.availableServices,_that.serviceState,_that.productInfo);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> availableServices, @JsonKey(toJson: _serializeServiceStatus, fromJson: _parseServiceStatus)  Map<String, ServiceStatus> serviceState,  ProductInfo? productInfo)?  $default,) {final _that = this;
switch (_that) {
case _KlipperSystemInfo() when $default != null:
return $default(_that.availableServices,_that.serviceState,_that.productInfo);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _KlipperSystemInfo extends KlipperSystemInfo with DiagnosticableTreeMixin {
  const _KlipperSystemInfo({final  List<String> availableServices = const [], @JsonKey(toJson: _serializeServiceStatus, fromJson: _parseServiceStatus) final  Map<String, ServiceStatus> serviceState = const <String, ServiceStatus>{}, this.productInfo}): _availableServices = availableServices,_serviceState = serviceState,super._();
  factory _KlipperSystemInfo.fromJson(Map<String, dynamic> json) => _$KlipperSystemInfoFromJson(json);

 final  List<String> _availableServices;
@override@JsonKey() List<String> get availableServices {
  if (_availableServices is EqualUnmodifiableListView) return _availableServices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_availableServices);
}

 final  Map<String, ServiceStatus> _serviceState;
@override@JsonKey(toJson: _serializeServiceStatus, fromJson: _parseServiceStatus) Map<String, ServiceStatus> get serviceState {
  if (_serviceState is EqualUnmodifiableMapView) return _serviceState;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_serviceState);
}

@override final  ProductInfo? productInfo;

/// Create a copy of KlipperSystemInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KlipperSystemInfoCopyWith<_KlipperSystemInfo> get copyWith => __$KlipperSystemInfoCopyWithImpl<_KlipperSystemInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$KlipperSystemInfoToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'KlipperSystemInfo'))
    ..add(DiagnosticsProperty('availableServices', availableServices))..add(DiagnosticsProperty('serviceState', serviceState))..add(DiagnosticsProperty('productInfo', productInfo));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _KlipperSystemInfo&&const DeepCollectionEquality().equals(other._availableServices, _availableServices)&&const DeepCollectionEquality().equals(other._serviceState, _serviceState)&&(identical(other.productInfo, productInfo) || other.productInfo == productInfo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_availableServices),const DeepCollectionEquality().hash(_serviceState),productInfo);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'KlipperSystemInfo(availableServices: $availableServices, serviceState: $serviceState, productInfo: $productInfo)';
}


}

/// @nodoc
abstract mixin class _$KlipperSystemInfoCopyWith<$Res> implements $KlipperSystemInfoCopyWith<$Res> {
  factory _$KlipperSystemInfoCopyWith(_KlipperSystemInfo value, $Res Function(_KlipperSystemInfo) _then) = __$KlipperSystemInfoCopyWithImpl;
@override @useResult
$Res call({
 List<String> availableServices,@JsonKey(toJson: _serializeServiceStatus, fromJson: _parseServiceStatus) Map<String, ServiceStatus> serviceState, ProductInfo? productInfo
});


@override $ProductInfoCopyWith<$Res>? get productInfo;

}
/// @nodoc
class __$KlipperSystemInfoCopyWithImpl<$Res>
    implements _$KlipperSystemInfoCopyWith<$Res> {
  __$KlipperSystemInfoCopyWithImpl(this._self, this._then);

  final _KlipperSystemInfo _self;
  final $Res Function(_KlipperSystemInfo) _then;

/// Create a copy of KlipperSystemInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? availableServices = null,Object? serviceState = null,Object? productInfo = freezed,}) {
  return _then(_KlipperSystemInfo(
availableServices: null == availableServices ? _self._availableServices : availableServices // ignore: cast_nullable_to_non_nullable
as List<String>,serviceState: null == serviceState ? _self._serviceState : serviceState // ignore: cast_nullable_to_non_nullable
as Map<String, ServiceStatus>,productInfo: freezed == productInfo ? _self.productInfo : productInfo // ignore: cast_nullable_to_non_nullable
as ProductInfo?,
  ));
}

/// Create a copy of KlipperSystemInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductInfoCopyWith<$Res>? get productInfo {
    if (_self.productInfo == null) {
    return null;
  }

  return $ProductInfoCopyWith<$Res>(_self.productInfo!, (value) {
    return _then(_self.copyWith(productInfo: value));
  });
}
}

// dart format on
