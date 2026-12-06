// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'gcode_file.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GCodeFile {

@JsonKey(name: 'filename') String get name; String get parentPath; double get modified; int get size; double? get printStartTime;// The most recent start time the gcode file was printed. Will be null if the file has yet to be printed.
 String? get jobId;// The last history job ID associated with the gcode. Will be null if no job has been associated with the file.
 String? get slicer; String? get slicerVersion; int? get gcodeStartByte; int? get gcodeEndByte; int? get layerCount; double? get objectHeight; double? get estimatedTime;@DoubleListConverter() List<double> get nozzleDiameter;// This CAN be a list now. I assume for multi toolheads!
 double? get layerHeight; double? get firstLayerHeight;@JsonKey(name: 'first_layer_bed_temp') double? get firstLayerTempBed;@JsonKey(name: 'first_layer_extr_temp') double? get firstLayerTempExtruder; double? get chamberTemp; String? get filamentName; List<String>? get filamentColors;// #List of filament colors used in #RRGGBB format. TODO: Convert to Color object
 List<String>? get extruderColors;// List of slicer defined extruder colors for the print.
 List<int>? get filamentTemps;// List of base temperatures for filaments, in Celsius.
 String? get filamentType; double? get filamentTotal; int? get filamentChangeCount;// The number of filament changes in the print.
 double? get filamentWeightTotal; List<double>? get filamentWeights;//List of weights in grams used by each tool in the print.
 int? get mmuPrint;// Identifies a multimaterial print with single extruder.
 List<int>? get referencedTools;// List of tool numbers used in the print.
@JsonKey(fromJson: _sortedThumbnails) List<GCodeThumbnail> get thumbnails;
/// Create a copy of GCodeFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GCodeFileCopyWith<GCodeFile> get copyWith => _$GCodeFileCopyWithImpl<GCodeFile>(this as GCodeFile, _$identity);

  /// Serializes this GCodeFile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GCodeFile&&(identical(other.name, name) || other.name == name)&&(identical(other.parentPath, parentPath) || other.parentPath == parentPath)&&(identical(other.modified, modified) || other.modified == modified)&&(identical(other.size, size) || other.size == size)&&(identical(other.printStartTime, printStartTime) || other.printStartTime == printStartTime)&&(identical(other.jobId, jobId) || other.jobId == jobId)&&(identical(other.slicer, slicer) || other.slicer == slicer)&&(identical(other.slicerVersion, slicerVersion) || other.slicerVersion == slicerVersion)&&(identical(other.gcodeStartByte, gcodeStartByte) || other.gcodeStartByte == gcodeStartByte)&&(identical(other.gcodeEndByte, gcodeEndByte) || other.gcodeEndByte == gcodeEndByte)&&(identical(other.layerCount, layerCount) || other.layerCount == layerCount)&&(identical(other.objectHeight, objectHeight) || other.objectHeight == objectHeight)&&(identical(other.estimatedTime, estimatedTime) || other.estimatedTime == estimatedTime)&&const DeepCollectionEquality().equals(other.nozzleDiameter, nozzleDiameter)&&(identical(other.layerHeight, layerHeight) || other.layerHeight == layerHeight)&&(identical(other.firstLayerHeight, firstLayerHeight) || other.firstLayerHeight == firstLayerHeight)&&(identical(other.firstLayerTempBed, firstLayerTempBed) || other.firstLayerTempBed == firstLayerTempBed)&&(identical(other.firstLayerTempExtruder, firstLayerTempExtruder) || other.firstLayerTempExtruder == firstLayerTempExtruder)&&(identical(other.chamberTemp, chamberTemp) || other.chamberTemp == chamberTemp)&&(identical(other.filamentName, filamentName) || other.filamentName == filamentName)&&const DeepCollectionEquality().equals(other.filamentColors, filamentColors)&&const DeepCollectionEquality().equals(other.extruderColors, extruderColors)&&const DeepCollectionEquality().equals(other.filamentTemps, filamentTemps)&&(identical(other.filamentType, filamentType) || other.filamentType == filamentType)&&(identical(other.filamentTotal, filamentTotal) || other.filamentTotal == filamentTotal)&&(identical(other.filamentChangeCount, filamentChangeCount) || other.filamentChangeCount == filamentChangeCount)&&(identical(other.filamentWeightTotal, filamentWeightTotal) || other.filamentWeightTotal == filamentWeightTotal)&&const DeepCollectionEquality().equals(other.filamentWeights, filamentWeights)&&(identical(other.mmuPrint, mmuPrint) || other.mmuPrint == mmuPrint)&&const DeepCollectionEquality().equals(other.referencedTools, referencedTools)&&const DeepCollectionEquality().equals(other.thumbnails, thumbnails));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,name,parentPath,modified,size,printStartTime,jobId,slicer,slicerVersion,gcodeStartByte,gcodeEndByte,layerCount,objectHeight,estimatedTime,const DeepCollectionEquality().hash(nozzleDiameter),layerHeight,firstLayerHeight,firstLayerTempBed,firstLayerTempExtruder,chamberTemp,filamentName,const DeepCollectionEquality().hash(filamentColors),const DeepCollectionEquality().hash(extruderColors),const DeepCollectionEquality().hash(filamentTemps),filamentType,filamentTotal,filamentChangeCount,filamentWeightTotal,const DeepCollectionEquality().hash(filamentWeights),mmuPrint,const DeepCollectionEquality().hash(referencedTools),const DeepCollectionEquality().hash(thumbnails)]);

@override
String toString() {
  return 'GCodeFile(name: $name, parentPath: $parentPath, modified: $modified, size: $size, printStartTime: $printStartTime, jobId: $jobId, slicer: $slicer, slicerVersion: $slicerVersion, gcodeStartByte: $gcodeStartByte, gcodeEndByte: $gcodeEndByte, layerCount: $layerCount, objectHeight: $objectHeight, estimatedTime: $estimatedTime, nozzleDiameter: $nozzleDiameter, layerHeight: $layerHeight, firstLayerHeight: $firstLayerHeight, firstLayerTempBed: $firstLayerTempBed, firstLayerTempExtruder: $firstLayerTempExtruder, chamberTemp: $chamberTemp, filamentName: $filamentName, filamentColors: $filamentColors, extruderColors: $extruderColors, filamentTemps: $filamentTemps, filamentType: $filamentType, filamentTotal: $filamentTotal, filamentChangeCount: $filamentChangeCount, filamentWeightTotal: $filamentWeightTotal, filamentWeights: $filamentWeights, mmuPrint: $mmuPrint, referencedTools: $referencedTools, thumbnails: $thumbnails)';
}


}

/// @nodoc
abstract mixin class $GCodeFileCopyWith<$Res>  {
  factory $GCodeFileCopyWith(GCodeFile value, $Res Function(GCodeFile) _then) = _$GCodeFileCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'filename') String name, String parentPath, double modified, int size, double? printStartTime, String? jobId, String? slicer, String? slicerVersion, int? gcodeStartByte, int? gcodeEndByte, int? layerCount, double? objectHeight, double? estimatedTime,@DoubleListConverter() List<double> nozzleDiameter, double? layerHeight, double? firstLayerHeight,@JsonKey(name: 'first_layer_bed_temp') double? firstLayerTempBed,@JsonKey(name: 'first_layer_extr_temp') double? firstLayerTempExtruder, double? chamberTemp, String? filamentName, List<String>? filamentColors, List<String>? extruderColors, List<int>? filamentTemps, String? filamentType, double? filamentTotal, int? filamentChangeCount, double? filamentWeightTotal, List<double>? filamentWeights, int? mmuPrint, List<int>? referencedTools,@JsonKey(fromJson: _sortedThumbnails) List<GCodeThumbnail> thumbnails
});




}
/// @nodoc
class _$GCodeFileCopyWithImpl<$Res>
    implements $GCodeFileCopyWith<$Res> {
  _$GCodeFileCopyWithImpl(this._self, this._then);

  final GCodeFile _self;
  final $Res Function(GCodeFile) _then;

/// Create a copy of GCodeFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? parentPath = null,Object? modified = null,Object? size = null,Object? printStartTime = freezed,Object? jobId = freezed,Object? slicer = freezed,Object? slicerVersion = freezed,Object? gcodeStartByte = freezed,Object? gcodeEndByte = freezed,Object? layerCount = freezed,Object? objectHeight = freezed,Object? estimatedTime = freezed,Object? nozzleDiameter = null,Object? layerHeight = freezed,Object? firstLayerHeight = freezed,Object? firstLayerTempBed = freezed,Object? firstLayerTempExtruder = freezed,Object? chamberTemp = freezed,Object? filamentName = freezed,Object? filamentColors = freezed,Object? extruderColors = freezed,Object? filamentTemps = freezed,Object? filamentType = freezed,Object? filamentTotal = freezed,Object? filamentChangeCount = freezed,Object? filamentWeightTotal = freezed,Object? filamentWeights = freezed,Object? mmuPrint = freezed,Object? referencedTools = freezed,Object? thumbnails = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,parentPath: null == parentPath ? _self.parentPath : parentPath // ignore: cast_nullable_to_non_nullable
as String,modified: null == modified ? _self.modified : modified // ignore: cast_nullable_to_non_nullable
as double,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,printStartTime: freezed == printStartTime ? _self.printStartTime : printStartTime // ignore: cast_nullable_to_non_nullable
as double?,jobId: freezed == jobId ? _self.jobId : jobId // ignore: cast_nullable_to_non_nullable
as String?,slicer: freezed == slicer ? _self.slicer : slicer // ignore: cast_nullable_to_non_nullable
as String?,slicerVersion: freezed == slicerVersion ? _self.slicerVersion : slicerVersion // ignore: cast_nullable_to_non_nullable
as String?,gcodeStartByte: freezed == gcodeStartByte ? _self.gcodeStartByte : gcodeStartByte // ignore: cast_nullable_to_non_nullable
as int?,gcodeEndByte: freezed == gcodeEndByte ? _self.gcodeEndByte : gcodeEndByte // ignore: cast_nullable_to_non_nullable
as int?,layerCount: freezed == layerCount ? _self.layerCount : layerCount // ignore: cast_nullable_to_non_nullable
as int?,objectHeight: freezed == objectHeight ? _self.objectHeight : objectHeight // ignore: cast_nullable_to_non_nullable
as double?,estimatedTime: freezed == estimatedTime ? _self.estimatedTime : estimatedTime // ignore: cast_nullable_to_non_nullable
as double?,nozzleDiameter: null == nozzleDiameter ? _self.nozzleDiameter : nozzleDiameter // ignore: cast_nullable_to_non_nullable
as List<double>,layerHeight: freezed == layerHeight ? _self.layerHeight : layerHeight // ignore: cast_nullable_to_non_nullable
as double?,firstLayerHeight: freezed == firstLayerHeight ? _self.firstLayerHeight : firstLayerHeight // ignore: cast_nullable_to_non_nullable
as double?,firstLayerTempBed: freezed == firstLayerTempBed ? _self.firstLayerTempBed : firstLayerTempBed // ignore: cast_nullable_to_non_nullable
as double?,firstLayerTempExtruder: freezed == firstLayerTempExtruder ? _self.firstLayerTempExtruder : firstLayerTempExtruder // ignore: cast_nullable_to_non_nullable
as double?,chamberTemp: freezed == chamberTemp ? _self.chamberTemp : chamberTemp // ignore: cast_nullable_to_non_nullable
as double?,filamentName: freezed == filamentName ? _self.filamentName : filamentName // ignore: cast_nullable_to_non_nullable
as String?,filamentColors: freezed == filamentColors ? _self.filamentColors : filamentColors // ignore: cast_nullable_to_non_nullable
as List<String>?,extruderColors: freezed == extruderColors ? _self.extruderColors : extruderColors // ignore: cast_nullable_to_non_nullable
as List<String>?,filamentTemps: freezed == filamentTemps ? _self.filamentTemps : filamentTemps // ignore: cast_nullable_to_non_nullable
as List<int>?,filamentType: freezed == filamentType ? _self.filamentType : filamentType // ignore: cast_nullable_to_non_nullable
as String?,filamentTotal: freezed == filamentTotal ? _self.filamentTotal : filamentTotal // ignore: cast_nullable_to_non_nullable
as double?,filamentChangeCount: freezed == filamentChangeCount ? _self.filamentChangeCount : filamentChangeCount // ignore: cast_nullable_to_non_nullable
as int?,filamentWeightTotal: freezed == filamentWeightTotal ? _self.filamentWeightTotal : filamentWeightTotal // ignore: cast_nullable_to_non_nullable
as double?,filamentWeights: freezed == filamentWeights ? _self.filamentWeights : filamentWeights // ignore: cast_nullable_to_non_nullable
as List<double>?,mmuPrint: freezed == mmuPrint ? _self.mmuPrint : mmuPrint // ignore: cast_nullable_to_non_nullable
as int?,referencedTools: freezed == referencedTools ? _self.referencedTools : referencedTools // ignore: cast_nullable_to_non_nullable
as List<int>?,thumbnails: null == thumbnails ? _self.thumbnails : thumbnails // ignore: cast_nullable_to_non_nullable
as List<GCodeThumbnail>,
  ));
}

}


/// Adds pattern-matching-related methods to [GCodeFile].
extension GCodeFilePatterns on GCodeFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GCodeFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GCodeFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GCodeFile value)  $default,){
final _that = this;
switch (_that) {
case _GCodeFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GCodeFile value)?  $default,){
final _that = this;
switch (_that) {
case _GCodeFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'filename')  String name,  String parentPath,  double modified,  int size,  double? printStartTime,  String? jobId,  String? slicer,  String? slicerVersion,  int? gcodeStartByte,  int? gcodeEndByte,  int? layerCount,  double? objectHeight,  double? estimatedTime, @DoubleListConverter()  List<double> nozzleDiameter,  double? layerHeight,  double? firstLayerHeight, @JsonKey(name: 'first_layer_bed_temp')  double? firstLayerTempBed, @JsonKey(name: 'first_layer_extr_temp')  double? firstLayerTempExtruder,  double? chamberTemp,  String? filamentName,  List<String>? filamentColors,  List<String>? extruderColors,  List<int>? filamentTemps,  String? filamentType,  double? filamentTotal,  int? filamentChangeCount,  double? filamentWeightTotal,  List<double>? filamentWeights,  int? mmuPrint,  List<int>? referencedTools, @JsonKey(fromJson: _sortedThumbnails)  List<GCodeThumbnail> thumbnails)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GCodeFile() when $default != null:
return $default(_that.name,_that.parentPath,_that.modified,_that.size,_that.printStartTime,_that.jobId,_that.slicer,_that.slicerVersion,_that.gcodeStartByte,_that.gcodeEndByte,_that.layerCount,_that.objectHeight,_that.estimatedTime,_that.nozzleDiameter,_that.layerHeight,_that.firstLayerHeight,_that.firstLayerTempBed,_that.firstLayerTempExtruder,_that.chamberTemp,_that.filamentName,_that.filamentColors,_that.extruderColors,_that.filamentTemps,_that.filamentType,_that.filamentTotal,_that.filamentChangeCount,_that.filamentWeightTotal,_that.filamentWeights,_that.mmuPrint,_that.referencedTools,_that.thumbnails);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'filename')  String name,  String parentPath,  double modified,  int size,  double? printStartTime,  String? jobId,  String? slicer,  String? slicerVersion,  int? gcodeStartByte,  int? gcodeEndByte,  int? layerCount,  double? objectHeight,  double? estimatedTime, @DoubleListConverter()  List<double> nozzleDiameter,  double? layerHeight,  double? firstLayerHeight, @JsonKey(name: 'first_layer_bed_temp')  double? firstLayerTempBed, @JsonKey(name: 'first_layer_extr_temp')  double? firstLayerTempExtruder,  double? chamberTemp,  String? filamentName,  List<String>? filamentColors,  List<String>? extruderColors,  List<int>? filamentTemps,  String? filamentType,  double? filamentTotal,  int? filamentChangeCount,  double? filamentWeightTotal,  List<double>? filamentWeights,  int? mmuPrint,  List<int>? referencedTools, @JsonKey(fromJson: _sortedThumbnails)  List<GCodeThumbnail> thumbnails)  $default,) {final _that = this;
switch (_that) {
case _GCodeFile():
return $default(_that.name,_that.parentPath,_that.modified,_that.size,_that.printStartTime,_that.jobId,_that.slicer,_that.slicerVersion,_that.gcodeStartByte,_that.gcodeEndByte,_that.layerCount,_that.objectHeight,_that.estimatedTime,_that.nozzleDiameter,_that.layerHeight,_that.firstLayerHeight,_that.firstLayerTempBed,_that.firstLayerTempExtruder,_that.chamberTemp,_that.filamentName,_that.filamentColors,_that.extruderColors,_that.filamentTemps,_that.filamentType,_that.filamentTotal,_that.filamentChangeCount,_that.filamentWeightTotal,_that.filamentWeights,_that.mmuPrint,_that.referencedTools,_that.thumbnails);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'filename')  String name,  String parentPath,  double modified,  int size,  double? printStartTime,  String? jobId,  String? slicer,  String? slicerVersion,  int? gcodeStartByte,  int? gcodeEndByte,  int? layerCount,  double? objectHeight,  double? estimatedTime, @DoubleListConverter()  List<double> nozzleDiameter,  double? layerHeight,  double? firstLayerHeight, @JsonKey(name: 'first_layer_bed_temp')  double? firstLayerTempBed, @JsonKey(name: 'first_layer_extr_temp')  double? firstLayerTempExtruder,  double? chamberTemp,  String? filamentName,  List<String>? filamentColors,  List<String>? extruderColors,  List<int>? filamentTemps,  String? filamentType,  double? filamentTotal,  int? filamentChangeCount,  double? filamentWeightTotal,  List<double>? filamentWeights,  int? mmuPrint,  List<int>? referencedTools, @JsonKey(fromJson: _sortedThumbnails)  List<GCodeThumbnail> thumbnails)?  $default,) {final _that = this;
switch (_that) {
case _GCodeFile() when $default != null:
return $default(_that.name,_that.parentPath,_that.modified,_that.size,_that.printStartTime,_that.jobId,_that.slicer,_that.slicerVersion,_that.gcodeStartByte,_that.gcodeEndByte,_that.layerCount,_that.objectHeight,_that.estimatedTime,_that.nozzleDiameter,_that.layerHeight,_that.firstLayerHeight,_that.firstLayerTempBed,_that.firstLayerTempExtruder,_that.chamberTemp,_that.filamentName,_that.filamentColors,_that.extruderColors,_that.filamentTemps,_that.filamentType,_that.filamentTotal,_that.filamentChangeCount,_that.filamentWeightTotal,_that.filamentWeights,_that.mmuPrint,_that.referencedTools,_that.thumbnails);case _:
  return null;

}
}

}

/// @nodoc

@StringIntegerConverter()
@StringDoubleConverter()
@JsonSerializable(fieldRename: FieldRename.snake)
class _GCodeFile extends GCodeFile {
  const _GCodeFile({@JsonKey(name: 'filename') required this.name, required this.parentPath, required this.modified, required this.size, this.printStartTime, this.jobId, this.slicer, this.slicerVersion, this.gcodeStartByte, this.gcodeEndByte, this.layerCount, this.objectHeight, this.estimatedTime, @DoubleListConverter() final  List<double> nozzleDiameter = const [], this.layerHeight, this.firstLayerHeight, @JsonKey(name: 'first_layer_bed_temp') this.firstLayerTempBed, @JsonKey(name: 'first_layer_extr_temp') this.firstLayerTempExtruder, this.chamberTemp, this.filamentName, final  List<String>? filamentColors, final  List<String>? extruderColors, final  List<int>? filamentTemps, this.filamentType, this.filamentTotal, this.filamentChangeCount, this.filamentWeightTotal, final  List<double>? filamentWeights, this.mmuPrint, final  List<int>? referencedTools, @JsonKey(fromJson: _sortedThumbnails) final  List<GCodeThumbnail> thumbnails = const []}): _nozzleDiameter = nozzleDiameter,_filamentColors = filamentColors,_extruderColors = extruderColors,_filamentTemps = filamentTemps,_filamentWeights = filamentWeights,_referencedTools = referencedTools,_thumbnails = thumbnails,super._();
  factory _GCodeFile.fromJson(Map<String, dynamic> json) => _$GCodeFileFromJson(json);

@override@JsonKey(name: 'filename') final  String name;
@override final  String parentPath;
@override final  double modified;
@override final  int size;
@override final  double? printStartTime;
// The most recent start time the gcode file was printed. Will be null if the file has yet to be printed.
@override final  String? jobId;
// The last history job ID associated with the gcode. Will be null if no job has been associated with the file.
@override final  String? slicer;
@override final  String? slicerVersion;
@override final  int? gcodeStartByte;
@override final  int? gcodeEndByte;
@override final  int? layerCount;
@override final  double? objectHeight;
@override final  double? estimatedTime;
 final  List<double> _nozzleDiameter;
@override@JsonKey()@DoubleListConverter() List<double> get nozzleDiameter {
  if (_nozzleDiameter is EqualUnmodifiableListView) return _nozzleDiameter;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_nozzleDiameter);
}

// This CAN be a list now. I assume for multi toolheads!
@override final  double? layerHeight;
@override final  double? firstLayerHeight;
@override@JsonKey(name: 'first_layer_bed_temp') final  double? firstLayerTempBed;
@override@JsonKey(name: 'first_layer_extr_temp') final  double? firstLayerTempExtruder;
@override final  double? chamberTemp;
@override final  String? filamentName;
 final  List<String>? _filamentColors;
@override List<String>? get filamentColors {
  final value = _filamentColors;
  if (value == null) return null;
  if (_filamentColors is EqualUnmodifiableListView) return _filamentColors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

// #List of filament colors used in #RRGGBB format. TODO: Convert to Color object
 final  List<String>? _extruderColors;
// #List of filament colors used in #RRGGBB format. TODO: Convert to Color object
@override List<String>? get extruderColors {
  final value = _extruderColors;
  if (value == null) return null;
  if (_extruderColors is EqualUnmodifiableListView) return _extruderColors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

// List of slicer defined extruder colors for the print.
 final  List<int>? _filamentTemps;
// List of slicer defined extruder colors for the print.
@override List<int>? get filamentTemps {
  final value = _filamentTemps;
  if (value == null) return null;
  if (_filamentTemps is EqualUnmodifiableListView) return _filamentTemps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

// List of base temperatures for filaments, in Celsius.
@override final  String? filamentType;
@override final  double? filamentTotal;
@override final  int? filamentChangeCount;
// The number of filament changes in the print.
@override final  double? filamentWeightTotal;
 final  List<double>? _filamentWeights;
@override List<double>? get filamentWeights {
  final value = _filamentWeights;
  if (value == null) return null;
  if (_filamentWeights is EqualUnmodifiableListView) return _filamentWeights;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

//List of weights in grams used by each tool in the print.
@override final  int? mmuPrint;
// Identifies a multimaterial print with single extruder.
 final  List<int>? _referencedTools;
// Identifies a multimaterial print with single extruder.
@override List<int>? get referencedTools {
  final value = _referencedTools;
  if (value == null) return null;
  if (_referencedTools is EqualUnmodifiableListView) return _referencedTools;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

// List of tool numbers used in the print.
 final  List<GCodeThumbnail> _thumbnails;
// List of tool numbers used in the print.
@override@JsonKey(fromJson: _sortedThumbnails) List<GCodeThumbnail> get thumbnails {
  if (_thumbnails is EqualUnmodifiableListView) return _thumbnails;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_thumbnails);
}


/// Create a copy of GCodeFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GCodeFileCopyWith<_GCodeFile> get copyWith => __$GCodeFileCopyWithImpl<_GCodeFile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GCodeFileToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GCodeFile&&(identical(other.name, name) || other.name == name)&&(identical(other.parentPath, parentPath) || other.parentPath == parentPath)&&(identical(other.modified, modified) || other.modified == modified)&&(identical(other.size, size) || other.size == size)&&(identical(other.printStartTime, printStartTime) || other.printStartTime == printStartTime)&&(identical(other.jobId, jobId) || other.jobId == jobId)&&(identical(other.slicer, slicer) || other.slicer == slicer)&&(identical(other.slicerVersion, slicerVersion) || other.slicerVersion == slicerVersion)&&(identical(other.gcodeStartByte, gcodeStartByte) || other.gcodeStartByte == gcodeStartByte)&&(identical(other.gcodeEndByte, gcodeEndByte) || other.gcodeEndByte == gcodeEndByte)&&(identical(other.layerCount, layerCount) || other.layerCount == layerCount)&&(identical(other.objectHeight, objectHeight) || other.objectHeight == objectHeight)&&(identical(other.estimatedTime, estimatedTime) || other.estimatedTime == estimatedTime)&&const DeepCollectionEquality().equals(other._nozzleDiameter, _nozzleDiameter)&&(identical(other.layerHeight, layerHeight) || other.layerHeight == layerHeight)&&(identical(other.firstLayerHeight, firstLayerHeight) || other.firstLayerHeight == firstLayerHeight)&&(identical(other.firstLayerTempBed, firstLayerTempBed) || other.firstLayerTempBed == firstLayerTempBed)&&(identical(other.firstLayerTempExtruder, firstLayerTempExtruder) || other.firstLayerTempExtruder == firstLayerTempExtruder)&&(identical(other.chamberTemp, chamberTemp) || other.chamberTemp == chamberTemp)&&(identical(other.filamentName, filamentName) || other.filamentName == filamentName)&&const DeepCollectionEquality().equals(other._filamentColors, _filamentColors)&&const DeepCollectionEquality().equals(other._extruderColors, _extruderColors)&&const DeepCollectionEquality().equals(other._filamentTemps, _filamentTemps)&&(identical(other.filamentType, filamentType) || other.filamentType == filamentType)&&(identical(other.filamentTotal, filamentTotal) || other.filamentTotal == filamentTotal)&&(identical(other.filamentChangeCount, filamentChangeCount) || other.filamentChangeCount == filamentChangeCount)&&(identical(other.filamentWeightTotal, filamentWeightTotal) || other.filamentWeightTotal == filamentWeightTotal)&&const DeepCollectionEquality().equals(other._filamentWeights, _filamentWeights)&&(identical(other.mmuPrint, mmuPrint) || other.mmuPrint == mmuPrint)&&const DeepCollectionEquality().equals(other._referencedTools, _referencedTools)&&const DeepCollectionEquality().equals(other._thumbnails, _thumbnails));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,name,parentPath,modified,size,printStartTime,jobId,slicer,slicerVersion,gcodeStartByte,gcodeEndByte,layerCount,objectHeight,estimatedTime,const DeepCollectionEquality().hash(_nozzleDiameter),layerHeight,firstLayerHeight,firstLayerTempBed,firstLayerTempExtruder,chamberTemp,filamentName,const DeepCollectionEquality().hash(_filamentColors),const DeepCollectionEquality().hash(_extruderColors),const DeepCollectionEquality().hash(_filamentTemps),filamentType,filamentTotal,filamentChangeCount,filamentWeightTotal,const DeepCollectionEquality().hash(_filamentWeights),mmuPrint,const DeepCollectionEquality().hash(_referencedTools),const DeepCollectionEquality().hash(_thumbnails)]);

@override
String toString() {
  return 'GCodeFile(name: $name, parentPath: $parentPath, modified: $modified, size: $size, printStartTime: $printStartTime, jobId: $jobId, slicer: $slicer, slicerVersion: $slicerVersion, gcodeStartByte: $gcodeStartByte, gcodeEndByte: $gcodeEndByte, layerCount: $layerCount, objectHeight: $objectHeight, estimatedTime: $estimatedTime, nozzleDiameter: $nozzleDiameter, layerHeight: $layerHeight, firstLayerHeight: $firstLayerHeight, firstLayerTempBed: $firstLayerTempBed, firstLayerTempExtruder: $firstLayerTempExtruder, chamberTemp: $chamberTemp, filamentName: $filamentName, filamentColors: $filamentColors, extruderColors: $extruderColors, filamentTemps: $filamentTemps, filamentType: $filamentType, filamentTotal: $filamentTotal, filamentChangeCount: $filamentChangeCount, filamentWeightTotal: $filamentWeightTotal, filamentWeights: $filamentWeights, mmuPrint: $mmuPrint, referencedTools: $referencedTools, thumbnails: $thumbnails)';
}


}

/// @nodoc
abstract mixin class _$GCodeFileCopyWith<$Res> implements $GCodeFileCopyWith<$Res> {
  factory _$GCodeFileCopyWith(_GCodeFile value, $Res Function(_GCodeFile) _then) = __$GCodeFileCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'filename') String name, String parentPath, double modified, int size, double? printStartTime, String? jobId, String? slicer, String? slicerVersion, int? gcodeStartByte, int? gcodeEndByte, int? layerCount, double? objectHeight, double? estimatedTime,@DoubleListConverter() List<double> nozzleDiameter, double? layerHeight, double? firstLayerHeight,@JsonKey(name: 'first_layer_bed_temp') double? firstLayerTempBed,@JsonKey(name: 'first_layer_extr_temp') double? firstLayerTempExtruder, double? chamberTemp, String? filamentName, List<String>? filamentColors, List<String>? extruderColors, List<int>? filamentTemps, String? filamentType, double? filamentTotal, int? filamentChangeCount, double? filamentWeightTotal, List<double>? filamentWeights, int? mmuPrint, List<int>? referencedTools,@JsonKey(fromJson: _sortedThumbnails) List<GCodeThumbnail> thumbnails
});




}
/// @nodoc
class __$GCodeFileCopyWithImpl<$Res>
    implements _$GCodeFileCopyWith<$Res> {
  __$GCodeFileCopyWithImpl(this._self, this._then);

  final _GCodeFile _self;
  final $Res Function(_GCodeFile) _then;

/// Create a copy of GCodeFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? parentPath = null,Object? modified = null,Object? size = null,Object? printStartTime = freezed,Object? jobId = freezed,Object? slicer = freezed,Object? slicerVersion = freezed,Object? gcodeStartByte = freezed,Object? gcodeEndByte = freezed,Object? layerCount = freezed,Object? objectHeight = freezed,Object? estimatedTime = freezed,Object? nozzleDiameter = null,Object? layerHeight = freezed,Object? firstLayerHeight = freezed,Object? firstLayerTempBed = freezed,Object? firstLayerTempExtruder = freezed,Object? chamberTemp = freezed,Object? filamentName = freezed,Object? filamentColors = freezed,Object? extruderColors = freezed,Object? filamentTemps = freezed,Object? filamentType = freezed,Object? filamentTotal = freezed,Object? filamentChangeCount = freezed,Object? filamentWeightTotal = freezed,Object? filamentWeights = freezed,Object? mmuPrint = freezed,Object? referencedTools = freezed,Object? thumbnails = null,}) {
  return _then(_GCodeFile(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,parentPath: null == parentPath ? _self.parentPath : parentPath // ignore: cast_nullable_to_non_nullable
as String,modified: null == modified ? _self.modified : modified // ignore: cast_nullable_to_non_nullable
as double,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,printStartTime: freezed == printStartTime ? _self.printStartTime : printStartTime // ignore: cast_nullable_to_non_nullable
as double?,jobId: freezed == jobId ? _self.jobId : jobId // ignore: cast_nullable_to_non_nullable
as String?,slicer: freezed == slicer ? _self.slicer : slicer // ignore: cast_nullable_to_non_nullable
as String?,slicerVersion: freezed == slicerVersion ? _self.slicerVersion : slicerVersion // ignore: cast_nullable_to_non_nullable
as String?,gcodeStartByte: freezed == gcodeStartByte ? _self.gcodeStartByte : gcodeStartByte // ignore: cast_nullable_to_non_nullable
as int?,gcodeEndByte: freezed == gcodeEndByte ? _self.gcodeEndByte : gcodeEndByte // ignore: cast_nullable_to_non_nullable
as int?,layerCount: freezed == layerCount ? _self.layerCount : layerCount // ignore: cast_nullable_to_non_nullable
as int?,objectHeight: freezed == objectHeight ? _self.objectHeight : objectHeight // ignore: cast_nullable_to_non_nullable
as double?,estimatedTime: freezed == estimatedTime ? _self.estimatedTime : estimatedTime // ignore: cast_nullable_to_non_nullable
as double?,nozzleDiameter: null == nozzleDiameter ? _self._nozzleDiameter : nozzleDiameter // ignore: cast_nullable_to_non_nullable
as List<double>,layerHeight: freezed == layerHeight ? _self.layerHeight : layerHeight // ignore: cast_nullable_to_non_nullable
as double?,firstLayerHeight: freezed == firstLayerHeight ? _self.firstLayerHeight : firstLayerHeight // ignore: cast_nullable_to_non_nullable
as double?,firstLayerTempBed: freezed == firstLayerTempBed ? _self.firstLayerTempBed : firstLayerTempBed // ignore: cast_nullable_to_non_nullable
as double?,firstLayerTempExtruder: freezed == firstLayerTempExtruder ? _self.firstLayerTempExtruder : firstLayerTempExtruder // ignore: cast_nullable_to_non_nullable
as double?,chamberTemp: freezed == chamberTemp ? _self.chamberTemp : chamberTemp // ignore: cast_nullable_to_non_nullable
as double?,filamentName: freezed == filamentName ? _self.filamentName : filamentName // ignore: cast_nullable_to_non_nullable
as String?,filamentColors: freezed == filamentColors ? _self._filamentColors : filamentColors // ignore: cast_nullable_to_non_nullable
as List<String>?,extruderColors: freezed == extruderColors ? _self._extruderColors : extruderColors // ignore: cast_nullable_to_non_nullable
as List<String>?,filamentTemps: freezed == filamentTemps ? _self._filamentTemps : filamentTemps // ignore: cast_nullable_to_non_nullable
as List<int>?,filamentType: freezed == filamentType ? _self.filamentType : filamentType // ignore: cast_nullable_to_non_nullable
as String?,filamentTotal: freezed == filamentTotal ? _self.filamentTotal : filamentTotal // ignore: cast_nullable_to_non_nullable
as double?,filamentChangeCount: freezed == filamentChangeCount ? _self.filamentChangeCount : filamentChangeCount // ignore: cast_nullable_to_non_nullable
as int?,filamentWeightTotal: freezed == filamentWeightTotal ? _self.filamentWeightTotal : filamentWeightTotal // ignore: cast_nullable_to_non_nullable
as double?,filamentWeights: freezed == filamentWeights ? _self._filamentWeights : filamentWeights // ignore: cast_nullable_to_non_nullable
as List<double>?,mmuPrint: freezed == mmuPrint ? _self.mmuPrint : mmuPrint // ignore: cast_nullable_to_non_nullable
as int?,referencedTools: freezed == referencedTools ? _self._referencedTools : referencedTools // ignore: cast_nullable_to_non_nullable
as List<int>?,thumbnails: null == thumbnails ? _self._thumbnails : thumbnails // ignore: cast_nullable_to_non_nullable
as List<GCodeThumbnail>,
  ));
}


}

// dart format on
