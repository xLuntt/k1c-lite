// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'klipper.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$KlipperInstance {

 bool get klippyConnected; KlipperState get klippyState; List<String> get components; List<String> get registeredDirectories; List<String> get warnings;@JsonKey(toJson: _moonrakerToVersion, fromJson: _moonrakerFromVersion) MoonrakerVersion get moonrakerVersion;@JsonKey(name: 'state_message') String? get klippyStateMessage;
/// Create a copy of KlipperInstance
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KlipperInstanceCopyWith<KlipperInstance> get copyWith => _$KlipperInstanceCopyWithImpl<KlipperInstance>(this as KlipperInstance, _$identity);

  /// Serializes this KlipperInstance to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KlipperInstance&&(identical(other.klippyConnected, klippyConnected) || other.klippyConnected == klippyConnected)&&(identical(other.klippyState, klippyState) || other.klippyState == klippyState)&&const DeepCollectionEquality().equals(other.components, components)&&const DeepCollectionEquality().equals(other.registeredDirectories, registeredDirectories)&&const DeepCollectionEquality().equals(other.warnings, warnings)&&(identical(other.moonrakerVersion, moonrakerVersion) || other.moonrakerVersion == moonrakerVersion)&&(identical(other.klippyStateMessage, klippyStateMessage) || other.klippyStateMessage == klippyStateMessage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,klippyConnected,klippyState,const DeepCollectionEquality().hash(components),const DeepCollectionEquality().hash(registeredDirectories),const DeepCollectionEquality().hash(warnings),moonrakerVersion,klippyStateMessage);

@override
String toString() {
  return 'KlipperInstance(klippyConnected: $klippyConnected, klippyState: $klippyState, components: $components, registeredDirectories: $registeredDirectories, warnings: $warnings, moonrakerVersion: $moonrakerVersion, klippyStateMessage: $klippyStateMessage)';
}


}

/// @nodoc
abstract mixin class $KlipperInstanceCopyWith<$Res>  {
  factory $KlipperInstanceCopyWith(KlipperInstance value, $Res Function(KlipperInstance) _then) = _$KlipperInstanceCopyWithImpl;
@useResult
$Res call({
 bool klippyConnected, KlipperState klippyState, List<String> components, List<String> registeredDirectories, List<String> warnings,@JsonKey(toJson: _moonrakerToVersion, fromJson: _moonrakerFromVersion) MoonrakerVersion moonrakerVersion,@JsonKey(name: 'state_message') String? klippyStateMessage
});


$MoonrakerVersionCopyWith<$Res> get moonrakerVersion;

}
/// @nodoc
class _$KlipperInstanceCopyWithImpl<$Res>
    implements $KlipperInstanceCopyWith<$Res> {
  _$KlipperInstanceCopyWithImpl(this._self, this._then);

  final KlipperInstance _self;
  final $Res Function(KlipperInstance) _then;

/// Create a copy of KlipperInstance
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? klippyConnected = null,Object? klippyState = null,Object? components = null,Object? registeredDirectories = null,Object? warnings = null,Object? moonrakerVersion = null,Object? klippyStateMessage = freezed,}) {
  return _then(_self.copyWith(
klippyConnected: null == klippyConnected ? _self.klippyConnected : klippyConnected // ignore: cast_nullable_to_non_nullable
as bool,klippyState: null == klippyState ? _self.klippyState : klippyState // ignore: cast_nullable_to_non_nullable
as KlipperState,components: null == components ? _self.components : components // ignore: cast_nullable_to_non_nullable
as List<String>,registeredDirectories: null == registeredDirectories ? _self.registeredDirectories : registeredDirectories // ignore: cast_nullable_to_non_nullable
as List<String>,warnings: null == warnings ? _self.warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<String>,moonrakerVersion: null == moonrakerVersion ? _self.moonrakerVersion : moonrakerVersion // ignore: cast_nullable_to_non_nullable
as MoonrakerVersion,klippyStateMessage: freezed == klippyStateMessage ? _self.klippyStateMessage : klippyStateMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of KlipperInstance
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoonrakerVersionCopyWith<$Res> get moonrakerVersion {
  
  return $MoonrakerVersionCopyWith<$Res>(_self.moonrakerVersion, (value) {
    return _then(_self.copyWith(moonrakerVersion: value));
  });
}
}


/// Adds pattern-matching-related methods to [KlipperInstance].
extension KlipperInstancePatterns on KlipperInstance {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KlipperInstance value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KlipperInstance() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KlipperInstance value)  $default,){
final _that = this;
switch (_that) {
case _KlipperInstance():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KlipperInstance value)?  $default,){
final _that = this;
switch (_that) {
case _KlipperInstance() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool klippyConnected,  KlipperState klippyState,  List<String> components,  List<String> registeredDirectories,  List<String> warnings, @JsonKey(toJson: _moonrakerToVersion, fromJson: _moonrakerFromVersion)  MoonrakerVersion moonrakerVersion, @JsonKey(name: 'state_message')  String? klippyStateMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KlipperInstance() when $default != null:
return $default(_that.klippyConnected,_that.klippyState,_that.components,_that.registeredDirectories,_that.warnings,_that.moonrakerVersion,_that.klippyStateMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool klippyConnected,  KlipperState klippyState,  List<String> components,  List<String> registeredDirectories,  List<String> warnings, @JsonKey(toJson: _moonrakerToVersion, fromJson: _moonrakerFromVersion)  MoonrakerVersion moonrakerVersion, @JsonKey(name: 'state_message')  String? klippyStateMessage)  $default,) {final _that = this;
switch (_that) {
case _KlipperInstance():
return $default(_that.klippyConnected,_that.klippyState,_that.components,_that.registeredDirectories,_that.warnings,_that.moonrakerVersion,_that.klippyStateMessage);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool klippyConnected,  KlipperState klippyState,  List<String> components,  List<String> registeredDirectories,  List<String> warnings, @JsonKey(toJson: _moonrakerToVersion, fromJson: _moonrakerFromVersion)  MoonrakerVersion moonrakerVersion, @JsonKey(name: 'state_message')  String? klippyStateMessage)?  $default,) {final _that = this;
switch (_that) {
case _KlipperInstance() when $default != null:
return $default(_that.klippyConnected,_that.klippyState,_that.components,_that.registeredDirectories,_that.warnings,_that.moonrakerVersion,_that.klippyStateMessage);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _KlipperInstance extends KlipperInstance {
  const _KlipperInstance({this.klippyConnected = false, this.klippyState = KlipperState.disconnected, final  List<String> components = const [], final  List<String> registeredDirectories = const [], final  List<String> warnings = const [], @JsonKey(toJson: _moonrakerToVersion, fromJson: _moonrakerFromVersion) required this.moonrakerVersion, @JsonKey(name: 'state_message') this.klippyStateMessage}): _components = components,_registeredDirectories = registeredDirectories,_warnings = warnings,super._();
  factory _KlipperInstance.fromJson(Map<String, dynamic> json) => _$KlipperInstanceFromJson(json);

@override@JsonKey() final  bool klippyConnected;
@override@JsonKey() final  KlipperState klippyState;
 final  List<String> _components;
@override@JsonKey() List<String> get components {
  if (_components is EqualUnmodifiableListView) return _components;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_components);
}

 final  List<String> _registeredDirectories;
@override@JsonKey() List<String> get registeredDirectories {
  if (_registeredDirectories is EqualUnmodifiableListView) return _registeredDirectories;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_registeredDirectories);
}

 final  List<String> _warnings;
@override@JsonKey() List<String> get warnings {
  if (_warnings is EqualUnmodifiableListView) return _warnings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_warnings);
}

@override@JsonKey(toJson: _moonrakerToVersion, fromJson: _moonrakerFromVersion) final  MoonrakerVersion moonrakerVersion;
@override@JsonKey(name: 'state_message') final  String? klippyStateMessage;

/// Create a copy of KlipperInstance
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KlipperInstanceCopyWith<_KlipperInstance> get copyWith => __$KlipperInstanceCopyWithImpl<_KlipperInstance>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$KlipperInstanceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _KlipperInstance&&(identical(other.klippyConnected, klippyConnected) || other.klippyConnected == klippyConnected)&&(identical(other.klippyState, klippyState) || other.klippyState == klippyState)&&const DeepCollectionEquality().equals(other._components, _components)&&const DeepCollectionEquality().equals(other._registeredDirectories, _registeredDirectories)&&const DeepCollectionEquality().equals(other._warnings, _warnings)&&(identical(other.moonrakerVersion, moonrakerVersion) || other.moonrakerVersion == moonrakerVersion)&&(identical(other.klippyStateMessage, klippyStateMessage) || other.klippyStateMessage == klippyStateMessage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,klippyConnected,klippyState,const DeepCollectionEquality().hash(_components),const DeepCollectionEquality().hash(_registeredDirectories),const DeepCollectionEquality().hash(_warnings),moonrakerVersion,klippyStateMessage);

@override
String toString() {
  return 'KlipperInstance(klippyConnected: $klippyConnected, klippyState: $klippyState, components: $components, registeredDirectories: $registeredDirectories, warnings: $warnings, moonrakerVersion: $moonrakerVersion, klippyStateMessage: $klippyStateMessage)';
}


}

/// @nodoc
abstract mixin class _$KlipperInstanceCopyWith<$Res> implements $KlipperInstanceCopyWith<$Res> {
  factory _$KlipperInstanceCopyWith(_KlipperInstance value, $Res Function(_KlipperInstance) _then) = __$KlipperInstanceCopyWithImpl;
@override @useResult
$Res call({
 bool klippyConnected, KlipperState klippyState, List<String> components, List<String> registeredDirectories, List<String> warnings,@JsonKey(toJson: _moonrakerToVersion, fromJson: _moonrakerFromVersion) MoonrakerVersion moonrakerVersion,@JsonKey(name: 'state_message') String? klippyStateMessage
});


@override $MoonrakerVersionCopyWith<$Res> get moonrakerVersion;

}
/// @nodoc
class __$KlipperInstanceCopyWithImpl<$Res>
    implements _$KlipperInstanceCopyWith<$Res> {
  __$KlipperInstanceCopyWithImpl(this._self, this._then);

  final _KlipperInstance _self;
  final $Res Function(_KlipperInstance) _then;

/// Create a copy of KlipperInstance
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? klippyConnected = null,Object? klippyState = null,Object? components = null,Object? registeredDirectories = null,Object? warnings = null,Object? moonrakerVersion = null,Object? klippyStateMessage = freezed,}) {
  return _then(_KlipperInstance(
klippyConnected: null == klippyConnected ? _self.klippyConnected : klippyConnected // ignore: cast_nullable_to_non_nullable
as bool,klippyState: null == klippyState ? _self.klippyState : klippyState // ignore: cast_nullable_to_non_nullable
as KlipperState,components: null == components ? _self._components : components // ignore: cast_nullable_to_non_nullable
as List<String>,registeredDirectories: null == registeredDirectories ? _self._registeredDirectories : registeredDirectories // ignore: cast_nullable_to_non_nullable
as List<String>,warnings: null == warnings ? _self._warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<String>,moonrakerVersion: null == moonrakerVersion ? _self.moonrakerVersion : moonrakerVersion // ignore: cast_nullable_to_non_nullable
as MoonrakerVersion,klippyStateMessage: freezed == klippyStateMessage ? _self.klippyStateMessage : klippyStateMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of KlipperInstance
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MoonrakerVersionCopyWith<$Res> get moonrakerVersion {
  
  return $MoonrakerVersionCopyWith<$Res>(_self.moonrakerVersion, (value) {
    return _then(_self.copyWith(moonrakerVersion: value));
  });
}
}

// dart format on
