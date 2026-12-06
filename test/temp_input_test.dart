import 'package:flutter_test/flutter_test.dart';
import 'package:k1c_lite/printers/printer_commands.dart';

void main() {
  test('heaters: labels and commands clamped to the printer max', () {
    expect(Heater.nozzle.label, 'Bocal');
    expect(Heater.bed.label, 'Cama quente');
    expect(Heater.nozzle.command(220, max: 300), 'M104 S220');
    expect(Heater.bed.command(500, max: 110), 'M140 S110');
  });

  group('Sim button (ticket v2/05)', () {
    test('grey while the typed value equals the setpoint', () {
      expect(TempInput.canConfirm(0, setpoint: 0, max: 300), isFalse);
      expect(TempInput.canConfirm(220, setpoint: 220.0, max: 300), isFalse);
    });

    test('green when a different valid value is typed', () {
      expect(TempInput.canConfirm(50, setpoint: 0, max: 300), isTrue);
      expect(TempInput.canConfirm(0, setpoint: 220, max: 300), isTrue); // turning off
    });

    test('grey for empty or out-of-range values', () {
      expect(TempInput.canConfirm(null, setpoint: 0, max: 300), isFalse);
      expect(TempInput.canConfirm(301, setpoint: 0, max: 300), isFalse);
    });
  });

  test('− / + steps of 1 °C stay within 0..max', () {
    expect(TempInput.step(50, 1, max: 300), 51);
    expect(TempInput.step(0, -1, max: 300), 0);
    expect(TempInput.step(300, 1, max: 300), 300);
    expect(TempInput.step(null, 1, max: 300), 1);
  });

  test('heating animation only while a target is set', () {
    expect(TempInput.isHeating(0), isFalse);
    expect(TempInput.isHeating(null), isFalse);
    expect(TempInput.isHeating(60), isTrue);
  });
}
