import 'package:flutter_test/flutter_test.dart';
import 'package:k1c_lite/filament/filament.dart';
import 'package:k1c_lite/notify/print_watch.dart';
import 'package:k1c_lite/print/printer_activity.dart';
import 'package:k1c_lite/printers/creality_channel.dart';

void main() {
  /// [state]: Klipper print_stats.state; the phase comes from the same rule as the service ([PrinterActivity]).
  WatchSample s(
    String state, {
    double duration = 600,
    String? idle,
    int? creality,
    double progress = 0.45,
    int? left = 1920,
    String message = '',
    double usedMm = 3670.81,
    double? gramsPerMm,
  }) => WatchSample(
    phase: PrinterActivity.fromValues(
      klipperState: state,
      printDuration: duration,
      idleState: idle,
      creality: creality == null ? null : const CrealityStatus().merge('{"state": $creality}', at: DateTime(2026)),
      now: DateTime(2026).add(const Duration(seconds: 30)),
    ).phase,
    filename: 'Benchy.gcode',
    printDuration: duration,
    progress: progress,
    remainingSeconds: left,
    filamentUsedMm: usedMm,
    gramsPerMm: gramsPerMm,
    message: message,
  );

  group('ongoing notification while a print runs (ticket v2/14)', () {
    test('printing: percent, remaining, progress bar value', () {
      final n = PrintWatch().next(s('printing')) as OngoingNotice;
      expect(n.text, 'Imprimindo 45% · restam 32 min');
      expect(n.percent, 45);
      expect(n.filename, 'Benchy.gcode');
    });

    test('hours in the remaining time', () {
      expect((PrintWatch().next(s('printing', left: 6262)) as OngoingNotice).text, 'Imprimindo 45% · restam 1h 44min');
    });

    test('no remaining time known', () {
      expect((PrintWatch().next(s('printing', left: null)) as OngoingNotice).text, 'Imprimindo 45%');
    });

    test('preparing (no print time yet), paused, cancelling', () {
      expect((PrintWatch().next(s('printing', duration: 0)) as OngoingNotice).text, 'Preparando…');
      expect((PrintWatch().next(s('paused')) as OngoingNotice).text, 'Pausada · 45%');
      expect((PrintWatch().next(s('cancelling')) as OngoingNotice).text, 'Cancelando…');
    });

    test('Creality start sequence (:9999 state 9, Klipper standby and busy): Preparando, then no false end', () {
      final w = PrintWatch();
      final n = w.next(s('standby', duration: 0, idle: 'Printing', creality: 9)) as OngoingNotice;
      expect(n.text, 'Preparando…');
      expect(w.isActive, isTrue);
      expect(w.next(s('printing')), isA<OngoingNotice>());
    });

    test('start sequence aborted before Klipper printed: no alert for the previous job in history', () {
      final w = PrintWatch()..next(s('standby', duration: 0, creality: 9));
      final old = WatchSample(
        phase: PrintPhase.idle,
        filename: 'Old.gcode',
        printDuration: 3725,
        progress: 1,
        filamentUsedMm: 1000,
        lastJobStatus: 'completed',
      );
      expect(w.next(old), isA<EndNotice>());
      expect(w.isActive, isFalse);
    });

    test('the history job is another file than the one printed: no alert', () {
      final w = PrintWatch()..next(s('printing'));
      final other = WatchSample(
        phase: PrintPhase.idle,
        filename: 'Other.gcode',
        printDuration: 10,
        progress: 1,
        filamentUsedMm: 10,
        lastJobStatus: 'error',
      );
      expect(w.next(other), isA<EndNotice>());
    });
  });

  group('end of a print', () {
    test('printing → complete: completion notice with time and grams, once', () {
      final w = PrintWatch()..next(s('printing'));
      final n = w.next(s('complete', duration: 3725)) as CompletedNotice;
      expect(n.filename, 'Benchy.gcode');
      expect(n.body, contains('1h 2min'));
      expect(n.body, contains('${FilamentType.pla.grams(3670.81).toStringAsFixed(1)} g')); // PLA without slicer ratio
      expect(w.next(s('complete', duration: 3725)), isA<EndNotice>(), reason: 'no repeat');
    });

    test('grams follow the slicer ratio when known', () {
      final w = PrintWatch()..next(s('printing'));
      final n = w.next(s('complete', usedMm: 1000, gramsPerMm: 0.003)) as CompletedNotice;
      expect(n.body, contains('3.0 g'));
    });

    test('printing → error: error notice with the printer message', () {
      final w = PrintWatch()..next(s('printing'));
      final n = w.next(s('error', message: 'Heater extruder not heating at expected rate')) as FailedNotice;
      expect(n.body, contains('Heater extruder'));
    });

    test('cancelled / standby: ongoing ends silently', () {
      expect((PrintWatch()..next(s('printing'))).next(s('cancelled')), isA<EndNotice>());
      expect((PrintWatch()..next(s('paused'))).next(s('standby')), isA<EndNotice>());
    });

    test('an old complete/error seen first does not notify', () {
      expect(PrintWatch().next(s('complete')), isA<EndNotice>());
      expect(PrintWatch().next(s('error')), isA<EndNotice>());
    });

    test('seeded as active but never saw Klipper print a file: no alert (the app may have seen only state 9)', () {
      expect(PrintWatch(isActive: true).next(s('complete')), isA<EndNotice>());
      final seeded = PrintWatch(isActive: true)..next(s('printing'));
      expect(seeded.next(s('complete')), isA<CompletedNotice>(), reason: 'once it saw the file, it alerts');
    });

    test('printer unreachable: keeps the last state (no notice)', () {
      final w = PrintWatch()..next(s('printing'));
      expect(w.next(null), isNull);
      expect(w.isActive, isTrue);
      expect(w.next(s('complete')), isA<CompletedNotice>());
    });
  });

  group('end confirmed by Moonraker history (printer may skip "complete" between polls)', () {
    WatchSample idle(String? job) => WatchSample(
      phase: PrintPhase.idle,
      filename: 'Benchy.gcode',
      printDuration: 3725,
      progress: 0,
      filamentUsedMm: 1000,
      lastJobStatus: job,
    );

    test('printing → standby with last job completed: completion notice', () {
      final w = PrintWatch()..next(s('printing'));
      expect(w.next(idle('completed')), isA<CompletedNotice>());
    });

    test('printing → standby with last job error / klippy_shutdown: error notice', () {
      expect((PrintWatch()..next(s('printing'))).next(idle('error')), isA<FailedNotice>());
      expect((PrintWatch()..next(s('printing'))).next(idle('klippy_shutdown')), isA<FailedNotice>());
    });

    test('cancelled or unknown: silent end', () {
      expect((PrintWatch()..next(s('printing'))).next(idle('cancelled')), isA<EndNotice>());
      expect((PrintWatch()..next(s('printing'))).next(idle(null)), isA<EndNotice>());
    });

    test('history not reachable yet: wait (no notice, still active) instead of ending silently', () {
      final w = PrintWatch()..next(s('printing'));
      expect(w.next(idle('in_progress')), isNull);
      expect(w.isActive, isTrue);
      expect(w.next(idle('completed')), isA<CompletedNotice>());
    });
  });

  test('file name shown without folder and extension', () {
    expect(displayFile('pasta/Benchy_PLA.gcode'), 'Benchy_PLA');
    expect(displayFile('Body2.GCODE'), 'Body2');
  });
}
