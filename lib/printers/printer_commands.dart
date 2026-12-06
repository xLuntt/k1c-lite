import 'dart:math' as math;

import 'package:moonraker_core/data/dto/config/config_file_object_identifiers_enum.dart';
import 'package:moonraker_core/data/dto/machine/printer.dart';
import 'package:moonraker_core/data/dto/machine/printer_axis_enum.dart';

/// Soft limits per axis X/Y/Z, from the Klipper stepper config.
class AxisLimits {
  const AxisLimits({required this.min, required this.max});

  final List<double> min;
  final List<double> max;

  factory AxisLimits.of(Printer printer) {
    final steppers = printer.configFile.steppers;
    double lo(String a, double d) => steppers[a]?.positionMin ?? d;
    double hi(String a, double d) => steppers[a]?.positionMax ?? d;
    return AxisLimits(min: [lo('x', 0), lo('y', 0), lo('z', 0)], max: [hi('x', 220), hi('y', 220), hi('z', 250)]);
  }

  /// Manual moves keep the head 10 mm from the X/Y edges and the bed 5 mm from its Z limits (user request).
  static const xyMargin = 10.0;
  static const zMargin = 5.0;

  /// Usable build height: Klipper's stepper_z position_max includes overtravel (K1C: 255.5 for a 250 mm printer)
  /// and no printer config reports the nominal height, so it is rounded down to 10 mm (255.5 → 250, 330 → 330);
  /// the user can override it per printer (ticket v2/07).
  static double usableHeight(double positionMaxZ, {double? override}) {
    if (override != null && override > 0) return override;
    final rounded = (positionMaxZ / 10).floor() * 10.0;
    return rounded > 0 ? rounded : positionMaxZ;
  }

  AxisLimits withSafetyMargins({double? zHeightOverride}) => AxisLimits(
    min: [min[0] + xyMargin, min[1] + xyMargin, math.max(min[2], 0) + zMargin],
    max: [
      max[0] - xyMargin,
      max[1] - xyMargin,
      math.min(max[2], usableHeight(max[2], override: zHeightOverride)) - zMargin,
    ],
  );

  double mid(int axis) => (min[axis] + max[axis]) / 2;
}

/// Speed presets of the reference app's "Velocidade" sheet (M220). The selection always mirrors the
/// printer's live `gcode_move.speed_factor`; the app never sends a speed on its own (ticket v2/01).
enum SpeedPreset {
  high('Alta velocidade', 125),
  normal('Padrão', 100),
  stable('Estável', 50),
  silent('Silencioso', 25);

  const SpeedPreset(this.label, this.percent);

  final String label;
  final int percent;

  String get command => 'M220 S$percent';

  static int? percentOf(double? speedFactor) => speedFactor == null ? null : (speedFactor * 100).round();

  static SpeedPreset? matching(double? speedFactor) {
    final pct = percentOf(speedFactor);
    return values.where((p) => p.percent == pct).firstOrNull;
  }
}

/// The two heaters of the temperature screen (ticket v2/05).
enum Heater {
  bed('Cama quente'),
  nozzle('Bocal');

  const Heater(this.label);

  final String label;

  /// The target the printer reports for this heater.
  double? target(Printer? p) => this == Heater.nozzle ? p?.extruder?.target : p?.heaterBed?.target;

  String command(int target, {required double max}) =>
      this == Heater.nozzle ? PrinterCommands.nozzleTemp(target, max: max) : PrinterCommands.bedTemp(target, max: max);
}

/// Rules of the temperature screen's "Defina temp" field and "Sim" button.
abstract final class TempInput {
  /// "Sim" is green only for a valid value different from the current setpoint.
  static bool canConfirm(int? typed, {required double setpoint, required double max}) =>
      typed != null && typed >= 0 && typed <= max.floor() && typed != setpoint.round();

  static int step(int? value, int delta, {required double max}) => ((value ?? 0) + delta).clamp(0, max.floor());

  /// The wheel's orbiting dot runs while the heater has a target.
  static bool isHeating(double? target) => target != null && target > 0;
}

/// Reference-app commands translated to G-code for Moonraker (ADR 0002). Pure, unit-tested.
abstract final class PrinterCommands {
  static const xyFeedrate = 7800; // mm/min, reference app (Nebula class)
  static const zFeedrate = 600;

  /// Raising the bed closer than this to the nozzle (Z below it) uses [zSlowFeedrate] (user request).
  static const zSlowZone = 50.0;
  static const zSlowFeedrate = 180; // 3 mm/s
  static const extrudeFeedrate = 300;
  static const jogSteps = [1.0, 10.0, 50.0];

  static const pause = 'PAUSE';
  static const resume = 'RESUME';
  static const cancel = 'CANCEL_PRINT';

  static const homeXY = 'G28 X Y';
  static const homeZ = 'G28 Z';

  /// On the K1C the bed moves in Z: raising it towards the nozzle lowers Z.
  static const bedUpSign = -1;

  /// Absolute move to current gcode position + [step], kept inside [limits] (pass the safe zone).
  /// Returns null when there is nothing to do: already at the edge, or outside the zone and
  /// asked to go further out (it never jumps backwards).
  static String? jog(PrinterAxis axis, double step, {required List<double> gcodePosition, required AxisLimits limits}) {
    final i = switch (axis) {
      PrinterAxis.X => 0,
      PrinterAxis.Y => 1,
      PrinterAxis.Z => 2,
      PrinterAxis.E => throw ArgumentError.value(axis, 'axis', 'not a jog axis'),
    };
    final current = gcodePosition[i];
    var target = current + step;
    if (step > 0 && target > limits.max[i]) target = limits.max[i];
    if (step < 0 && target < limits.min[i]) target = limits.min[i];
    final towardsStep = step > 0 ? target > current : target < current;
    if (!towardsStep || (target - current).abs() < 0.005) return null;
    if (axis == PrinterAxis.Z && step < 0 && target < zSlowZone) {
      final slow = 'G0 Z${_num(target)} F$zSlowFeedrate';
      return current > zSlowZone ? 'G90\nG0 Z${_num(zSlowZone)} F$zFeedrate\n$slow' : 'G90\n$slow';
    }
    final feed = axis == PrinterAxis.Z ? zFeedrate : xyFeedrate;
    return 'G90\nG0 ${axis.name}${_num(target)} F$feed';
  }

  /// Manual moves require the axis to be homed, so positions and limits are real (user request).
  static bool canJog(PrinterAxis axis, Set<PrinterAxis> homedAxes) => homedAxes.contains(axis);

  static String headToCenter(AxisLimits safe) => 'G90\nG0 X${_num(safe.mid(0))} Y${_num(safe.mid(1))} F$xyFeedrate';

  /// Top-right corner as seen on the D-pad (X max, Y max), inside the safe zone.
  static String headToCorner(AxisLimits safe) => 'G90\nG0 X${_num(safe.max[0])} Y${_num(safe.max[1])} F$xyFeedrate';

  static String bedToMiddle(AxisLimits safe) => 'G90\nG0 Z${_num(safe.mid(2))} F$zFeedrate';

  static String nozzleTemp(int target, {required double max}) => 'M104 S${target.clamp(0, max.floor())}';

  static String bedTemp(int target, {required double max}) => 'M140 S${target.clamp(0, max.floor())}';

  /// Speed of the fan_generic [name] as the printer reports it, in %.
  static int fanPercent(Printer? p, String name) =>
      ((p?.fans[(ConfigFileObjectIdentifiers.fan_generic, name)]?.speed ?? 0) * 100).round();

  static String fan(String name, int percent) => 'SET_FAN_SPEED FAN=$name SPEED=${_num(percent.clamp(0, 100) / 100)}';

  /// Fan switch turned on: back to the last % the user used, 100 % if none (ticket v2/04).
  static int fanSwitchOnTarget(int? lastPercent) =>
      (lastPercent == null || lastPercent <= 0) ? 100 : lastPercent.clamp(1, 100);

  /// Spinning fan icon: turns per second grows with the fan %; 0 = still.
  static double fanTurnsPerSecond(int percent) => percent <= 0 ? 0 : 0.4 + 2.6 * percent.clamp(0, 100) / 100;

  /// Heats the nozzle (waits), then extrudes (+) or retracts (−) [mm] relatively.
  static String extrude(int nozzleTemp, double mm) => 'M109 S$nozzleTemp\nM83\nG1 E${_num(mm)} F$extrudeFeedrate';

  static String _num(double v) {
    final s = v.toStringAsFixed(2);
    return s.contains('.') ? s.replaceFirst(RegExp(r'\.?0+$'), '') : s;
  }
}
