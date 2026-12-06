// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'gcode_store_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
GCodeStoreEntry _$GCodeStoreEntryFromJson(
  Map<String, dynamic> json
) {
    return _GcodeStoreEntry.fromJson(
      json
    );
}

/// @nodoc
mixin _$GCodeStoreEntry implements DiagnosticableTreeMixin {

 String get message;@JsonKey(readValue: _readEntryType) ConsoleEntryType get type; double get time;
/// Create a copy of GCodeStoreEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GCodeStoreEntryCopyWith<GCodeStoreEntry> get copyWith => _$GCodeStoreEntryCopyWithImpl<GCodeStoreEntry>(this as GCodeStoreEntry, _$identity);

  /// Serializes this GCodeStoreEntry to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'GCodeStoreEntry'))
    ..add(DiagnosticsProperty('message', message))..add(DiagnosticsProperty('type', type))..add(DiagnosticsProperty('time', time));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GCodeStoreEntry&&(identical(other.message, message) || other.message == message)&&(identical(other.type, type) || other.type == type)&&(identical(other.time, time) || other.time == time));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,type,time);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'GCodeStoreEntry(message: $message, type: $type, time: $time)';
}


}

/// @nodoc
abstract mixin class $GCodeStoreEntryCopyWith<$Res>  {
  factory $GCodeStoreEntryCopyWith(GCodeStoreEntry value, $Res Function(GCodeStoreEntry) _then) = _$GCodeStoreEntryCopyWithImpl;
@useResult
$Res call({
 String message,@JsonKey(readValue: _readEntryType) ConsoleEntryType type, double time
});




}
/// @nodoc
class _$GCodeStoreEntryCopyWithImpl<$Res>
    implements $GCodeStoreEntryCopyWith<$Res> {
  _$GCodeStoreEntryCopyWithImpl(this._self, this._then);

  final GCodeStoreEntry _self;
  final $Res Function(GCodeStoreEntry) _then;

/// Create a copy of GCodeStoreEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,Object? type = null,Object? time = null,}) {
  return _then(_self.copyWith(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ConsoleEntryType,time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [GCodeStoreEntry].
extension GCodeStoreEntryPatterns on GCodeStoreEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GcodeStoreEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GcodeStoreEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GcodeStoreEntry value)  $default,){
final _that = this;
switch (_that) {
case _GcodeStoreEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GcodeStoreEntry value)?  $default,){
final _that = this;
switch (_that) {
case _GcodeStoreEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String message, @JsonKey(readValue: _readEntryType)  ConsoleEntryType type,  double time)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GcodeStoreEntry() when $default != null:
return $default(_that.message,_that.type,_that.time);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String message, @JsonKey(readValue: _readEntryType)  ConsoleEntryType type,  double time)  $default,) {final _that = this;
switch (_that) {
case _GcodeStoreEntry():
return $default(_that.message,_that.type,_that.time);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String message, @JsonKey(readValue: _readEntryType)  ConsoleEntryType type,  double time)?  $default,) {final _that = this;
switch (_that) {
case _GcodeStoreEntry() when $default != null:
return $default(_that.message,_that.type,_that.time);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()
@StringDoubleConverter()
class _GcodeStoreEntry extends GCodeStoreEntry with DiagnosticableTreeMixin {
  const _GcodeStoreEntry({required this.message, @JsonKey(readValue: _readEntryType) required this.type, required this.time}): super._();
  factory _GcodeStoreEntry.fromJson(Map<String, dynamic> json) => _$GcodeStoreEntryFromJson(json);

@override final  String message;
@override@JsonKey(readValue: _readEntryType) final  ConsoleEntryType type;
@override final  double time;

/// Create a copy of GCodeStoreEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GcodeStoreEntryCopyWith<_GcodeStoreEntry> get copyWith => __$GcodeStoreEntryCopyWithImpl<_GcodeStoreEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GcodeStoreEntryToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'GCodeStoreEntry'))
    ..add(DiagnosticsProperty('message', message))..add(DiagnosticsProperty('type', type))..add(DiagnosticsProperty('time', time));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GcodeStoreEntry&&(identical(other.message, message) || other.message == message)&&(identical(other.type, type) || other.type == type)&&(identical(other.time, time) || other.time == time));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,message,type,time);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'GCodeStoreEntry(message: $message, type: $type, time: $time)';
}


}

/// @nodoc
abstract mixin class _$GcodeStoreEntryCopyWith<$Res> implements $GCodeStoreEntryCopyWith<$Res> {
  factory _$GcodeStoreEntryCopyWith(_GcodeStoreEntry value, $Res Function(_GcodeStoreEntry) _then) = __$GcodeStoreEntryCopyWithImpl;
@override @useResult
$Res call({
 String message,@JsonKey(readValue: _readEntryType) ConsoleEntryType type, double time
});




}
/// @nodoc
class __$GcodeStoreEntryCopyWithImpl<$Res>
    implements _$GcodeStoreEntryCopyWith<$Res> {
  __$GcodeStoreEntryCopyWithImpl(this._self, this._then);

  final _GcodeStoreEntry _self;
  final $Res Function(_GcodeStoreEntry) _then;

/// Create a copy of GCodeStoreEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? type = null,Object? time = null,}) {
  return _then(_GcodeStoreEntry(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as ConsoleEntryType,time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
