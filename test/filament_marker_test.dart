import 'package:flutter_test/flutter_test.dart';
import 'package:k1c_lite/filament/filament.dart';

void main() {
  // Newest first, like server.history.list {order: desc}; the K1C reports a running job with end_time -1.
  final desc = <Map<String, dynamic>>[
    {'status': 'in_progress', 'start_time': 1795097530.0, 'end_time': -1, 'filament_used': 0},
    {'status': 'completed', 'start_time': 1795094197.0, 'end_time': 1795096848.0, 'filament_used': 9735.0},
    {'status': 'completed', 'start_time': 1795082927.0, 'end_time': 1795086636.0, 'filament_used': 3032.0},
  ];

  group('marker for "count from now" (ticket v2/17)', () {
    test('a running job (end_time -1) is skipped: the latest FINISHED job is the marker', () {
      expect(FilamentMarker.lastFinishedEnd(desc), 1795096848.0);
    });

    test('no finished job yet → 0 (Moonraker accepts since 0; -1 is rejected with 400)', () {
      expect(FilamentMarker.lastFinishedEnd([desc.first]), 0);
      expect(FilamentMarker.lastFinishedEnd(const []), 0);
    });

    test('a stored marker below 0 (the -1 trap) is invalid and gets repaired', () {
      expect(FilamentMarker.isValid(-1), isFalse);
      expect(FilamentMarker.isValid(null), isFalse);
      expect(FilamentMarker.isValid(0), isTrue);
      expect(FilamentMarker.isValid(1795096848.0), isTrue);
    });

    test('running job start (to tie a mid-print edit to it)', () {
      expect(FilamentMarker.runningJobStart(desc), 1795097530.0);
      expect(FilamentMarker.runningJobStart(desc.sublist(1)), isNull);
    });
  });

  group('spool weighed during a print: only what is printed after the edit is deducted (ticket v2/17)', () {
    final spool = Spool(id: 's', type: FilamentType.petg, color: 0, capacityG: 1000, remainingG: 500);
    final finished = <Map<String, dynamic>>[
      {'status': 'completed', 'start_time': 1795097530.0, 'end_time': 1795098700.0, 'filament_used': 3800.0},
    ];

    test('the offset (mm already used when weighed) is subtracted from that job only', () {
      final r = FilamentLedger.apply(
        spool,
        finished,
        sinceEndTime: 1795096848,
        offset: const JobOffset(startTime: 1795097530, usedMm: 1000),
      );
      expect(r.deductedG, closeTo(FilamentType.petg.grams(2800), 1e-9));
    });

    test('offset of another job is ignored; never negative', () {
      expect(
        FilamentLedger.apply(
          spool,
          finished,
          sinceEndTime: 1795096848,
          offset: const JobOffset(startTime: 1, usedMm: 1000),
        ).deductedG,
        closeTo(FilamentType.petg.grams(3800), 1e-9),
      );
      expect(
        FilamentLedger.apply(
          spool,
          finished,
          sinceEndTime: 1795096848,
          offset: const JobOffset(startTime: 1795097530, usedMm: 9999),
        ).deductedG,
        0,
      );
    });

    test('offset json', () {
      const o = JobOffset(startTime: 1795097530, usedMm: 1000);
      expect(JobOffset.fromJson(o.toJson()), o);
    });
  });
}
