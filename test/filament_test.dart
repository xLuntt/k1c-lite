import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:k1c_lite/filament/filament.dart';

void main() {
  final jobs =
      ((jsonDecode(File('test/fixtures/k1c_history_list.json').readAsStringSync()) as Map)['result']['jobs'] as List)
          .cast<Map<String, dynamic>>();

  Spool spool({double capacity = 1000, double remaining = 700, FilamentType type = FilamentType.pla}) =>
      Spool(id: 's1', type: type, color: 0xFFFF0000, capacityG: capacity, remainingG: remaining);

  group('grams from millimetres (1.75 mm)', () {
    test('matches the slicer weight: Benchy 3670.81 mm PLA = 10.95 g', () {
      expect(FilamentType.pla.grams(3670.81), closeTo(10.95, 0.01));
    });

    test('denser materials weigh more per mm', () {
      expect(FilamentType.petg.grams(1000), greaterThan(FilamentType.abs.grams(1000)));
    });
  });

  group('spool level image n1 (full) … n8 (empty) by remaining ÷ capacity', () {
    test('full, almost empty, empty', () {
      expect(spool(remaining: 1000).level, 1);
      expect(spool(remaining: 1).level, 7);
      expect(spool(remaining: 0).level, 8);
    });

    test('1350 g spool with 700 g left is about half', () {
      final s = spool(capacity: 1350, remaining: 700);
      expect(s.fraction, closeTo(0.5185, 0.001));
      expect(s.level, 4);
    });

    test('remaining above capacity counts as full', () {
      expect(spool(capacity: 1000, remaining: 1200).fraction, 1);
    });
  });

  group('history deduction (G10)', () {
    test('deducts every finished job after the marker, including errors/cancelled with filament', () {
      final r = FilamentLedger.apply(spool(), jobs, sinceEndTime: 1794410000);
      // 48 + 5049.5 + 808.3 + 0 mm of PLA
      expect(r.deductedG, closeTo(FilamentType.pla.grams(48 + 5049.52545 + 808.28321), 0.01));
      expect(r.spool!.remainingG, closeTo(700 - r.deductedG, 0.001));
      expect(r.lastEndTime, 1794495844);
      expect(r.jobs, 4);
    });

    test('jobs at or before the marker are ignored', () {
      final r = FilamentLedger.apply(spool(), jobs, sinceEndTime: 1794423211);
      expect(r.jobs, 1); // only 000010 (0 mm)
      expect(r.deductedG, 0);
      expect(r.lastEndTime, 1794495844);
    });

    test('a job still in progress is not deducted and does not move the marker', () {
      final running = [
        ...jobs,
        {'job_id': '000011', 'status': 'in_progress', 'end_time': null, 'filament_used': 300.0},
      ];
      final r = FilamentLedger.apply(spool(), running, sinceEndTime: 1794495844);
      expect(r.jobs, 0);
      expect(r.lastEndTime, 1794495844);
    });

    test('no spool in use: marker still advances, nothing deducted later for those jobs', () {
      final r = FilamentLedger.apply(null, jobs, sinceEndTime: 1794410000);
      expect(r.spool, isNull);
      expect(r.lastEndTime, 1794495844);
    });

    test('never below zero', () {
      final r = FilamentLedger.apply(spool(remaining: 5), jobs, sinceEndTime: 1794410000);
      expect(r.spool!.remainingG, 0);
    });
  });

  test('live projection during a print', () {
    expect(spool(remaining: 700).projectedRemaining(FilamentType.pla.grams(3670.81) /* g */), closeTo(689.05, 0.01));
  });

  test('insufficient filament warning (G14)', () {
    expect(spool(remaining: 10).isInsufficientFor(14.93), isTrue);
    expect(spool(remaining: 700).isInsufficientFor(14.93), isFalse);
    expect(spool(remaining: 700).isInsufficientFor(null), isFalse);
  });

  test('json round trip', () {
    final s = spool(capacity: 1350, remaining: 512.5, type: FilamentType.petg);
    expect(Spool.fromJson(s.toJson()), s);
  });
}
