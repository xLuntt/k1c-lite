import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:k1c_lite/printers/printer_session.dart';

/// Mechanical guards for mistakes made once already (retro 2026-11-21).
Iterable<File> _dart(String dir) =>
    Directory(dir).listSync(recursive: true).whereType<File>().where((f) => f.path.endsWith('.dart'));

void main() {
  test(
    'notification small icon is a PNG bitmap per density (a vector one is tinted white in the status bar, v2/16)',
    () {
      const res = 'android/app/src/main/res';
      for (final d in ['mdpi', 'hdpi', 'xhdpi', 'xxhdpi', 'xxxhdpi']) {
        expect(File('$res/drawable-$d/ic_stat_k1c.png').existsSync(), isTrue, reason: 'drawable-$d/ic_stat_k1c.png');
      }
      final vectors = Directory(res)
          .listSync(recursive: true)
          .whereType<File>()
          .where((f) => RegExp(r'/drawable[^/]*/ic_stat_[^/]*\.xml$').hasMatch(f.path));
      expect(vectors.map((f) => f.path), isEmpty);
    },
  );

  test(
    'no WebSocket.connect(...).timeout(...): the connect outlives the timeout and leaks an unread socket (v2/20)',
    () {
      final bad = RegExp(r'WebSocket\.connect\([^;]*?\)\s*\.timeout\(', dotAll: true);
      final offenders = [
        for (final f in _dart('lib'))
          if (bad.hasMatch(f.readAsStringSync())) f.path,
      ];
      expect(
        offenders,
        isEmpty,
        reason: 'keep the connect future and close a late socket (see CrealityChannel._connect)',
      );
    },
  );

  test('JSON-RPC list results come wrapped as {list: [...]} (moonraker_core RpcResponse.result is a map, v2/20)', () {
    expect(
      PrinterSession.listResult({
        'list': [
          {'name': 'gcodes'},
        ],
      }),
      [
        {'name': 'gcodes'},
      ],
    );
    expect(PrinterSession.listResult(const {}), isEmpty);
  });

  test(
    'JSON-RPC list results are read only through PrinterSession.listResult (v2/20: a raw cast broke the print start)',
    () {
      final raw = RegExp(r'\.result\s+as\s+List|\.result\[.list.\]');
      final offenders = [
        for (final f in _dart('lib'))
          if (!f.path.endsWith('printer_session.dart') && raw.hasMatch(f.readAsStringSync())) f.path,
      ];
      expect(offenders, isEmpty);
    },
  );
}
