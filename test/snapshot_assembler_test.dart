import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:k1c_lite/printers/printer_snapshot.dart';
import 'package:k1c_lite/printers/snapshot_assembler.dart';
import 'package:moonraker_core/data/dto/machine/print_state_enum.dart';
import 'package:moonraker_core/util/logger.dart';

/// Ticket v2/32: the session's snapshot assembly, fed with the real K1C fixtures (captured while printing Body2).
void main() {
  setUpAll(() => setupIsolateLogger());

  Map<String, dynamic> load(String name) =>
      (jsonDecode(File('test/fixtures/$name').readAsStringSync()) as Map<String, dynamic>)['result']
          as Map<String, dynamic>;
  final objects = (load('k1c_objects_list.json')['objects'] as List).cast<String>();
  final status = load('k1c_objects_query.json')['status'] as Map<String, dynamic>;
  final files = load('k1c_get_directory.json')['files'] as List;
  const body2 = 'Body2_PLA_55m31s.gcode';
  final body2Meta = files.cast<Map<String, dynamic>>().firstWhere((f) => f['filename'] == body2);
  final t0 = DateTime(2026, 11, 30, 10);

  group('Klipper status', () {
    test('the subscribe answer gives a ready snapshot with idle_timeout taken out', () {
      final a = SnapshotAssembler();
      final s = a.subscribed(objects, status, t0).snapshot!;

      expect(s.link, PrinterLink.ready);
      expect(s.printer!.print.state, PrintState.printing);
      expect(s.idleState, 'Printing');
      expect(status.containsKey('idle_timeout'), isTrue, reason: 'the input map is not mutated');
      expect(SnapshotAssembler.subscribeQuery(objects)['idle_timeout'], ['state']);
    });

    test('an update changes the printer and keeps the last idle state when it does not mention it', () {
      final a = SnapshotAssembler()..subscribed(objects, status, t0);
      final s = a.statusUpdate({
        'print_stats': {'state': 'paused'},
      }, t0).snapshot!;

      expect(s.printer!.print.state, PrintState.paused);
      expect(s.idleState, 'Printing');

      final idle = a.statusUpdate({
        'idle_timeout': {'state': 'Idle'},
      }, t0).snapshot!;
      expect(idle.idleState, 'Idle');
    });

    test('updates before ready are ignored', () {
      final a = SnapshotAssembler();
      expect(a.statusUpdate({'print_stats': {}}, t0).snapshot, isNull);
      a.link(PrinterLink.klippyNotReady, t0, message: 'startup');
      expect(a.statusUpdate({'print_stats': {}}, t0).snapshot, isNull);
    });

    test('klippy not ready carries its message and no idle state', () {
      final a = SnapshotAssembler()..subscribed(objects, status, t0);
      final s = a.link(PrinterLink.klippyNotReady, t0, message: 'shutdown').snapshot!;
      expect(s.link, PrinterLink.klippyNotReady);
      expect(s.message, 'shutdown');
      expect(s.printer, isNull);
      expect(s.idleState, isNull);
    });

    test('connecting from the client shows only after offline', () {
      final a = SnapshotAssembler()..subscribed(objects, status, t0);
      expect(a.clientConnecting(t0).snapshot, isNull);
      a.link(PrinterLink.offline, t0);
      expect(a.clientConnecting(t0).snapshot?.link, PrinterLink.connecting);
    });
  });

  group('printing file metadata', () {
    test('asked once, then attached to currentFile', () {
      final a = SnapshotAssembler();
      expect(a.subscribed(objects, status, t0).metadataToFetch, body2);
      expect(a.statusUpdate({'print_stats': {}}, t0).metadataToFetch, isNull, reason: 'already fetching');

      final s = a.metadataFetched(body2, body2Meta, t0).snapshot!;
      expect(s.printer!.currentFile?.name, body2);
      expect(s.idleState, 'Printing');
      final next = a.statusUpdate({'print_stats': {}}, t0);
      expect(next.metadataToFetch, isNull);
      expect(next.snapshot!.printer!.currentFile?.name, body2);
    });

    test('another file asks again', () {
      final a = SnapshotAssembler()..subscribed(objects, status, t0);
      a.metadataFetched(body2, body2Meta, t0);
      final other = a.statusUpdate({
        'print_stats': {'filename': 'Other.gcode'},
      }, t0);
      expect(other.metadataToFetch, 'Other.gcode');
      expect(other.snapshot!.printer!.currentFile?.name, isNot('Other.gcode'));
    });

    test('a failure waits 30 s before asking again', () {
      final a = SnapshotAssembler()..subscribed(objects, status, t0);
      a.metadataFailed(body2, t0);

      expect(a.statusUpdate({'print_stats': {}}, t0.add(const Duration(seconds: 29))).metadataToFetch, isNull);
      expect(a.statusUpdate({'print_stats': {}}, t0.add(const Duration(seconds: 30))).metadataToFetch, isNull);
      expect(a.statusUpdate({'print_stats': {}}, t0.add(const Duration(seconds: 31))).metadataToFetch, body2);
    });

    test('a late result for a file no longer printing is not attached', () {
      final a = SnapshotAssembler()..subscribed(objects, status, t0);
      a.statusUpdate({
        'print_stats': {'filename': 'Other.gcode'},
      }, t0);

      expect(a.metadataFetched(body2, body2Meta, t0).snapshot, isNull);
      expect(a.current.printer!.currentFile?.name, isNot(body2));
    });
  });

  group('untilReachable', () {
    test('completes on the first reachable snapshot', () async {
      final c = StreamController<PrinterSnapshot>();
      final wait = c.stream.untilReachable(timeout: const Duration(seconds: 1));
      c
        ..add(const PrinterSnapshot(PrinterLink.connecting))
        ..add(const PrinterSnapshot(PrinterLink.klippyNotReady, message: 'startup'));
      expect((await wait).link, PrinterLink.klippyNotReady);
      await c.close();
    });

    test('times out when nothing reachable comes', () async {
      final c = StreamController<PrinterSnapshot>();
      final wait = c.stream.untilReachable(timeout: const Duration(milliseconds: 50));
      c.add(const PrinterSnapshot(PrinterLink.offline));
      await expectLater(wait, throwsA(isA<TimeoutException>()));
      await c.close();
    });
  });
}
