import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:k1c_lite/printers/creality_channel.dart';

/// Messages captured from the user's K1C on `ws://<ip>:9999`.
void main() {
  final messages = (jsonDecode(File('test/fixtures/k1c_9999_messages.json').readAsStringSync()) as List).cast<String>();

  test('reads the LED state from the status push', () {
    var state = const CrealityStatus();
    for (final m in messages) {
      state = state.merge(m);
    }
    expect(state.lightOn, isNotNull);
    expect(state.maxBedTemp, 115);
  });

  test('partial pushes keep previous values', () {
    final state = const CrealityStatus().merge('{"lightSw":1}').merge('{"maxBedTemp":115}');
    expect(state.lightOn, isTrue);
    expect(state.merge('{"lightSw":0}').lightOn, isFalse);
  });

  test('non-JSON and unrelated messages are ignored', () {
    final state = const CrealityStatus().merge('{"lightSw":1}');
    expect(state.merge('ok').lightOn, isTrue);
    expect(state.merge('{"elapseVideoList":[]}').lightOn, isTrue);
  });

  test('deviceState 3 = auto bed leveling (calibrating), kept across partial pushes', () {
    var s = const CrealityStatus().merge('{"deviceState": 0, "lightSw": 1}');
    expect(s.calibrating, isFalse);
    s = s.merge('{"deviceState": 3}');
    expect(s.calibrating, isTrue);
    expect(s.lightOn, isTrue);
    s = s.merge('{"nozzleTemp": "150"}');
    expect(s.calibrating, isTrue);
    expect(s.merge('{"deviceState": 0}').calibrating, isFalse);
  });

  test('printer-computed remaining time and file (ticket v2/09)', () {
    var s = const CrealityStatus().merge(
      '{"printLeftTime": 6261, "printFileName": "/usr/data/printer_data/gcodes/temperature_tower_PETG_57m21s.gcode"}',
    );
    expect(s.printLeftTime, 6261);
    expect(s.printFileName, '/usr/data/printer_data/gcodes/temperature_tower_PETG_57m21s.gcode');
    s = s.merge('{"printJobTime": 1095, "printLeftTime": 6250}');
    expect(s.printLeftTime, 6250);
    expect(s.printFileName, '/usr/data/printer_data/gcodes/temperature_tower_PETG_57m21s.gcode');
  });

  group('the :9999 file is the one Klipper prints: absolute path ends with the Klipper path (ticket v2/31)', () {
    CrealityStatus at(String path) => const CrealityStatus().merge('{"printFileName": "$path"}');

    test('file at the gcodes root', () {
      expect(at('/usr/data/printer_data/gcodes/Benchy.gcode').isAbout('Benchy.gcode'), isTrue);
    });

    test('file in a subfolder (Klipper reports the path relative to gcodes)', () {
      expect(at('/usr/data/printer_data/gcodes/pasta/Benchy.gcode').isAbout('pasta/Benchy.gcode'), isTrue);
    });

    test('another file, a same-named file in another subfolder, a name that only ends the same', () {
      final s = at('/usr/data/printer_data/gcodes/pasta/Benchy.gcode');
      expect(s.isAbout('Other.gcode'), isFalse);
      expect(s.isAbout('outra/Benchy.gcode'), isFalse);
      // Known limit of the suffix rule: a same-named file at the root matches (the gcodes root is not fixed here).
      expect(s.isAbout('Benchy.gcode'), isTrue);
      expect(at('/usr/data/printer_data/gcodes/MiniBenchy.gcode').isAbout('Benchy.gcode'), isFalse);
    });

    test('no file on either side', () {
      expect(const CrealityStatus().isAbout('Benchy.gcode'), isFalse);
      expect(at('').isAbout(''), isFalse);
      expect(at('/usr/data/printer_data/gcodes/Benchy.gcode').isAbout(''), isFalse);
    });
  });

  test('LED write payload', () {
    expect(jsonDecode(CrealityCommands.light(true)), {
      'method': 'set',
      'params': {'lightSw': 1},
    });
  });

  test(':9999 "state" (print state machine: 0 idle, 9 starting, 1 printing) is kept', () {
    final s = const CrealityStatus().merge('{"state": 9}');
    expect(s.printState, 9);
    expect(s.merge('{"lightSw": 1}').printState, 9);
  });

  test('LED switched optimistically keeps the pushed print state and its age (ticket v2/30)', () {
    final at = DateTime(2026, 11, 29, 13, 2, 2);
    final s = const CrealityStatus().merge('{"state": 9, "deviceState": 0, "lightSw": 0}', at: at).withLight(true);
    expect(s.lightOn, isTrue);
    expect(s.printState, 9);
    expect(s.printStateSince, at);
    expect(s.deviceState, 0);
  });

  group('age of the print state (ticket v2/30 review)', () {
    final at = DateTime(2026, 11, 29, 13, 2, 2);
    final later = at.add(const Duration(minutes: 7));

    test('stamped when the pushed state changes or is first seen, kept by pushes repeating it or without it', () {
      final s = const CrealityStatus().merge('{"state": 9}', at: at);
      expect(s.printStateSince, at);
      expect(s.merge('{"state": 9}', at: later).printStateSince, at);
      expect(s.merge('{"lightSw": 1}', at: later).printStateSince, at);
      expect(s.merge('{"state": 1}', at: later).printStateSince, later);
    });

    test('a new connection forgets the age: the first push with a state stamps it again', () {
      final s = const CrealityStatus().merge('{"state": 9, "lightSw": 1}', at: at).reconnected();
      expect(s.printState, 9);
      expect(s.lightOn, isTrue);
      expect(s.printStateSince, isNull);
      expect(s.merge('{"lightSw": 0}', at: later).printStateSince, isNull, reason: 'no state in that push');
      expect(s.merge('{"state": 9}', at: later).printStateSince, later);
    });
  });
}
