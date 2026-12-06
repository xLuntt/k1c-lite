// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'print_stats.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PrintStats {

 PrintState get state; double get totalDuration; double get printDuration; double get filamentUsed; String get message; String get filename;@JsonKey(name: 'info') LayerInfo get layerInfo;
/// Create a copy of PrintStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PrintStatsCopyWith<PrintStats> get copyWith => _$PrintStatsCopyWithImpl<PrintStats>(this as PrintStats, _$identity);

  /// Serializes this PrintStats to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PrintStats&&(identical(other.state, state) || other.state == state)&&(identical(other.totalDuration, totalDuration) || other.totalDuration == totalDuration)&&(identical(other.printDuration, printDuration) || other.printDuration == printDuration)&&(identical(other.filamentUsed, filamentUsed) || other.filamentUsed == filamentUsed)&&(identical(other.message, message) || other.message == message)&&(identical(other.filename, filename) || other.filename == filename)&&(identical(other.layerInfo, layerInfo) || other.layerInfo == layerInfo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,state,totalDuration,printDuration,filamentUsed,message,filename,layerInfo);

@override
String toString() {
  return 'PrintStats(state: $state, totalDuration: $totalDuration, printDuration: $printDuration, filamentUsed: $filamentUsed, message: $message, filename: $filename, layerInfo: $layerInfo)';
}


}

/// @nodoc
abstract mixin class $PrintStatsCopyWith<$Res>  {
  factory $PrintStatsCopyWith(PrintStats value, $Res Function(PrintStats) _then) = _$PrintStatsCopyWithImpl;
@useResult
$Res call({
 PrintState state, double totalDuration, double printDuration, double filamentUsed, String message, String filename,@JsonKey(name: 'info') LayerInfo layerInfo
});


$LayerInfoCopyWith<$Res> get layerInfo;

}
/// @nodoc
class _$PrintStatsCopyWithImpl<$Res>
    implements $PrintStatsCopyWith<$Res> {
  _$PrintStatsCopyWithImpl(this._self, this._then);

  final PrintStats _self;
  final $Res Function(PrintStats) _then;

/// Create a copy of PrintStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? state = null,Object? totalDuration = null,Object? printDuration = null,Object? filamentUsed = null,Object? message = null,Object? filename = null,Object? layerInfo = null,}) {
  return _then(_self.copyWith(
state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as PrintState,totalDuration: null == totalDuration ? _self.totalDuration : totalDuration // ignore: cast_nullable_to_non_nullable
as double,printDuration: null == printDuration ? _self.printDuration : printDuration // ignore: cast_nullable_to_non_nullable
as double,filamentUsed: null == filamentUsed ? _self.filamentUsed : filamentUsed // ignore: cast_nullable_to_non_nullable
as double,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,layerInfo: null == layerInfo ? _self.layerInfo : layerInfo // ignore: cast_nullable_to_non_nullable
as LayerInfo,
  ));
}
/// Create a copy of PrintStats
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LayerInfoCopyWith<$Res> get layerInfo {
  
  return $LayerInfoCopyWith<$Res>(_self.layerInfo, (value) {
    return _then(_self.copyWith(layerInfo: value));
  });
}
}


/// Adds pattern-matching-related methods to [PrintStats].
extension PrintStatsPatterns on PrintStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PrintStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PrintStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PrintStats value)  $default,){
final _that = this;
switch (_that) {
case _PrintStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PrintStats value)?  $default,){
final _that = this;
switch (_that) {
case _PrintStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PrintState state,  double totalDuration,  double printDuration,  double filamentUsed,  String message,  String filename, @JsonKey(name: 'info')  LayerInfo layerInfo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PrintStats() when $default != null:
return $default(_that.state,_that.totalDuration,_that.printDuration,_that.filamentUsed,_that.message,_that.filename,_that.layerInfo);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PrintState state,  double totalDuration,  double printDuration,  double filamentUsed,  String message,  String filename, @JsonKey(name: 'info')  LayerInfo layerInfo)  $default,) {final _that = this;
switch (_that) {
case _PrintStats():
return $default(_that.state,_that.totalDuration,_that.printDuration,_that.filamentUsed,_that.message,_that.filename,_that.layerInfo);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PrintState state,  double totalDuration,  double printDuration,  double filamentUsed,  String message,  String filename, @JsonKey(name: 'info')  LayerInfo layerInfo)?  $default,) {final _that = this;
switch (_that) {
case _PrintStats() when $default != null:
return $default(_that.state,_that.totalDuration,_that.printDuration,_that.filamentUsed,_that.message,_that.filename,_that.layerInfo);case _:
  return null;

}
}

}

/// @nodoc

@StringDoubleConverter()
@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _PrintStats extends PrintStats {
  const _PrintStats({this.state = PrintState.error, this.totalDuration = 0, this.printDuration = 0, this.filamentUsed = 0, this.message = '', this.filename = '', @JsonKey(name: 'info') this.layerInfo = const LayerInfo()}): super._();
  factory _PrintStats.fromJson(Map<String, dynamic> json) => _$PrintStatsFromJson(json);

@override@JsonKey() final  PrintState state;
@override@JsonKey() final  double totalDuration;
@override@JsonKey() final  double printDuration;
@override@JsonKey() final  double filamentUsed;
@override@JsonKey() final  String message;
@override@JsonKey() final  String filename;
@override@JsonKey(name: 'info') final  LayerInfo layerInfo;

/// Create a copy of PrintStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PrintStatsCopyWith<_PrintStats> get copyWith => __$PrintStatsCopyWithImpl<_PrintStats>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PrintStatsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PrintStats&&(identical(other.state, state) || other.state == state)&&(identical(other.totalDuration, totalDuration) || other.totalDuration == totalDuration)&&(identical(other.printDuration, printDuration) || other.printDuration == printDuration)&&(identical(other.filamentUsed, filamentUsed) || other.filamentUsed == filamentUsed)&&(identical(other.message, message) || other.message == message)&&(identical(other.filename, filename) || other.filename == filename)&&(identical(other.layerInfo, layerInfo) || other.layerInfo == layerInfo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,state,totalDuration,printDuration,filamentUsed,message,filename,layerInfo);

@override
String toString() {
  return 'PrintStats(state: $state, totalDuration: $totalDuration, printDuration: $printDuration, filamentUsed: $filamentUsed, message: $message, filename: $filename, layerInfo: $layerInfo)';
}


}

/// @nodoc
abstract mixin class _$PrintStatsCopyWith<$Res> implements $PrintStatsCopyWith<$Res> {
  factory _$PrintStatsCopyWith(_PrintStats value, $Res Function(_PrintStats) _then) = __$PrintStatsCopyWithImpl;
@override @useResult
$Res call({
 PrintState state, double totalDuration, double printDuration, double filamentUsed, String message, String filename,@JsonKey(name: 'info') LayerInfo layerInfo
});


@override $LayerInfoCopyWith<$Res> get layerInfo;

}
/// @nodoc
class __$PrintStatsCopyWithImpl<$Res>
    implements _$PrintStatsCopyWith<$Res> {
  __$PrintStatsCopyWithImpl(this._self, this._then);

  final _PrintStats _self;
  final $Res Function(_PrintStats) _then;

/// Create a copy of PrintStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? state = null,Object? totalDuration = null,Object? printDuration = null,Object? filamentUsed = null,Object? message = null,Object? filename = null,Object? layerInfo = null,}) {
  return _then(_PrintStats(
state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as PrintState,totalDuration: null == totalDuration ? _self.totalDuration : totalDuration // ignore: cast_nullable_to_non_nullable
as double,printDuration: null == printDuration ? _self.printDuration : printDuration // ignore: cast_nullable_to_non_nullable
as double,filamentUsed: null == filamentUsed ? _self.filamentUsed : filamentUsed // ignore: cast_nullable_to_non_nullable
as double,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,layerInfo: null == layerInfo ? _self.layerInfo : layerInfo // ignore: cast_nullable_to_non_nullable
as LayerInfo,
  ));
}

/// Create a copy of PrintStats
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LayerInfoCopyWith<$Res> get layerInfo {
  
  return $LayerInfoCopyWith<$Res>(_self.layerInfo, (value) {
    return _then(_self.copyWith(layerInfo: value));
  });
}
}

// dart format on
