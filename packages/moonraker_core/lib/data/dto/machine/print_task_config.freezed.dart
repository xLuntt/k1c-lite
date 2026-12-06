// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'print_task_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PrintTaskConfig implements DiagnosticableTreeMixin {

 List<String> get filamentVendor; List<String> get filamentType; List<String> get filamentSubType; List<int> get filamentColor;
/// Create a copy of PrintTaskConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PrintTaskConfigCopyWith<PrintTaskConfig> get copyWith => _$PrintTaskConfigCopyWithImpl<PrintTaskConfig>(this as PrintTaskConfig, _$identity);

  /// Serializes this PrintTaskConfig to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PrintTaskConfig'))
    ..add(DiagnosticsProperty('filamentVendor', filamentVendor))..add(DiagnosticsProperty('filamentType', filamentType))..add(DiagnosticsProperty('filamentSubType', filamentSubType))..add(DiagnosticsProperty('filamentColor', filamentColor));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PrintTaskConfig&&const DeepCollectionEquality().equals(other.filamentVendor, filamentVendor)&&const DeepCollectionEquality().equals(other.filamentType, filamentType)&&const DeepCollectionEquality().equals(other.filamentSubType, filamentSubType)&&const DeepCollectionEquality().equals(other.filamentColor, filamentColor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(filamentVendor),const DeepCollectionEquality().hash(filamentType),const DeepCollectionEquality().hash(filamentSubType),const DeepCollectionEquality().hash(filamentColor));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PrintTaskConfig(filamentVendor: $filamentVendor, filamentType: $filamentType, filamentSubType: $filamentSubType, filamentColor: $filamentColor)';
}


}

/// @nodoc
abstract mixin class $PrintTaskConfigCopyWith<$Res>  {
  factory $PrintTaskConfigCopyWith(PrintTaskConfig value, $Res Function(PrintTaskConfig) _then) = _$PrintTaskConfigCopyWithImpl;
@useResult
$Res call({
 List<String> filamentVendor, List<String> filamentType, List<String> filamentSubType, List<int> filamentColor
});




}
/// @nodoc
class _$PrintTaskConfigCopyWithImpl<$Res>
    implements $PrintTaskConfigCopyWith<$Res> {
  _$PrintTaskConfigCopyWithImpl(this._self, this._then);

  final PrintTaskConfig _self;
  final $Res Function(PrintTaskConfig) _then;

/// Create a copy of PrintTaskConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? filamentVendor = null,Object? filamentType = null,Object? filamentSubType = null,Object? filamentColor = null,}) {
  return _then(_self.copyWith(
filamentVendor: null == filamentVendor ? _self.filamentVendor : filamentVendor // ignore: cast_nullable_to_non_nullable
as List<String>,filamentType: null == filamentType ? _self.filamentType : filamentType // ignore: cast_nullable_to_non_nullable
as List<String>,filamentSubType: null == filamentSubType ? _self.filamentSubType : filamentSubType // ignore: cast_nullable_to_non_nullable
as List<String>,filamentColor: null == filamentColor ? _self.filamentColor : filamentColor // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [PrintTaskConfig].
extension PrintTaskConfigPatterns on PrintTaskConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PrintTaskConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PrintTaskConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PrintTaskConfig value)  $default,){
final _that = this;
switch (_that) {
case _PrintTaskConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PrintTaskConfig value)?  $default,){
final _that = this;
switch (_that) {
case _PrintTaskConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> filamentVendor,  List<String> filamentType,  List<String> filamentSubType,  List<int> filamentColor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PrintTaskConfig() when $default != null:
return $default(_that.filamentVendor,_that.filamentType,_that.filamentSubType,_that.filamentColor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> filamentVendor,  List<String> filamentType,  List<String> filamentSubType,  List<int> filamentColor)  $default,) {final _that = this;
switch (_that) {
case _PrintTaskConfig():
return $default(_that.filamentVendor,_that.filamentType,_that.filamentSubType,_that.filamentColor);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> filamentVendor,  List<String> filamentType,  List<String> filamentSubType,  List<int> filamentColor)?  $default,) {final _that = this;
switch (_that) {
case _PrintTaskConfig() when $default != null:
return $default(_that.filamentVendor,_that.filamentType,_that.filamentSubType,_that.filamentColor);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _PrintTaskConfig extends PrintTaskConfig with DiagnosticableTreeMixin {
  const _PrintTaskConfig({final  List<String> filamentVendor = const [], final  List<String> filamentType = const [], final  List<String> filamentSubType = const [], final  List<int> filamentColor = const []}): _filamentVendor = filamentVendor,_filamentType = filamentType,_filamentSubType = filamentSubType,_filamentColor = filamentColor,super._();
  factory _PrintTaskConfig.fromJson(Map<String, dynamic> json) => _$PrintTaskConfigFromJson(json);

 final  List<String> _filamentVendor;
@override@JsonKey() List<String> get filamentVendor {
  if (_filamentVendor is EqualUnmodifiableListView) return _filamentVendor;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_filamentVendor);
}

 final  List<String> _filamentType;
@override@JsonKey() List<String> get filamentType {
  if (_filamentType is EqualUnmodifiableListView) return _filamentType;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_filamentType);
}

 final  List<String> _filamentSubType;
@override@JsonKey() List<String> get filamentSubType {
  if (_filamentSubType is EqualUnmodifiableListView) return _filamentSubType;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_filamentSubType);
}

 final  List<int> _filamentColor;
@override@JsonKey() List<int> get filamentColor {
  if (_filamentColor is EqualUnmodifiableListView) return _filamentColor;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_filamentColor);
}


/// Create a copy of PrintTaskConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PrintTaskConfigCopyWith<_PrintTaskConfig> get copyWith => __$PrintTaskConfigCopyWithImpl<_PrintTaskConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PrintTaskConfigToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'PrintTaskConfig'))
    ..add(DiagnosticsProperty('filamentVendor', filamentVendor))..add(DiagnosticsProperty('filamentType', filamentType))..add(DiagnosticsProperty('filamentSubType', filamentSubType))..add(DiagnosticsProperty('filamentColor', filamentColor));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PrintTaskConfig&&const DeepCollectionEquality().equals(other._filamentVendor, _filamentVendor)&&const DeepCollectionEquality().equals(other._filamentType, _filamentType)&&const DeepCollectionEquality().equals(other._filamentSubType, _filamentSubType)&&const DeepCollectionEquality().equals(other._filamentColor, _filamentColor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_filamentVendor),const DeepCollectionEquality().hash(_filamentType),const DeepCollectionEquality().hash(_filamentSubType),const DeepCollectionEquality().hash(_filamentColor));

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'PrintTaskConfig(filamentVendor: $filamentVendor, filamentType: $filamentType, filamentSubType: $filamentSubType, filamentColor: $filamentColor)';
}


}

/// @nodoc
abstract mixin class _$PrintTaskConfigCopyWith<$Res> implements $PrintTaskConfigCopyWith<$Res> {
  factory _$PrintTaskConfigCopyWith(_PrintTaskConfig value, $Res Function(_PrintTaskConfig) _then) = __$PrintTaskConfigCopyWithImpl;
@override @useResult
$Res call({
 List<String> filamentVendor, List<String> filamentType, List<String> filamentSubType, List<int> filamentColor
});




}
/// @nodoc
class __$PrintTaskConfigCopyWithImpl<$Res>
    implements _$PrintTaskConfigCopyWith<$Res> {
  __$PrintTaskConfigCopyWithImpl(this._self, this._then);

  final _PrintTaskConfig _self;
  final $Res Function(_PrintTaskConfig) _then;

/// Create a copy of PrintTaskConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? filamentVendor = null,Object? filamentType = null,Object? filamentSubType = null,Object? filamentColor = null,}) {
  return _then(_PrintTaskConfig(
filamentVendor: null == filamentVendor ? _self._filamentVendor : filamentVendor // ignore: cast_nullable_to_non_nullable
as List<String>,filamentType: null == filamentType ? _self._filamentType : filamentType // ignore: cast_nullable_to_non_nullable
as List<String>,filamentSubType: null == filamentSubType ? _self._filamentSubType : filamentSubType // ignore: cast_nullable_to_non_nullable
as List<String>,filamentColor: null == filamentColor ? _self._filamentColor : filamentColor // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}

// dart format on
