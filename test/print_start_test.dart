import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:k1c_lite/files/gcode_files.dart';
import 'package:k1c_lite/print/print_start.dart';
import 'package:k1c_lite/printers/creality_channel.dart';
import 'package:k1c_lite/printers/printer_status_parser.dart';
import 'package:moonraker_core/data/dto/machine/printer.dart';
import 'package:moonraker_core/util/logger.dart';

void main() {
  setUpAll(setupIsolateLogger);
  group('start a print the way Creality Print does (ticket v2/20)', () {
    test('exact frame and KEY ORDER of a K1C capture (OrcaSlicer #16695): enableSelfTest BEFORE opGcodeFile', () {
      expect(
        CrealityCommands.print('/usr/data/printer_data/gcodes/Cube.gcode', calibrate: true),
        '{"method":"set","params":{"enableSelfTest":1,"opGcodeFile":"printprt:/usr/data/printer_data/gcodes/Cube.gcode"}}',
      );
      expect(
        CrealityCommands.print('/g/a.gcode', calibrate: false),
        '{"method":"set","params":{"enableSelfTest":0,"opGcodeFile":"printprt:/g/a.gcode"}}',
      );
    });

    test(':9999 command: opGcodeFile printprt:<absolute path> + enableSelfTest', () {
      final on = jsonDecode(CrealityCommands.print('/usr/data/printer_data/gcodes/Benchy.gcode', calibrate: true));
      expect(on, {
        'method': 'set',
        'params': {'opGcodeFile': 'printprt:/usr/data/printer_data/gcodes/Benchy.gcode', 'enableSelfTest': 1},
      });
      final off = jsonDecode(CrealityCommands.print('/x/a.gcode', calibrate: false));
      expect(off['params']['enableSelfTest'], 0);
    });

    test('gcodes root comes from Moonraker server.files.roots (dynamic per printer)', () {
      final roots = [
        {'name': 'config', 'path': '/usr/data/printer_data/config'},
        {'name': 'gcodes', 'path': '/usr/data/printer_data/gcodes'},
      ];
      expect(GcodeFiles.gcodesRootPath(roots), '/usr/data/printer_data/gcodes');
      expect(GcodeFiles.gcodesRootPath(const []), isNull);
    });

    test('absolute path keeps sub folders and spaces, no double slash', () {
      expect(
        GcodeFiles.absolutePath('/usr/data/printer_data/gcodes/', 'pasta/Tampas Laterais.gcode'),
        '/usr/data/printer_data/gcodes/pasta/Tampas Laterais.gcode',
      );
      expect(GcodeFiles.absolutePath('/g', 'a.gcode'), '/g/a.gcode');
    });

    group('confirmation', () {
      Map<String, dynamic> load(String name) =>
          (jsonDecode(File('test/fixtures/$name').readAsStringSync()) as Map<String, dynamic>)['result']
              as Map<String, dynamic>;
      final objects = (load('k1c_objects_list.json')['objects'] as List).cast<String>();
      final status = load('k1c_objects_query.json')['status'] as Map<String, dynamic>;
      late final printing = PrinterStatusParser.fromQuery(objects, status); // fixture: printing Body2_PLA_55m31s.gcode
      late final idle = PrinterStatusParser.applyUpdate(printing, {
        'print_stats': {'state': 'standby', 'filename': ''},
      });
      CrealityStatus creality(int state) => const CrealityStatus().merge('{"state": $state}');
      bool ok({Printer? klipper, CrealityStatus? c, int? before = 0, String file = 'Body2_PLA_55m31s.gcode'}) =>
          PrintStart.confirmed(file: file, klipper: klipper, creality: c, crealityStateBefore: before);

      test('Klipper printing this file', () => expect(ok(klipper: printing), isTrue));
      test('Klipper printing another file', () => expect(ok(klipper: printing, file: 'b.gcode'), isFalse));
      test('Creality start sequence (state 9) while Klipper is still standby', () {
        expect(ok(klipper: idle, c: creality(9)), isTrue);
      });
      test('idle / unchanged / unknown :9999 state does not confirm', () {
        expect(ok(klipper: idle, c: creality(0)), isFalse);
        expect(
          ok(klipper: idle, c: creality(9), before: 9),
          isFalse,
          reason: 'a stuck non-idle state is not our start',
        );
        expect(ok(klipper: idle), isFalse);
      });
      test('stuck before, then a real change (9 → 1) confirms', () {
        expect(ok(klipper: idle, c: creality(1), before: 9), isTrue);
      });
    });

    group('send', () {
      Future<StartOutcome> run({Future<String?> Function()? root, bool connected = true, List<String>? sent}) =>
          PrintStart.send(
            file: 'pasta/a.gcode',
            gcodesRoot: root ?? () async => '/usr/data/printer_data/gcodes',
            waitConnected: (_) async => connected,
            startPrint: (path) {
              sent?.add(path);
              return connected;
            },
          );

      test('sends the absolute path when Moonraker and :9999 are fine', () async {
        final sent = <String>[];
        expect(await run(sent: sent), StartOutcome.sent);
        expect(sent, ['/usr/data/printer_data/gcodes/pasta/a.gcode']);
      });
      test('Moonraker failure is reported as such, not as :9999 (it hid the list-wrapper bug)', () async {
        final errors = <Object>[];
        final out = await PrintStart.send(
          file: 'a.gcode',
          gcodesRoot: () async => throw StateError('cast'),
          waitConnected: (_) async => true,
          startPrint: (_) => true,
          onError: (e, _) => errors.add(e),
        );
        expect(out, StartOutcome.filesUnavailable);
        expect(errors, hasLength(1));
        expect(await run(root: () async => null), StartOutcome.filesUnavailable);
      });
      test(':9999 down', () async => expect(await run(connected: false), StartOutcome.channelUnavailable));
    });
  });
}
