// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'printer.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Printer {

 Toolhead get toolhead; List<Extruder> get extruders; HeaterBed? get heaterBed; PrintFan? get printFan; GCodeMove get gCodeMove; MotionReport? get motionReport; DisplayStatus? get displayStatus; PrintStats get print; ExcludeObject? get excludeObject; ConfigFile get configFile; VirtualSdCard? get virtualSdCard; ManualProbe? get manualProbe; BedScrew? get bedScrew; ScrewsTiltAdjust? get screwsTiltAdjust; FirmwareRetraction? get firmwareRetraction; BedMesh? get bedMesh; GCodeFile? get currentFile; ZThermalAdjust? get zThermalAdjust; Beacon? get beacon; PrintTaskConfig? get printTaskConfig;// Custom Snapmaker U1 object!
 Map<(ConfigFileObjectIdentifiers, String), NamedFan> get fans; Map<String, TemperatureSensor> get temperatureSensors; Map<(ConfigFileObjectIdentifiers, String), Pin> get outputPins; List<String> get queryableObjects; Map<String, GcodeMacro> get gcodeMacros; Map<(ConfigFileObjectIdentifiers, String), Led> get leds; Map<String, GenericHeater> get genericHeaters; Map<(ConfigFileObjectIdentifiers, String), FilamentSensor> get filamentSensors;
/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PrinterCopyWith<Printer> get copyWith => _$PrinterCopyWithImpl<Printer>(this as Printer, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Printer&&(identical(other.toolhead, toolhead) || other.toolhead == toolhead)&&const DeepCollectionEquality().equals(other.extruders, extruders)&&(identical(other.heaterBed, heaterBed) || other.heaterBed == heaterBed)&&(identical(other.printFan, printFan) || other.printFan == printFan)&&(identical(other.gCodeMove, gCodeMove) || other.gCodeMove == gCodeMove)&&(identical(other.motionReport, motionReport) || other.motionReport == motionReport)&&(identical(other.displayStatus, displayStatus) || other.displayStatus == displayStatus)&&(identical(other.print, print) || other.print == print)&&(identical(other.excludeObject, excludeObject) || other.excludeObject == excludeObject)&&(identical(other.configFile, configFile) || other.configFile == configFile)&&(identical(other.virtualSdCard, virtualSdCard) || other.virtualSdCard == virtualSdCard)&&(identical(other.manualProbe, manualProbe) || other.manualProbe == manualProbe)&&(identical(other.bedScrew, bedScrew) || other.bedScrew == bedScrew)&&(identical(other.screwsTiltAdjust, screwsTiltAdjust) || other.screwsTiltAdjust == screwsTiltAdjust)&&(identical(other.firmwareRetraction, firmwareRetraction) || other.firmwareRetraction == firmwareRetraction)&&(identical(other.bedMesh, bedMesh) || other.bedMesh == bedMesh)&&(identical(other.currentFile, currentFile) || other.currentFile == currentFile)&&(identical(other.zThermalAdjust, zThermalAdjust) || other.zThermalAdjust == zThermalAdjust)&&(identical(other.beacon, beacon) || other.beacon == beacon)&&(identical(other.printTaskConfig, printTaskConfig) || other.printTaskConfig == printTaskConfig)&&const DeepCollectionEquality().equals(other.fans, fans)&&const DeepCollectionEquality().equals(other.temperatureSensors, temperatureSensors)&&const DeepCollectionEquality().equals(other.outputPins, outputPins)&&const DeepCollectionEquality().equals(other.queryableObjects, queryableObjects)&&const DeepCollectionEquality().equals(other.gcodeMacros, gcodeMacros)&&const DeepCollectionEquality().equals(other.leds, leds)&&const DeepCollectionEquality().equals(other.genericHeaters, genericHeaters)&&const DeepCollectionEquality().equals(other.filamentSensors, filamentSensors));
}


@override
int get hashCode => Object.hashAll([runtimeType,toolhead,const DeepCollectionEquality().hash(extruders),heaterBed,printFan,gCodeMove,motionReport,displayStatus,print,excludeObject,configFile,virtualSdCard,manualProbe,bedScrew,screwsTiltAdjust,firmwareRetraction,bedMesh,currentFile,zThermalAdjust,beacon,printTaskConfig,const DeepCollectionEquality().hash(fans),const DeepCollectionEquality().hash(temperatureSensors),const DeepCollectionEquality().hash(outputPins),const DeepCollectionEquality().hash(queryableObjects),const DeepCollectionEquality().hash(gcodeMacros),const DeepCollectionEquality().hash(leds),const DeepCollectionEquality().hash(genericHeaters),const DeepCollectionEquality().hash(filamentSensors)]);

@override
String toString() {
  return 'Printer(toolhead: $toolhead, extruders: $extruders, heaterBed: $heaterBed, printFan: $printFan, gCodeMove: $gCodeMove, motionReport: $motionReport, displayStatus: $displayStatus, print: $print, excludeObject: $excludeObject, configFile: $configFile, virtualSdCard: $virtualSdCard, manualProbe: $manualProbe, bedScrew: $bedScrew, screwsTiltAdjust: $screwsTiltAdjust, firmwareRetraction: $firmwareRetraction, bedMesh: $bedMesh, currentFile: $currentFile, zThermalAdjust: $zThermalAdjust, beacon: $beacon, printTaskConfig: $printTaskConfig, fans: $fans, temperatureSensors: $temperatureSensors, outputPins: $outputPins, queryableObjects: $queryableObjects, gcodeMacros: $gcodeMacros, leds: $leds, genericHeaters: $genericHeaters, filamentSensors: $filamentSensors)';
}


}

/// @nodoc
abstract mixin class $PrinterCopyWith<$Res>  {
  factory $PrinterCopyWith(Printer value, $Res Function(Printer) _then) = _$PrinterCopyWithImpl;
@useResult
$Res call({
 Toolhead toolhead, List<Extruder> extruders, HeaterBed? heaterBed, PrintFan? printFan, GCodeMove gCodeMove, MotionReport? motionReport, DisplayStatus? displayStatus, PrintStats print, ExcludeObject? excludeObject, ConfigFile configFile, VirtualSdCard? virtualSdCard, ManualProbe? manualProbe, BedScrew? bedScrew, ScrewsTiltAdjust? screwsTiltAdjust, FirmwareRetraction? firmwareRetraction, BedMesh? bedMesh, GCodeFile? currentFile, ZThermalAdjust? zThermalAdjust, Beacon? beacon, PrintTaskConfig? printTaskConfig, Map<(ConfigFileObjectIdentifiers, String), NamedFan> fans, Map<String, TemperatureSensor> temperatureSensors, Map<(ConfigFileObjectIdentifiers, String), Pin> outputPins, List<String> queryableObjects, Map<String, GcodeMacro> gcodeMacros, Map<(ConfigFileObjectIdentifiers, String), Led> leds, Map<String, GenericHeater> genericHeaters, Map<(ConfigFileObjectIdentifiers, String), FilamentSensor> filamentSensors
});


$ToolheadCopyWith<$Res> get toolhead;$HeaterBedCopyWith<$Res>? get heaterBed;$PrintFanCopyWith<$Res>? get printFan;$GCodeMoveCopyWith<$Res> get gCodeMove;$MotionReportCopyWith<$Res>? get motionReport;$DisplayStatusCopyWith<$Res>? get displayStatus;$PrintStatsCopyWith<$Res> get print;$ExcludeObjectCopyWith<$Res>? get excludeObject;$VirtualSdCardCopyWith<$Res>? get virtualSdCard;$ManualProbeCopyWith<$Res>? get manualProbe;$BedScrewCopyWith<$Res>? get bedScrew;$ScrewsTiltAdjustCopyWith<$Res>? get screwsTiltAdjust;$FirmwareRetractionCopyWith<$Res>? get firmwareRetraction;$BedMeshCopyWith<$Res>? get bedMesh;$GCodeFileCopyWith<$Res>? get currentFile;$ZThermalAdjustCopyWith<$Res>? get zThermalAdjust;$BeaconCopyWith<$Res>? get beacon;$PrintTaskConfigCopyWith<$Res>? get printTaskConfig;

}
/// @nodoc
class _$PrinterCopyWithImpl<$Res>
    implements $PrinterCopyWith<$Res> {
  _$PrinterCopyWithImpl(this._self, this._then);

  final Printer _self;
  final $Res Function(Printer) _then;

/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? toolhead = null,Object? extruders = null,Object? heaterBed = freezed,Object? printFan = freezed,Object? gCodeMove = null,Object? motionReport = freezed,Object? displayStatus = freezed,Object? print = null,Object? excludeObject = freezed,Object? configFile = null,Object? virtualSdCard = freezed,Object? manualProbe = freezed,Object? bedScrew = freezed,Object? screwsTiltAdjust = freezed,Object? firmwareRetraction = freezed,Object? bedMesh = freezed,Object? currentFile = freezed,Object? zThermalAdjust = freezed,Object? beacon = freezed,Object? printTaskConfig = freezed,Object? fans = null,Object? temperatureSensors = null,Object? outputPins = null,Object? queryableObjects = null,Object? gcodeMacros = null,Object? leds = null,Object? genericHeaters = null,Object? filamentSensors = null,}) {
  return _then(_self.copyWith(
toolhead: null == toolhead ? _self.toolhead : toolhead // ignore: cast_nullable_to_non_nullable
as Toolhead,extruders: null == extruders ? _self.extruders : extruders // ignore: cast_nullable_to_non_nullable
as List<Extruder>,heaterBed: freezed == heaterBed ? _self.heaterBed : heaterBed // ignore: cast_nullable_to_non_nullable
as HeaterBed?,printFan: freezed == printFan ? _self.printFan : printFan // ignore: cast_nullable_to_non_nullable
as PrintFan?,gCodeMove: null == gCodeMove ? _self.gCodeMove : gCodeMove // ignore: cast_nullable_to_non_nullable
as GCodeMove,motionReport: freezed == motionReport ? _self.motionReport : motionReport // ignore: cast_nullable_to_non_nullable
as MotionReport?,displayStatus: freezed == displayStatus ? _self.displayStatus : displayStatus // ignore: cast_nullable_to_non_nullable
as DisplayStatus?,print: null == print ? _self.print : print // ignore: cast_nullable_to_non_nullable
as PrintStats,excludeObject: freezed == excludeObject ? _self.excludeObject : excludeObject // ignore: cast_nullable_to_non_nullable
as ExcludeObject?,configFile: null == configFile ? _self.configFile : configFile // ignore: cast_nullable_to_non_nullable
as ConfigFile,virtualSdCard: freezed == virtualSdCard ? _self.virtualSdCard : virtualSdCard // ignore: cast_nullable_to_non_nullable
as VirtualSdCard?,manualProbe: freezed == manualProbe ? _self.manualProbe : manualProbe // ignore: cast_nullable_to_non_nullable
as ManualProbe?,bedScrew: freezed == bedScrew ? _self.bedScrew : bedScrew // ignore: cast_nullable_to_non_nullable
as BedScrew?,screwsTiltAdjust: freezed == screwsTiltAdjust ? _self.screwsTiltAdjust : screwsTiltAdjust // ignore: cast_nullable_to_non_nullable
as ScrewsTiltAdjust?,firmwareRetraction: freezed == firmwareRetraction ? _self.firmwareRetraction : firmwareRetraction // ignore: cast_nullable_to_non_nullable
as FirmwareRetraction?,bedMesh: freezed == bedMesh ? _self.bedMesh : bedMesh // ignore: cast_nullable_to_non_nullable
as BedMesh?,currentFile: freezed == currentFile ? _self.currentFile : currentFile // ignore: cast_nullable_to_non_nullable
as GCodeFile?,zThermalAdjust: freezed == zThermalAdjust ? _self.zThermalAdjust : zThermalAdjust // ignore: cast_nullable_to_non_nullable
as ZThermalAdjust?,beacon: freezed == beacon ? _self.beacon : beacon // ignore: cast_nullable_to_non_nullable
as Beacon?,printTaskConfig: freezed == printTaskConfig ? _self.printTaskConfig : printTaskConfig // ignore: cast_nullable_to_non_nullable
as PrintTaskConfig?,fans: null == fans ? _self.fans : fans // ignore: cast_nullable_to_non_nullable
as Map<(ConfigFileObjectIdentifiers, String), NamedFan>,temperatureSensors: null == temperatureSensors ? _self.temperatureSensors : temperatureSensors // ignore: cast_nullable_to_non_nullable
as Map<String, TemperatureSensor>,outputPins: null == outputPins ? _self.outputPins : outputPins // ignore: cast_nullable_to_non_nullable
as Map<(ConfigFileObjectIdentifiers, String), Pin>,queryableObjects: null == queryableObjects ? _self.queryableObjects : queryableObjects // ignore: cast_nullable_to_non_nullable
as List<String>,gcodeMacros: null == gcodeMacros ? _self.gcodeMacros : gcodeMacros // ignore: cast_nullable_to_non_nullable
as Map<String, GcodeMacro>,leds: null == leds ? _self.leds : leds // ignore: cast_nullable_to_non_nullable
as Map<(ConfigFileObjectIdentifiers, String), Led>,genericHeaters: null == genericHeaters ? _self.genericHeaters : genericHeaters // ignore: cast_nullable_to_non_nullable
as Map<String, GenericHeater>,filamentSensors: null == filamentSensors ? _self.filamentSensors : filamentSensors // ignore: cast_nullable_to_non_nullable
as Map<(ConfigFileObjectIdentifiers, String), FilamentSensor>,
  ));
}
/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ToolheadCopyWith<$Res> get toolhead {
  
  return $ToolheadCopyWith<$Res>(_self.toolhead, (value) {
    return _then(_self.copyWith(toolhead: value));
  });
}/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HeaterBedCopyWith<$Res>? get heaterBed {
    if (_self.heaterBed == null) {
    return null;
  }

  return $HeaterBedCopyWith<$Res>(_self.heaterBed!, (value) {
    return _then(_self.copyWith(heaterBed: value));
  });
}/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PrintFanCopyWith<$Res>? get printFan {
    if (_self.printFan == null) {
    return null;
  }

  return $PrintFanCopyWith<$Res>(_self.printFan!, (value) {
    return _then(_self.copyWith(printFan: value));
  });
}/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GCodeMoveCopyWith<$Res> get gCodeMove {
  
  return $GCodeMoveCopyWith<$Res>(_self.gCodeMove, (value) {
    return _then(_self.copyWith(gCodeMove: value));
  });
}/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MotionReportCopyWith<$Res>? get motionReport {
    if (_self.motionReport == null) {
    return null;
  }

  return $MotionReportCopyWith<$Res>(_self.motionReport!, (value) {
    return _then(_self.copyWith(motionReport: value));
  });
}/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DisplayStatusCopyWith<$Res>? get displayStatus {
    if (_self.displayStatus == null) {
    return null;
  }

  return $DisplayStatusCopyWith<$Res>(_self.displayStatus!, (value) {
    return _then(_self.copyWith(displayStatus: value));
  });
}/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PrintStatsCopyWith<$Res> get print {
  
  return $PrintStatsCopyWith<$Res>(_self.print, (value) {
    return _then(_self.copyWith(print: value));
  });
}/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExcludeObjectCopyWith<$Res>? get excludeObject {
    if (_self.excludeObject == null) {
    return null;
  }

  return $ExcludeObjectCopyWith<$Res>(_self.excludeObject!, (value) {
    return _then(_self.copyWith(excludeObject: value));
  });
}/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VirtualSdCardCopyWith<$Res>? get virtualSdCard {
    if (_self.virtualSdCard == null) {
    return null;
  }

  return $VirtualSdCardCopyWith<$Res>(_self.virtualSdCard!, (value) {
    return _then(_self.copyWith(virtualSdCard: value));
  });
}/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ManualProbeCopyWith<$Res>? get manualProbe {
    if (_self.manualProbe == null) {
    return null;
  }

  return $ManualProbeCopyWith<$Res>(_self.manualProbe!, (value) {
    return _then(_self.copyWith(manualProbe: value));
  });
}/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BedScrewCopyWith<$Res>? get bedScrew {
    if (_self.bedScrew == null) {
    return null;
  }

  return $BedScrewCopyWith<$Res>(_self.bedScrew!, (value) {
    return _then(_self.copyWith(bedScrew: value));
  });
}/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScrewsTiltAdjustCopyWith<$Res>? get screwsTiltAdjust {
    if (_self.screwsTiltAdjust == null) {
    return null;
  }

  return $ScrewsTiltAdjustCopyWith<$Res>(_self.screwsTiltAdjust!, (value) {
    return _then(_self.copyWith(screwsTiltAdjust: value));
  });
}/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FirmwareRetractionCopyWith<$Res>? get firmwareRetraction {
    if (_self.firmwareRetraction == null) {
    return null;
  }

  return $FirmwareRetractionCopyWith<$Res>(_self.firmwareRetraction!, (value) {
    return _then(_self.copyWith(firmwareRetraction: value));
  });
}/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BedMeshCopyWith<$Res>? get bedMesh {
    if (_self.bedMesh == null) {
    return null;
  }

  return $BedMeshCopyWith<$Res>(_self.bedMesh!, (value) {
    return _then(_self.copyWith(bedMesh: value));
  });
}/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GCodeFileCopyWith<$Res>? get currentFile {
    if (_self.currentFile == null) {
    return null;
  }

  return $GCodeFileCopyWith<$Res>(_self.currentFile!, (value) {
    return _then(_self.copyWith(currentFile: value));
  });
}/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ZThermalAdjustCopyWith<$Res>? get zThermalAdjust {
    if (_self.zThermalAdjust == null) {
    return null;
  }

  return $ZThermalAdjustCopyWith<$Res>(_self.zThermalAdjust!, (value) {
    return _then(_self.copyWith(zThermalAdjust: value));
  });
}/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BeaconCopyWith<$Res>? get beacon {
    if (_self.beacon == null) {
    return null;
  }

  return $BeaconCopyWith<$Res>(_self.beacon!, (value) {
    return _then(_self.copyWith(beacon: value));
  });
}/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PrintTaskConfigCopyWith<$Res>? get printTaskConfig {
    if (_self.printTaskConfig == null) {
    return null;
  }

  return $PrintTaskConfigCopyWith<$Res>(_self.printTaskConfig!, (value) {
    return _then(_self.copyWith(printTaskConfig: value));
  });
}
}


/// Adds pattern-matching-related methods to [Printer].
extension PrinterPatterns on Printer {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Printer value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Printer() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Printer value)  $default,){
final _that = this;
switch (_that) {
case _Printer():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Printer value)?  $default,){
final _that = this;
switch (_that) {
case _Printer() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Toolhead toolhead,  List<Extruder> extruders,  HeaterBed? heaterBed,  PrintFan? printFan,  GCodeMove gCodeMove,  MotionReport? motionReport,  DisplayStatus? displayStatus,  PrintStats print,  ExcludeObject? excludeObject,  ConfigFile configFile,  VirtualSdCard? virtualSdCard,  ManualProbe? manualProbe,  BedScrew? bedScrew,  ScrewsTiltAdjust? screwsTiltAdjust,  FirmwareRetraction? firmwareRetraction,  BedMesh? bedMesh,  GCodeFile? currentFile,  ZThermalAdjust? zThermalAdjust,  Beacon? beacon,  PrintTaskConfig? printTaskConfig,  Map<(ConfigFileObjectIdentifiers, String), NamedFan> fans,  Map<String, TemperatureSensor> temperatureSensors,  Map<(ConfigFileObjectIdentifiers, String), Pin> outputPins,  List<String> queryableObjects,  Map<String, GcodeMacro> gcodeMacros,  Map<(ConfigFileObjectIdentifiers, String), Led> leds,  Map<String, GenericHeater> genericHeaters,  Map<(ConfigFileObjectIdentifiers, String), FilamentSensor> filamentSensors)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Printer() when $default != null:
return $default(_that.toolhead,_that.extruders,_that.heaterBed,_that.printFan,_that.gCodeMove,_that.motionReport,_that.displayStatus,_that.print,_that.excludeObject,_that.configFile,_that.virtualSdCard,_that.manualProbe,_that.bedScrew,_that.screwsTiltAdjust,_that.firmwareRetraction,_that.bedMesh,_that.currentFile,_that.zThermalAdjust,_that.beacon,_that.printTaskConfig,_that.fans,_that.temperatureSensors,_that.outputPins,_that.queryableObjects,_that.gcodeMacros,_that.leds,_that.genericHeaters,_that.filamentSensors);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Toolhead toolhead,  List<Extruder> extruders,  HeaterBed? heaterBed,  PrintFan? printFan,  GCodeMove gCodeMove,  MotionReport? motionReport,  DisplayStatus? displayStatus,  PrintStats print,  ExcludeObject? excludeObject,  ConfigFile configFile,  VirtualSdCard? virtualSdCard,  ManualProbe? manualProbe,  BedScrew? bedScrew,  ScrewsTiltAdjust? screwsTiltAdjust,  FirmwareRetraction? firmwareRetraction,  BedMesh? bedMesh,  GCodeFile? currentFile,  ZThermalAdjust? zThermalAdjust,  Beacon? beacon,  PrintTaskConfig? printTaskConfig,  Map<(ConfigFileObjectIdentifiers, String), NamedFan> fans,  Map<String, TemperatureSensor> temperatureSensors,  Map<(ConfigFileObjectIdentifiers, String), Pin> outputPins,  List<String> queryableObjects,  Map<String, GcodeMacro> gcodeMacros,  Map<(ConfigFileObjectIdentifiers, String), Led> leds,  Map<String, GenericHeater> genericHeaters,  Map<(ConfigFileObjectIdentifiers, String), FilamentSensor> filamentSensors)  $default,) {final _that = this;
switch (_that) {
case _Printer():
return $default(_that.toolhead,_that.extruders,_that.heaterBed,_that.printFan,_that.gCodeMove,_that.motionReport,_that.displayStatus,_that.print,_that.excludeObject,_that.configFile,_that.virtualSdCard,_that.manualProbe,_that.bedScrew,_that.screwsTiltAdjust,_that.firmwareRetraction,_that.bedMesh,_that.currentFile,_that.zThermalAdjust,_that.beacon,_that.printTaskConfig,_that.fans,_that.temperatureSensors,_that.outputPins,_that.queryableObjects,_that.gcodeMacros,_that.leds,_that.genericHeaters,_that.filamentSensors);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Toolhead toolhead,  List<Extruder> extruders,  HeaterBed? heaterBed,  PrintFan? printFan,  GCodeMove gCodeMove,  MotionReport? motionReport,  DisplayStatus? displayStatus,  PrintStats print,  ExcludeObject? excludeObject,  ConfigFile configFile,  VirtualSdCard? virtualSdCard,  ManualProbe? manualProbe,  BedScrew? bedScrew,  ScrewsTiltAdjust? screwsTiltAdjust,  FirmwareRetraction? firmwareRetraction,  BedMesh? bedMesh,  GCodeFile? currentFile,  ZThermalAdjust? zThermalAdjust,  Beacon? beacon,  PrintTaskConfig? printTaskConfig,  Map<(ConfigFileObjectIdentifiers, String), NamedFan> fans,  Map<String, TemperatureSensor> temperatureSensors,  Map<(ConfigFileObjectIdentifiers, String), Pin> outputPins,  List<String> queryableObjects,  Map<String, GcodeMacro> gcodeMacros,  Map<(ConfigFileObjectIdentifiers, String), Led> leds,  Map<String, GenericHeater> genericHeaters,  Map<(ConfigFileObjectIdentifiers, String), FilamentSensor> filamentSensors)?  $default,) {final _that = this;
switch (_that) {
case _Printer() when $default != null:
return $default(_that.toolhead,_that.extruders,_that.heaterBed,_that.printFan,_that.gCodeMove,_that.motionReport,_that.displayStatus,_that.print,_that.excludeObject,_that.configFile,_that.virtualSdCard,_that.manualProbe,_that.bedScrew,_that.screwsTiltAdjust,_that.firmwareRetraction,_that.bedMesh,_that.currentFile,_that.zThermalAdjust,_that.beacon,_that.printTaskConfig,_that.fans,_that.temperatureSensors,_that.outputPins,_that.queryableObjects,_that.gcodeMacros,_that.leds,_that.genericHeaters,_that.filamentSensors);case _:
  return null;

}
}

}

/// @nodoc


class _Printer extends Printer {
  const _Printer({required this.toolhead, required final  List<Extruder> extruders, required this.heaterBed, required this.printFan, required this.gCodeMove, required this.motionReport, this.displayStatus, required this.print, this.excludeObject, required this.configFile, required this.virtualSdCard, this.manualProbe, this.bedScrew, this.screwsTiltAdjust, this.firmwareRetraction, this.bedMesh, this.currentFile, this.zThermalAdjust, this.beacon, this.printTaskConfig, final  Map<(ConfigFileObjectIdentifiers, String), NamedFan> fans = const {}, final  Map<String, TemperatureSensor> temperatureSensors = const {}, final  Map<(ConfigFileObjectIdentifiers, String), Pin> outputPins = const {}, final  List<String> queryableObjects = const [], final  Map<String, GcodeMacro> gcodeMacros = const {}, final  Map<(ConfigFileObjectIdentifiers, String), Led> leds = const {}, final  Map<String, GenericHeater> genericHeaters = const {}, final  Map<(ConfigFileObjectIdentifiers, String), FilamentSensor> filamentSensors = const {}}): _extruders = extruders,_fans = fans,_temperatureSensors = temperatureSensors,_outputPins = outputPins,_queryableObjects = queryableObjects,_gcodeMacros = gcodeMacros,_leds = leds,_genericHeaters = genericHeaters,_filamentSensors = filamentSensors,super._();
  

@override final  Toolhead toolhead;
 final  List<Extruder> _extruders;
@override List<Extruder> get extruders {
  if (_extruders is EqualUnmodifiableListView) return _extruders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_extruders);
}

@override final  HeaterBed? heaterBed;
@override final  PrintFan? printFan;
@override final  GCodeMove gCodeMove;
@override final  MotionReport? motionReport;
@override final  DisplayStatus? displayStatus;
@override final  PrintStats print;
@override final  ExcludeObject? excludeObject;
@override final  ConfigFile configFile;
@override final  VirtualSdCard? virtualSdCard;
@override final  ManualProbe? manualProbe;
@override final  BedScrew? bedScrew;
@override final  ScrewsTiltAdjust? screwsTiltAdjust;
@override final  FirmwareRetraction? firmwareRetraction;
@override final  BedMesh? bedMesh;
@override final  GCodeFile? currentFile;
@override final  ZThermalAdjust? zThermalAdjust;
@override final  Beacon? beacon;
@override final  PrintTaskConfig? printTaskConfig;
// Custom Snapmaker U1 object!
 final  Map<(ConfigFileObjectIdentifiers, String), NamedFan> _fans;
// Custom Snapmaker U1 object!
@override@JsonKey() Map<(ConfigFileObjectIdentifiers, String), NamedFan> get fans {
  if (_fans is EqualUnmodifiableMapView) return _fans;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_fans);
}

 final  Map<String, TemperatureSensor> _temperatureSensors;
@override@JsonKey() Map<String, TemperatureSensor> get temperatureSensors {
  if (_temperatureSensors is EqualUnmodifiableMapView) return _temperatureSensors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_temperatureSensors);
}

 final  Map<(ConfigFileObjectIdentifiers, String), Pin> _outputPins;
@override@JsonKey() Map<(ConfigFileObjectIdentifiers, String), Pin> get outputPins {
  if (_outputPins is EqualUnmodifiableMapView) return _outputPins;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_outputPins);
}

 final  List<String> _queryableObjects;
@override@JsonKey() List<String> get queryableObjects {
  if (_queryableObjects is EqualUnmodifiableListView) return _queryableObjects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_queryableObjects);
}

 final  Map<String, GcodeMacro> _gcodeMacros;
@override@JsonKey() Map<String, GcodeMacro> get gcodeMacros {
  if (_gcodeMacros is EqualUnmodifiableMapView) return _gcodeMacros;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_gcodeMacros);
}

 final  Map<(ConfigFileObjectIdentifiers, String), Led> _leds;
@override@JsonKey() Map<(ConfigFileObjectIdentifiers, String), Led> get leds {
  if (_leds is EqualUnmodifiableMapView) return _leds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_leds);
}

 final  Map<String, GenericHeater> _genericHeaters;
@override@JsonKey() Map<String, GenericHeater> get genericHeaters {
  if (_genericHeaters is EqualUnmodifiableMapView) return _genericHeaters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_genericHeaters);
}

 final  Map<(ConfigFileObjectIdentifiers, String), FilamentSensor> _filamentSensors;
@override@JsonKey() Map<(ConfigFileObjectIdentifiers, String), FilamentSensor> get filamentSensors {
  if (_filamentSensors is EqualUnmodifiableMapView) return _filamentSensors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_filamentSensors);
}


/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PrinterCopyWith<_Printer> get copyWith => __$PrinterCopyWithImpl<_Printer>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Printer&&(identical(other.toolhead, toolhead) || other.toolhead == toolhead)&&const DeepCollectionEquality().equals(other._extruders, _extruders)&&(identical(other.heaterBed, heaterBed) || other.heaterBed == heaterBed)&&(identical(other.printFan, printFan) || other.printFan == printFan)&&(identical(other.gCodeMove, gCodeMove) || other.gCodeMove == gCodeMove)&&(identical(other.motionReport, motionReport) || other.motionReport == motionReport)&&(identical(other.displayStatus, displayStatus) || other.displayStatus == displayStatus)&&(identical(other.print, print) || other.print == print)&&(identical(other.excludeObject, excludeObject) || other.excludeObject == excludeObject)&&(identical(other.configFile, configFile) || other.configFile == configFile)&&(identical(other.virtualSdCard, virtualSdCard) || other.virtualSdCard == virtualSdCard)&&(identical(other.manualProbe, manualProbe) || other.manualProbe == manualProbe)&&(identical(other.bedScrew, bedScrew) || other.bedScrew == bedScrew)&&(identical(other.screwsTiltAdjust, screwsTiltAdjust) || other.screwsTiltAdjust == screwsTiltAdjust)&&(identical(other.firmwareRetraction, firmwareRetraction) || other.firmwareRetraction == firmwareRetraction)&&(identical(other.bedMesh, bedMesh) || other.bedMesh == bedMesh)&&(identical(other.currentFile, currentFile) || other.currentFile == currentFile)&&(identical(other.zThermalAdjust, zThermalAdjust) || other.zThermalAdjust == zThermalAdjust)&&(identical(other.beacon, beacon) || other.beacon == beacon)&&(identical(other.printTaskConfig, printTaskConfig) || other.printTaskConfig == printTaskConfig)&&const DeepCollectionEquality().equals(other._fans, _fans)&&const DeepCollectionEquality().equals(other._temperatureSensors, _temperatureSensors)&&const DeepCollectionEquality().equals(other._outputPins, _outputPins)&&const DeepCollectionEquality().equals(other._queryableObjects, _queryableObjects)&&const DeepCollectionEquality().equals(other._gcodeMacros, _gcodeMacros)&&const DeepCollectionEquality().equals(other._leds, _leds)&&const DeepCollectionEquality().equals(other._genericHeaters, _genericHeaters)&&const DeepCollectionEquality().equals(other._filamentSensors, _filamentSensors));
}


@override
int get hashCode => Object.hashAll([runtimeType,toolhead,const DeepCollectionEquality().hash(_extruders),heaterBed,printFan,gCodeMove,motionReport,displayStatus,print,excludeObject,configFile,virtualSdCard,manualProbe,bedScrew,screwsTiltAdjust,firmwareRetraction,bedMesh,currentFile,zThermalAdjust,beacon,printTaskConfig,const DeepCollectionEquality().hash(_fans),const DeepCollectionEquality().hash(_temperatureSensors),const DeepCollectionEquality().hash(_outputPins),const DeepCollectionEquality().hash(_queryableObjects),const DeepCollectionEquality().hash(_gcodeMacros),const DeepCollectionEquality().hash(_leds),const DeepCollectionEquality().hash(_genericHeaters),const DeepCollectionEquality().hash(_filamentSensors)]);

@override
String toString() {
  return 'Printer(toolhead: $toolhead, extruders: $extruders, heaterBed: $heaterBed, printFan: $printFan, gCodeMove: $gCodeMove, motionReport: $motionReport, displayStatus: $displayStatus, print: $print, excludeObject: $excludeObject, configFile: $configFile, virtualSdCard: $virtualSdCard, manualProbe: $manualProbe, bedScrew: $bedScrew, screwsTiltAdjust: $screwsTiltAdjust, firmwareRetraction: $firmwareRetraction, bedMesh: $bedMesh, currentFile: $currentFile, zThermalAdjust: $zThermalAdjust, beacon: $beacon, printTaskConfig: $printTaskConfig, fans: $fans, temperatureSensors: $temperatureSensors, outputPins: $outputPins, queryableObjects: $queryableObjects, gcodeMacros: $gcodeMacros, leds: $leds, genericHeaters: $genericHeaters, filamentSensors: $filamentSensors)';
}


}

/// @nodoc
abstract mixin class _$PrinterCopyWith<$Res> implements $PrinterCopyWith<$Res> {
  factory _$PrinterCopyWith(_Printer value, $Res Function(_Printer) _then) = __$PrinterCopyWithImpl;
@override @useResult
$Res call({
 Toolhead toolhead, List<Extruder> extruders, HeaterBed? heaterBed, PrintFan? printFan, GCodeMove gCodeMove, MotionReport? motionReport, DisplayStatus? displayStatus, PrintStats print, ExcludeObject? excludeObject, ConfigFile configFile, VirtualSdCard? virtualSdCard, ManualProbe? manualProbe, BedScrew? bedScrew, ScrewsTiltAdjust? screwsTiltAdjust, FirmwareRetraction? firmwareRetraction, BedMesh? bedMesh, GCodeFile? currentFile, ZThermalAdjust? zThermalAdjust, Beacon? beacon, PrintTaskConfig? printTaskConfig, Map<(ConfigFileObjectIdentifiers, String), NamedFan> fans, Map<String, TemperatureSensor> temperatureSensors, Map<(ConfigFileObjectIdentifiers, String), Pin> outputPins, List<String> queryableObjects, Map<String, GcodeMacro> gcodeMacros, Map<(ConfigFileObjectIdentifiers, String), Led> leds, Map<String, GenericHeater> genericHeaters, Map<(ConfigFileObjectIdentifiers, String), FilamentSensor> filamentSensors
});


@override $ToolheadCopyWith<$Res> get toolhead;@override $HeaterBedCopyWith<$Res>? get heaterBed;@override $PrintFanCopyWith<$Res>? get printFan;@override $GCodeMoveCopyWith<$Res> get gCodeMove;@override $MotionReportCopyWith<$Res>? get motionReport;@override $DisplayStatusCopyWith<$Res>? get displayStatus;@override $PrintStatsCopyWith<$Res> get print;@override $ExcludeObjectCopyWith<$Res>? get excludeObject;@override $VirtualSdCardCopyWith<$Res>? get virtualSdCard;@override $ManualProbeCopyWith<$Res>? get manualProbe;@override $BedScrewCopyWith<$Res>? get bedScrew;@override $ScrewsTiltAdjustCopyWith<$Res>? get screwsTiltAdjust;@override $FirmwareRetractionCopyWith<$Res>? get firmwareRetraction;@override $BedMeshCopyWith<$Res>? get bedMesh;@override $GCodeFileCopyWith<$Res>? get currentFile;@override $ZThermalAdjustCopyWith<$Res>? get zThermalAdjust;@override $BeaconCopyWith<$Res>? get beacon;@override $PrintTaskConfigCopyWith<$Res>? get printTaskConfig;

}
/// @nodoc
class __$PrinterCopyWithImpl<$Res>
    implements _$PrinterCopyWith<$Res> {
  __$PrinterCopyWithImpl(this._self, this._then);

  final _Printer _self;
  final $Res Function(_Printer) _then;

/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? toolhead = null,Object? extruders = null,Object? heaterBed = freezed,Object? printFan = freezed,Object? gCodeMove = null,Object? motionReport = freezed,Object? displayStatus = freezed,Object? print = null,Object? excludeObject = freezed,Object? configFile = null,Object? virtualSdCard = freezed,Object? manualProbe = freezed,Object? bedScrew = freezed,Object? screwsTiltAdjust = freezed,Object? firmwareRetraction = freezed,Object? bedMesh = freezed,Object? currentFile = freezed,Object? zThermalAdjust = freezed,Object? beacon = freezed,Object? printTaskConfig = freezed,Object? fans = null,Object? temperatureSensors = null,Object? outputPins = null,Object? queryableObjects = null,Object? gcodeMacros = null,Object? leds = null,Object? genericHeaters = null,Object? filamentSensors = null,}) {
  return _then(_Printer(
toolhead: null == toolhead ? _self.toolhead : toolhead // ignore: cast_nullable_to_non_nullable
as Toolhead,extruders: null == extruders ? _self._extruders : extruders // ignore: cast_nullable_to_non_nullable
as List<Extruder>,heaterBed: freezed == heaterBed ? _self.heaterBed : heaterBed // ignore: cast_nullable_to_non_nullable
as HeaterBed?,printFan: freezed == printFan ? _self.printFan : printFan // ignore: cast_nullable_to_non_nullable
as PrintFan?,gCodeMove: null == gCodeMove ? _self.gCodeMove : gCodeMove // ignore: cast_nullable_to_non_nullable
as GCodeMove,motionReport: freezed == motionReport ? _self.motionReport : motionReport // ignore: cast_nullable_to_non_nullable
as MotionReport?,displayStatus: freezed == displayStatus ? _self.displayStatus : displayStatus // ignore: cast_nullable_to_non_nullable
as DisplayStatus?,print: null == print ? _self.print : print // ignore: cast_nullable_to_non_nullable
as PrintStats,excludeObject: freezed == excludeObject ? _self.excludeObject : excludeObject // ignore: cast_nullable_to_non_nullable
as ExcludeObject?,configFile: null == configFile ? _self.configFile : configFile // ignore: cast_nullable_to_non_nullable
as ConfigFile,virtualSdCard: freezed == virtualSdCard ? _self.virtualSdCard : virtualSdCard // ignore: cast_nullable_to_non_nullable
as VirtualSdCard?,manualProbe: freezed == manualProbe ? _self.manualProbe : manualProbe // ignore: cast_nullable_to_non_nullable
as ManualProbe?,bedScrew: freezed == bedScrew ? _self.bedScrew : bedScrew // ignore: cast_nullable_to_non_nullable
as BedScrew?,screwsTiltAdjust: freezed == screwsTiltAdjust ? _self.screwsTiltAdjust : screwsTiltAdjust // ignore: cast_nullable_to_non_nullable
as ScrewsTiltAdjust?,firmwareRetraction: freezed == firmwareRetraction ? _self.firmwareRetraction : firmwareRetraction // ignore: cast_nullable_to_non_nullable
as FirmwareRetraction?,bedMesh: freezed == bedMesh ? _self.bedMesh : bedMesh // ignore: cast_nullable_to_non_nullable
as BedMesh?,currentFile: freezed == currentFile ? _self.currentFile : currentFile // ignore: cast_nullable_to_non_nullable
as GCodeFile?,zThermalAdjust: freezed == zThermalAdjust ? _self.zThermalAdjust : zThermalAdjust // ignore: cast_nullable_to_non_nullable
as ZThermalAdjust?,beacon: freezed == beacon ? _self.beacon : beacon // ignore: cast_nullable_to_non_nullable
as Beacon?,printTaskConfig: freezed == printTaskConfig ? _self.printTaskConfig : printTaskConfig // ignore: cast_nullable_to_non_nullable
as PrintTaskConfig?,fans: null == fans ? _self._fans : fans // ignore: cast_nullable_to_non_nullable
as Map<(ConfigFileObjectIdentifiers, String), NamedFan>,temperatureSensors: null == temperatureSensors ? _self._temperatureSensors : temperatureSensors // ignore: cast_nullable_to_non_nullable
as Map<String, TemperatureSensor>,outputPins: null == outputPins ? _self._outputPins : outputPins // ignore: cast_nullable_to_non_nullable
as Map<(ConfigFileObjectIdentifiers, String), Pin>,queryableObjects: null == queryableObjects ? _self._queryableObjects : queryableObjects // ignore: cast_nullable_to_non_nullable
as List<String>,gcodeMacros: null == gcodeMacros ? _self._gcodeMacros : gcodeMacros // ignore: cast_nullable_to_non_nullable
as Map<String, GcodeMacro>,leds: null == leds ? _self._leds : leds // ignore: cast_nullable_to_non_nullable
as Map<(ConfigFileObjectIdentifiers, String), Led>,genericHeaters: null == genericHeaters ? _self._genericHeaters : genericHeaters // ignore: cast_nullable_to_non_nullable
as Map<String, GenericHeater>,filamentSensors: null == filamentSensors ? _self._filamentSensors : filamentSensors // ignore: cast_nullable_to_non_nullable
as Map<(ConfigFileObjectIdentifiers, String), FilamentSensor>,
  ));
}

/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ToolheadCopyWith<$Res> get toolhead {
  
  return $ToolheadCopyWith<$Res>(_self.toolhead, (value) {
    return _then(_self.copyWith(toolhead: value));
  });
}/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HeaterBedCopyWith<$Res>? get heaterBed {
    if (_self.heaterBed == null) {
    return null;
  }

  return $HeaterBedCopyWith<$Res>(_self.heaterBed!, (value) {
    return _then(_self.copyWith(heaterBed: value));
  });
}/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PrintFanCopyWith<$Res>? get printFan {
    if (_self.printFan == null) {
    return null;
  }

  return $PrintFanCopyWith<$Res>(_self.printFan!, (value) {
    return _then(_self.copyWith(printFan: value));
  });
}/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GCodeMoveCopyWith<$Res> get gCodeMove {
  
  return $GCodeMoveCopyWith<$Res>(_self.gCodeMove, (value) {
    return _then(_self.copyWith(gCodeMove: value));
  });
}/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MotionReportCopyWith<$Res>? get motionReport {
    if (_self.motionReport == null) {
    return null;
  }

  return $MotionReportCopyWith<$Res>(_self.motionReport!, (value) {
    return _then(_self.copyWith(motionReport: value));
  });
}/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DisplayStatusCopyWith<$Res>? get displayStatus {
    if (_self.displayStatus == null) {
    return null;
  }

  return $DisplayStatusCopyWith<$Res>(_self.displayStatus!, (value) {
    return _then(_self.copyWith(displayStatus: value));
  });
}/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PrintStatsCopyWith<$Res> get print {
  
  return $PrintStatsCopyWith<$Res>(_self.print, (value) {
    return _then(_self.copyWith(print: value));
  });
}/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExcludeObjectCopyWith<$Res>? get excludeObject {
    if (_self.excludeObject == null) {
    return null;
  }

  return $ExcludeObjectCopyWith<$Res>(_self.excludeObject!, (value) {
    return _then(_self.copyWith(excludeObject: value));
  });
}/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$VirtualSdCardCopyWith<$Res>? get virtualSdCard {
    if (_self.virtualSdCard == null) {
    return null;
  }

  return $VirtualSdCardCopyWith<$Res>(_self.virtualSdCard!, (value) {
    return _then(_self.copyWith(virtualSdCard: value));
  });
}/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ManualProbeCopyWith<$Res>? get manualProbe {
    if (_self.manualProbe == null) {
    return null;
  }

  return $ManualProbeCopyWith<$Res>(_self.manualProbe!, (value) {
    return _then(_self.copyWith(manualProbe: value));
  });
}/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BedScrewCopyWith<$Res>? get bedScrew {
    if (_self.bedScrew == null) {
    return null;
  }

  return $BedScrewCopyWith<$Res>(_self.bedScrew!, (value) {
    return _then(_self.copyWith(bedScrew: value));
  });
}/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScrewsTiltAdjustCopyWith<$Res>? get screwsTiltAdjust {
    if (_self.screwsTiltAdjust == null) {
    return null;
  }

  return $ScrewsTiltAdjustCopyWith<$Res>(_self.screwsTiltAdjust!, (value) {
    return _then(_self.copyWith(screwsTiltAdjust: value));
  });
}/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FirmwareRetractionCopyWith<$Res>? get firmwareRetraction {
    if (_self.firmwareRetraction == null) {
    return null;
  }

  return $FirmwareRetractionCopyWith<$Res>(_self.firmwareRetraction!, (value) {
    return _then(_self.copyWith(firmwareRetraction: value));
  });
}/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BedMeshCopyWith<$Res>? get bedMesh {
    if (_self.bedMesh == null) {
    return null;
  }

  return $BedMeshCopyWith<$Res>(_self.bedMesh!, (value) {
    return _then(_self.copyWith(bedMesh: value));
  });
}/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GCodeFileCopyWith<$Res>? get currentFile {
    if (_self.currentFile == null) {
    return null;
  }

  return $GCodeFileCopyWith<$Res>(_self.currentFile!, (value) {
    return _then(_self.copyWith(currentFile: value));
  });
}/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ZThermalAdjustCopyWith<$Res>? get zThermalAdjust {
    if (_self.zThermalAdjust == null) {
    return null;
  }

  return $ZThermalAdjustCopyWith<$Res>(_self.zThermalAdjust!, (value) {
    return _then(_self.copyWith(zThermalAdjust: value));
  });
}/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BeaconCopyWith<$Res>? get beacon {
    if (_self.beacon == null) {
    return null;
  }

  return $BeaconCopyWith<$Res>(_self.beacon!, (value) {
    return _then(_self.copyWith(beacon: value));
  });
}/// Create a copy of Printer
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PrintTaskConfigCopyWith<$Res>? get printTaskConfig {
    if (_self.printTaskConfig == null) {
    return null;
  }

  return $PrintTaskConfigCopyWith<$Res>(_self.printTaskConfig!, (value) {
    return _then(_self.copyWith(printTaskConfig: value));
  });
}
}

// dart format on
