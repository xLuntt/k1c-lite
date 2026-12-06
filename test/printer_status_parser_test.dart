import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:k1c_lite/printers/printer_status_parser.dart';
import 'package:moonraker_core/data/dto/config/config_file_object_identifiers_enum.dart';
import 'package:moonraker_core/data/dto/machine/print_state_enum.dart';
import 'package:moonraker_core/util/logger.dart';

/// Fixtures captured from the user's K1C (nexusp) while printing.
void main() {
  setUpAll(() => setupIsolateLogger());

  final objects =
      (jsonDecode(File('test/fixtures/k1c_objects_list.json').readAsStringSync())['result']['objects'] as List)
          .cast<String>();
  final status =
      jsonDecode(File('test/fixtures/k1c_objects_query.json').readAsStringSync())['result']['status']
          as Map<String, dynamic>;

  test('builds a Printer from the real K1C query', () {
    final printer = PrinterStatusParser.fromQuery(objects, status);

    expect(printer.print.state, PrintState.printing);
    expect(printer.extruder?.temperature, closeTo(220, 5));
    expect(printer.heaterBed, isNotNull);
    expect(printer.configFile.stepperX?.positionMax, 229);
    for (final fan in ['model_fan', 'side_fan', 'chassis_fan']) {
      expect(printer.fans.containsKey((ConfigFileObjectIdentifiers.fan_generic, fan)), isTrue, reason: fan);
    }
  });

  test('applies a partial status update', () {
    final printer = PrinterStatusParser.fromQuery(objects, status);
    final updated = PrinterStatusParser.applyUpdate(printer, {
      'heater_bed': {'target': 0.0},
      'print_stats': {'state': 'paused'},
    });

    expect(updated.heaterBed?.target, 0);
    expect(updated.print.state, PrintState.paused);
    expect(updated.extruder?.temperature, printer.extruder?.temperature);
  });

  test('only subscribes to objects the core can parse', () {
    final query = PrinterStatusParser.queryableObjects(objects);
    expect(query.keys, containsAll(['extruder', 'heater_bed', 'print_stats', 'toolhead', 'fan_generic model_fan']));
    expect(query.values.every((v) => v == null), isTrue);
  });
}
