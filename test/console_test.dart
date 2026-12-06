import 'package:flutter_test/flutter_test.dart';
import 'package:k1c_lite/printers/console.dart';
import 'package:k1c_lite/printers/printer_session.dart';

/// Ticket v2/27: Terminal (G-code console) filter, suggestions and history.
void main() {
  group('ConsoleFilter.isNoise', () {
    // Real lines from server.gcode_store on the K1C (2026-11-29, mid-print).
    const noise = [
      '// [PRES_DATA_CH1_SRC_WAVE][-6601, -4621, -4347]',
      '// [PRES_TIME_CH1_FTR][1.2, 1.3]',
      '// [DEBUG]probe_prepare',
      '// [DEBUG]_handle_homing_move_end',
      '// [PROBE_STEP_INFO]step_bst_indx=12 step_bst_time=3.4',
      '// [WHY_DEBUG]cal_bst_probe_z:0.1 rdy_height:2.0',
      '// probe at 10.000,10.000 is z=0.123456',
      'B:60.0 /60.0 T0:220.1 /220.0',
      'ok B:60.0 /60.0 T0:220.1 /220.0',
      'T:220.0 /220.0 B:60.0 /60.0',
      '_INTERNAL_MACRO',
    ];
    for (final line in noise) {
      test('hides "$line"', () => expect(ConsoleFilter.isNoise(line), isTrue));
    }

    const kept = [
      'G28',
      'SET_FAN_SPEED FAN=side_fan SPEED=0.5',
      '!! Must home axis first: 10.000 10.000 0.000 [0.000]',
      '// Klipper state: Ready',
      '// toolhead: X:10.0 Y:10.0 Z:5.0 E:0.0',
      '// Unknown command:"FOO"',
      'ok',
      'echo: hello',
    ];
    for (final line in kept) {
      test('shows "$line"', () => expect(ConsoleFilter.isNoise(line), isFalse));
    }
  });

  group('ConsoleLine', () {
    test('reads a gcode_store entry (command / response, epoch seconds)', () {
      final c = ConsoleLine.fromStore({'message': 'G28', 'time': 1795952147.5, 'type': 'command'});
      expect(c.kind, ConsoleKind.command);
      expect(c.text, 'G28');
      expect(c.time, DateTime.fromMillisecondsSinceEpoch(1795952147500));
      final r = ConsoleLine.fromStore({'message': '// ok', 'time': 1795952147, 'type': 'response'});
      expect(r.kind, ConsoleKind.response);
    });

    test('"!!" responses are errors', () {
      expect(ConsoleLine.response('!! Must home axis first', DateTime(2026)).kind, ConsoleKind.error);
      expect(ConsoleLine.fromStore({'message': '!! oops', 'time': 1, 'type': 'response'}).kind, ConsoleKind.error);
    });

    test('a broken store entry does not throw', () {
      final l = ConsoleLine.fromStore({'message': null, 'time': 'x'});
      expect(l.text, '');
      expect(l.kind, ConsoleKind.response);
    });
  });

  group('ConsoleLog (v2/29: separate caps)', () {
    ConsoleLine r(String t) => ConsoleLine.response(t, DateTime(2026));

    test('keeps at most maxShown useful lines, dropping the oldest', () {
      final log = ConsoleLog(maxShown: 3);
      for (var i = 0; i < 5; i++) {
        log.add(r('l$i'));
      }
      expect(log.shown.map((l) => l.text), ['l2', 'l3', 'l4']);
    });

    test('a debug flood does not evict the user\'s commands', () {
      final log = ConsoleLog(maxShown: 10, maxNoise: 5)..add(ConsoleLine.command('G28', DateTime(2026)));
      for (var i = 0; i < 1000; i++) {
        log.add(r('// [PRES_DATA_CH1_SRC_WAVE][$i]'));
      }
      expect(log.shown.map((l) => l.text), ['G28']);
      expect(log.hiddenCount, 5);
      expect(log.all.first.text, 'G28');
      expect(log.all.last.text, '// [PRES_DATA_CH1_SRC_WAVE][999]');
    });

    test('all keeps arrival order across useful and noise lines', () {
      final log = ConsoleLog()
        ..addAll([
          r('// [DEBUG]probe_prepare'),
          ConsoleLine.command('G28', DateTime(2026)),
          r('B:60.0 /60.0 T0:220.1 /220.0'),
          r('ok'),
        ]);
      expect(log.all.map((l) => l.text), ['// [DEBUG]probe_prepare', 'G28', 'B:60.0 /60.0 T0:220.1 /220.0', 'ok']);
      expect(log.shown.map((l) => l.text), ['G28', 'ok']);
      expect(log.hiddenCount, 2);
    });

    test('knownTail skips the app\'s own lines (they are not in the printer\'s store)', () {
      final log = ConsoleLog()..addAll([r('a'), r('b'), ConsoleLine.local('!! Sem conexão', DateTime(2026)), r('c')]);
      expect(log.knownTail(2), ['b', 'c']);
      expect(log.knownTail(10), ['a', 'b', 'c']);
    });
  });

  group('ConsoleMerge', () {
    List<ConsoleLine> lines(List<String> t) => [for (final x in t) ConsoleLine.response(x, DateTime(2026))];
    List<String> texts(List<ConsoleLine> l) => l.map((x) => x.text).toList();

    test('afterOverlap: only the store lines after what we already have', () {
      expect(texts(ConsoleMerge.afterOverlap(['b', 'c'], lines(['a', 'b', 'c', 'd', 'e']))), ['d', 'e']);
      expect(texts(ConsoleMerge.afterOverlap(['b', 'c'], lines(['a', 'b', 'c']))), isEmpty);
    });

    test('afterOverlap: the latest occurrence wins, so repeated lines are not duplicated', () {
      expect(texts(ConsoleMerge.afterOverlap(['ok', 'ok'], lines(['ok', 'ok', 'x', 'ok', 'ok', 'y']))), ['y']);
    });

    test('afterOverlap: nothing in common (gap longer than the store window) → the whole store', () {
      expect(texts(ConsoleMerge.afterOverlap(['z'], lines(['a', 'b']))), ['a', 'b']);
      expect(texts(ConsoleMerge.afterOverlap(const [], lines(['a', 'b']))), ['a', 'b']);
    });

    test('skipAlreadyStored: drops the live lines the store already had, keeps genuine repeats', () {
      // The store ends with "ok"; live got "ok" (the same one) then "ok" again (a new one) and "G28".
      final pending = lines(['ok', 'ok', 'G28']);
      expect(texts(ConsoleMerge.skipAlreadyStored(lines(['x', 'ok']), pending)), ['ok', 'G28']);
      expect(texts(ConsoleMerge.skipAlreadyStored(lines(['x', 'ok', 'ok']), pending)), ['G28']);
      expect(texts(ConsoleMerge.skipAlreadyStored(lines(['x']), pending)), ['ok', 'ok', 'G28']);
      expect(texts(ConsoleMerge.skipAlreadyStored(const [], pending)), ['ok', 'ok', 'G28']);
    });

    test('echoed: Klipper already sent the error as a live line', () {
      final since = [ConsoleLine.response('!! Must home axis first: 0 0 0', DateTime(2026))];
      expect(ConsoleMerge.echoed(since, 'Must home axis first: 0 0 0'), isTrue);
      expect(ConsoleMerge.echoed(since, 'Unknown command'), isFalse);
      expect(ConsoleMerge.echoed(lines(['Must home axis first']), 'Must home axis first'), isFalse);
    });
  });

  group('ConsoleRules', () {
    test('a picked hint fills the command and a space; a past command line as it was', () {
      expect(ConsoleRules.pickedText(const CommandHint('G28', null)), 'G28 ');
      expect(
        ConsoleRules.pickedText(const CommandHint('SET_FAN_SPEED FAN=side_fan', null, fromHistory: true)),
        'SET_FAN_SPEED FAN=side_fan',
      );
    });

    test('empty-state message', () {
      expect(ConsoleRules.emptyMessage(storeFailed: true, hidden: 5), 'Não foi possível ler o console da impressora');
      expect(ConsoleRules.emptyMessage(storeFailed: false, hidden: 0), 'Nada no console ainda');
      expect(ConsoleRules.emptyMessage(storeFailed: false, hidden: 7), contains('7 linhas'));
    });

    test('reading back (freeze the list) only when scrolled away from the newest line', () {
      expect(ConsoleRules.readingBack(0), isFalse);
      expect(ConsoleRules.readingBack(40), isFalse);
      expect(ConsoleRules.readingBack(41), isTrue);
    });

    test('online = Moonraker reachable (ready or Klipper not ready)', () {
      expect(PrinterLink.ready.reachable, isTrue);
      expect(PrinterLink.klippyNotReady.reachable, isTrue);
      expect(PrinterLink.offline.reachable, isFalse);
      expect(PrinterLink.connecting.reachable, isFalse);
    });
  });

  group('CommandSuggestions.match', () {
    const printer = [
      CommandHint('SET_GCODE_OFFSET', 'Set a virtual offset to g-code positions'),
      CommandHint('SET_FAN_SPEED', 'Sets the speed of a fan'),
      CommandHint('GET_POSITION', 'Return information on the current location of the toolhead'),
      CommandHint('SAVE_GCODE_STATE', 'Save G-Code coordinate state'),
      CommandHint('RESTART', 'Reload config file and restart host software'),
      CommandHint('FIRMWARE_RESTART', 'Restart firmware, host, and reload config'),
    ];

    List<String> names(String input, {List<String> history = const [], List<CommandHint> hints = printer}) =>
        CommandSuggestions.match(input, hints: hints, history: history).map((h) => h.name).toList();

    test('nothing for empty input or once a parameter is being typed', () {
      expect(names(''), isEmpty);
      expect(names('   '), isEmpty);
      expect(names('SET_FAN_SPEED '), isEmpty);
      expect(names('SET_FAN_SPEED FAN='), isEmpty);
    });

    test('case-insensitive prefix matches first, then contains, each group sorted', () {
      expect(names('set_'), ['SET_FAN_SPEED', 'SET_GCODE_OFFSET']);
      expect(names('restart'), ['RESTART', 'FIRMWARE_RESTART']);
      expect(names('GCODE'), ['SAVE_GCODE_STATE', 'SET_GCODE_OFFSET']);
    });

    test('at most 5', () {
      final many = [for (var i = 0; i < 9; i++) CommandHint('M10$i', null)];
      expect(names('M', hints: many), hasLength(CommandSuggestions.limit));
    });

    test('the exact text already typed is not suggested back', () {
      expect(names('RESTART'), ['FIRMWARE_RESTART']);
    });

    test('history comes first among equal matches and keeps its description', () {
      final r = CommandSuggestions.match('set', hints: printer, history: ['SET_GCODE_OFFSET Z=0.1', 'SET_FAN_SPEED']);
      expect(r.map((h) => h.name), ['SET_GCODE_OFFSET Z=0.1', 'SET_FAN_SPEED', 'SET_GCODE_OFFSET']);
      expect(r[1].description, 'Sets the speed of a fan');
      expect(r[1].fromHistory, isTrue);
    });

    test('history matches on the command name only, not its parameters (v2/29)', () {
      expect(names('side', history: ['SET_FAN_SPEED FAN=side_fan']), isEmpty);
      expect(names('SET_FAN', history: ['SET_FAN_SPEED FAN=side_fan']).first, 'SET_FAN_SPEED FAN=side_fan');
    });

    test('standard Klipper G-codes are suggested (printer.gcode.help does not list them)', () {
      final r = CommandSuggestions.match('G2', hints: CommandSuggestions.withStandard(const []), history: const []);
      expect(r.map((h) => h.name), contains('G28'));
      expect(r.firstWhere((h) => h.name == 'G28').description, isNotEmpty);
    });

    test('the printer description wins over the standard one, no duplicates', () {
      final all = CommandSuggestions.withStandard(const [CommandHint('G28', 'printer text')]);
      expect(all.where((h) => h.name == 'G28').single.description, 'printer text');
    });
  });

  group('CommandHints.fromHelp', () {
    test('reads printer.gcode.help (name → description), sorted', () {
      final r = CommandHints.fromHelp({'RESTART': 'Reload', 'GET_POSITION': 'Where', 'X': 3});
      expect(r.map((h) => h.name), ['GET_POSITION', 'RESTART', 'X']);
      expect(r.last.description, isNull);
    });
  });

  group('CommandHistory.push', () {
    test('newest first, trimmed, no duplicates (case-insensitive), capped at 50', () {
      var h = <String>[];
      h = CommandHistory.push(h, ' G28 ');
      h = CommandHistory.push(h, 'M115');
      h = CommandHistory.push(h, 'g28');
      expect(h, ['g28', 'M115']);
      for (var i = 0; i < 60; i++) {
        h = CommandHistory.push(h, 'M$i');
      }
      expect(h, hasLength(CommandHistory.max));
      expect(h.first, 'M59');
    });

    test('empty input leaves it unchanged', () {
      expect(CommandHistory.push(['G28'], '  '), ['G28']);
    });
  });
}
