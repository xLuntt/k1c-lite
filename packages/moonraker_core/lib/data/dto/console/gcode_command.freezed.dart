// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'gcode_command.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GcodeCommand implements DiagnosticableTreeMixin {

 String get cmd; String get description;
/// Create a copy of GcodeCommand
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GcodeCommandCopyWith<GcodeCommand> get copyWith => _$GcodeCommandCopyWithImpl<GcodeCommand>(this as GcodeCommand, _$identity);

  /// Serializes this GcodeCommand to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'GcodeCommand'))
    ..add(DiagnosticsProperty('cmd', cmd))..add(DiagnosticsProperty('description', description));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GcodeCommand&&(identical(other.cmd, cmd) || other.cmd == cmd)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,cmd,description);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'GcodeCommand(cmd: $cmd, description: $description)';
}


}

/// @nodoc
abstract mixin class $GcodeCommandCopyWith<$Res>  {
  factory $GcodeCommandCopyWith(GcodeCommand value, $Res Function(GcodeCommand) _then) = _$GcodeCommandCopyWithImpl;
@useResult
$Res call({
 String cmd, String description
});




}
/// @nodoc
class _$GcodeCommandCopyWithImpl<$Res>
    implements $GcodeCommandCopyWith<$Res> {
  _$GcodeCommandCopyWithImpl(this._self, this._then);

  final GcodeCommand _self;
  final $Res Function(GcodeCommand) _then;

/// Create a copy of GcodeCommand
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cmd = null,Object? description = null,}) {
  return _then(_self.copyWith(
cmd: null == cmd ? _self.cmd : cmd // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [GcodeCommand].
extension GcodeCommandPatterns on GcodeCommand {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GcodeCommand value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GcodeCommand() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GcodeCommand value)  $default,){
final _that = this;
switch (_that) {
case _GcodeCommand():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GcodeCommand value)?  $default,){
final _that = this;
switch (_that) {
case _GcodeCommand() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String cmd,  String description)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GcodeCommand() when $default != null:
return $default(_that.cmd,_that.description);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String cmd,  String description)  $default,) {final _that = this;
switch (_that) {
case _GcodeCommand():
return $default(_that.cmd,_that.description);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String cmd,  String description)?  $default,) {final _that = this;
switch (_that) {
case _GcodeCommand() when $default != null:
return $default(_that.cmd,_that.description);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GcodeCommand with DiagnosticableTreeMixin implements GcodeCommand {
  const _GcodeCommand({required this.cmd, required this.description});
  factory _GcodeCommand.fromJson(Map<String, dynamic> json) => _$GcodeCommandFromJson(json);

@override final  String cmd;
@override final  String description;

/// Create a copy of GcodeCommand
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GcodeCommandCopyWith<_GcodeCommand> get copyWith => __$GcodeCommandCopyWithImpl<_GcodeCommand>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GcodeCommandToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'GcodeCommand'))
    ..add(DiagnosticsProperty('cmd', cmd))..add(DiagnosticsProperty('description', description));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GcodeCommand&&(identical(other.cmd, cmd) || other.cmd == cmd)&&(identical(other.description, description) || other.description == description));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,cmd,description);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'GcodeCommand(cmd: $cmd, description: $description)';
}


}

/// @nodoc
abstract mixin class _$GcodeCommandCopyWith<$Res> implements $GcodeCommandCopyWith<$Res> {
  factory _$GcodeCommandCopyWith(_GcodeCommand value, $Res Function(_GcodeCommand) _then) = __$GcodeCommandCopyWithImpl;
@override @useResult
$Res call({
 String cmd, String description
});




}
/// @nodoc
class __$GcodeCommandCopyWithImpl<$Res>
    implements _$GcodeCommandCopyWith<$Res> {
  __$GcodeCommandCopyWithImpl(this._self, this._then);

  final _GcodeCommand _self;
  final $Res Function(_GcodeCommand) _then;

/// Create a copy of GcodeCommand
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cmd = null,Object? description = null,}) {
  return _then(_GcodeCommand(
cmd: null == cmd ? _self.cmd : cmd // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
