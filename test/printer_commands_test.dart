import 'package:flutter_test/flutter_test.dart';
import 'package:k1c_lite/printers/printer_commands.dart';
import 'package:moonraker_core/data/dto/machine/printer_axis_enum.dart';

void main() {
  // K1C limits (stepper_x/y/z position_min/max from the user's printer config).
  const limits = AxisLimits(min: [-7, -1.5, -5], max: [229, 225, 255.5]);
  const pos = [121.898, 86.216, 28.2, 0.89];

  group('usable Z height per printer (ticket v2/07)', () {
    test('automatic: Klipper position_max rounded down to 10 mm (K1C 255.5 → 250)', () {
      expect(AxisLimits.usableHeight(255.5), 250);
      expect(AxisLimits.usableHeight(330), 330);
      expect(AxisLimits.usableHeight(305), 300);
      expect(AxisLimits.usableHeight(9), 9); // tiny travel: keep it
    });

    test('manual override wins', () {
      expect(AxisLimits.usableHeight(255.5, override: 248), 248);
    });

    test('a 330 mm printer gets Z 5..325', () {
      const big = AxisLimits(min: [0, 0, 0], max: [330, 330, 330]);
      expect(big.withSafetyMargins().min[2], 5);
      expect(big.withSafetyMargins().max[2], 325);
    });

    test('override applies to the safe zone', () {
      expect(limits.withSafetyMargins(zHeightOverride: 240).max[2], 235);
    });
  });

  group('jog (absolute G0 to position ± step, kept inside the safety margins)', () {
    // Raw K1C stepper limits; safe zone = 10 mm from X/Y edges, 5 mm from Z limits (user request).
    final safe = limits.withSafetyMargins();

    test('safe zone', () {
      expect(safe.min, [3, 8.5, 5]);
      expect(safe.max, [219, 215, 245]);
    });

    test('X +10 from current position', () {
      expect(PrinterCommands.jog(PrinterAxis.X, 10, gcodePosition: pos, limits: safe), 'G90\nG0 X131.9 F7800');
    });

    test('a 50 mm step stops at the safe edge', () {
      expect(PrinterCommands.jog(PrinterAxis.Y, -50, gcodePosition: [0, 20, 0, 0], limits: safe), 'G90\nG0 Y8.5 F7800');
      expect(PrinterCommands.jog(PrinterAxis.X, 50, gcodePosition: [200, 0, 0, 0], limits: safe), 'G90\nG0 X219 F7800');
    });

    test('Z stops 5 mm from the nozzle (Z5) and 5 mm from the bottom of the 250 mm travel (Z245)', () {
      expect(PrinterCommands.jog(PrinterAxis.Z, 50, gcodePosition: [0, 0, 240, 0], limits: safe), 'G90\nG0 Z245 F600');
      expect(PrinterCommands.jog(PrinterAxis.Z, -10, gcodePosition: [0, 0, 12, 0], limits: safe), 'G90\nG0 Z5 F180');
    });

    test('at the safe edge: no move', () {
      expect(PrinterCommands.jog(PrinterAxis.X, 1, gcodePosition: [219, 0, 0, 0], limits: safe), isNull);
    });

    test('outside the safe zone: never moves further out, never jumps backwards', () {
      // e.g. right after homing, X sits at 229 (beyond the safe max 219)
      expect(PrinterCommands.jog(PrinterAxis.X, 10, gcodePosition: [229, 0, 0, 0], limits: safe), isNull);
      // moving back inwards is allowed
      expect(PrinterCommands.jog(PrinterAxis.X, -1, gcodePosition: [229, 0, 0, 0], limits: safe), 'G90\nG0 X228 F7800');
    });

    test('raising the bed within 50 mm of the nozzle is slow', () {
      expect(PrinterCommands.jog(PrinterAxis.Z, -10, gcodePosition: [0, 0, 40, 0], limits: safe), 'G90\nG0 Z30 F180');
    });

    test('raising the bed into the slow zone: fast down to 50 mm, then slow', () {
      expect(
        PrinterCommands.jog(PrinterAxis.Z, -50, gcodePosition: [0, 0, 80, 0], limits: safe),
        'G90\nG0 Z50 F600\nG0 Z30 F180',
      );
    });

    test('lowering the bed is never slowed', () {
      expect(PrinterCommands.jog(PrinterAxis.Z, 10, gcodePosition: [0, 0, 20, 0], limits: safe), 'G90\nG0 Z30 F600');
    });

    test('even a 1 mm step cannot cross the safe edge', () {
      expect(PrinterCommands.jog(PrinterAxis.Z, 1, gcodePosition: [0, 0, 244.6, 0], limits: safe), 'G90\nG0 Z245 F600');
      expect(PrinterCommands.jog(PrinterAxis.Z, 1, gcodePosition: [0, 0, 245, 0], limits: safe), isNull);
    });

    test('E is not a jog axis', () {
      expect(() => PrinterCommands.jog(PrinterAxis.E, 1, gcodePosition: pos, limits: safe), throwsArgumentError);
    });
  });

  group('quick positions (user request)', () {
    final safe = limits.withSafetyMargins();

    test('head to the bed centre', () {
      expect(PrinterCommands.headToCenter(safe), 'G90\nG0 X111 Y111.75 F7800');
    });

    test('head to the top-right corner, 10 mm from the edges', () {
      expect(PrinterCommands.headToCorner(safe), 'G90\nG0 X219 Y215 F7800');
    });

    test('bed to mid height', () {
      expect(PrinterCommands.bedToMiddle(safe), 'G90\nG0 Z125 F600');
    });
  });

  group('homing required before manual moves', () {
    test('an axis can move only when homed', () {
      expect(PrinterCommands.canJog(PrinterAxis.X, {PrinterAxis.X, PrinterAxis.Y}), isTrue);
      expect(PrinterCommands.canJog(PrinterAxis.Z, {PrinterAxis.X, PrinterAxis.Y}), isFalse);
      expect(PrinterCommands.canJog(PrinterAxis.Y, {}), isFalse);
    });
  });

  test('raising the bed lowers Z on the K1C', () {
    expect(PrinterCommands.bedUpSign, -1);
  });

  test('home commands match the reference app', () {
    expect(PrinterCommands.homeXY, 'G28 X Y');
    expect(PrinterCommands.homeZ, 'G28 Z');
  });

  group('temperatures', () {
    test('nozzle and bed targets', () {
      expect(PrinterCommands.nozzleTemp(220, max: 320), 'M104 S220');
      expect(PrinterCommands.bedTemp(60, max: 135), 'M140 S60');
    });

    test('targets are clamped to 0..max', () {
      expect(PrinterCommands.nozzleTemp(400, max: 320), 'M104 S320');
      expect(PrinterCommands.bedTemp(-5, max: 135), 'M140 S0');
    });
  });

  group('fans', () {
    test('percent becomes SET_FAN_SPEED fraction', () {
      expect(PrinterCommands.fan('model_fan', 50), 'SET_FAN_SPEED FAN=model_fan SPEED=0.5');
      expect(PrinterCommands.fan('side_fan', 100), 'SET_FAN_SPEED FAN=side_fan SPEED=1');
      expect(PrinterCommands.fan('chassis_fan', 0), 'SET_FAN_SPEED FAN=chassis_fan SPEED=0');
      expect(PrinterCommands.fan('model_fan', 33), 'SET_FAN_SPEED FAN=model_fan SPEED=0.33');
    });

    test('switch on returns to the last used %, 100 % when unknown (ticket v2/04, G8)', () {
      expect(PrinterCommands.fanSwitchOnTarget(null), 100);
      expect(PrinterCommands.fanSwitchOnTarget(0), 100);
      expect(PrinterCommands.fanSwitchOnTarget(35), 35);
      expect(PrinterCommands.fanSwitchOnTarget(250), 100);
    });

    test('icon spin speed is proportional to % (G9), still when off', () {
      expect(PrinterCommands.fanTurnsPerSecond(0), 0);
      expect(PrinterCommands.fanTurnsPerSecond(1), greaterThan(0));
      expect(PrinterCommands.fanTurnsPerSecond(100), greaterThan(PrinterCommands.fanTurnsPerSecond(50)));
      expect(PrinterCommands.fanTurnsPerSecond(50), greaterThan(PrinterCommands.fanTurnsPerSecond(10)));
      expect(PrinterCommands.fanTurnsPerSecond(100), lessThanOrEqualTo(3));
    });
  });

  test('extrude / retract heat the nozzle first, relative E', () {
    expect(PrinterCommands.extrude(220, 10), 'M109 S220\nM83\nG1 E10 F300');
    expect(PrinterCommands.extrude(220, -10), 'M109 S220\nM83\nG1 E-10 F300');
  });
}
