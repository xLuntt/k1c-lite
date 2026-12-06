import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:k1c_lite/print/printer_activity.dart';
import 'package:k1c_lite/printers/creality_channel.dart';
import 'package:k1c_lite/printers/printer_session.dart';
import 'package:k1c_lite/printers/printer_status_parser.dart';
import 'package:moonraker_core/util/logger.dart';

/// Printer activity (ticket v2/30): one place decides what a printer is doing and what that allows.
void main() {
  setUpAll(setupIsolateLogger);

  Map<String, dynamic> load(String name) =>
      (jsonDecode(File('test/fixtures/$name').readAsStringSync()) as Map<String, dynamic>)['result']
          as Map<String, dynamic>;
  final objects = (load('k1c_objects_list.json')['objects'] as List).cast<String>();
  final status = load('k1c_objects_query.json')['status'] as Map<String, dynamic>;

  /// The fixture is a K1C mid-print; [state]/[duration]/[homed] patch it.
  PrinterSnapshot snap({String state = 'printing', double duration = 600, String homed = 'xyz', String? idle}) =>
      PrinterSnapshot(
        PrinterLink.ready,
        printer: PrinterStatusParser.applyUpdate(PrinterStatusParser.fromQuery(objects, status), {
          'print_stats': {'state': state, 'print_duration': duration, if (state == 'standby') 'filename': ''},
          'toolhead': {'homed_axes': homed},
        }),
        idleState: idle,
      );

  /// :9999 pushes arrive at [t0]; the activity is read 10 s later unless [now] says otherwise.
  final t0 = DateTime(2026, 11, 29, 13, 2, 2);
  CrealityStatus creality({int? state, int? device}) =>
      const CrealityStatus().merge(jsonEncode({'state': ?state, 'deviceState': ?device}), at: t0);

  PrinterActivity of(PrinterSnapshot s, [CrealityStatus? c, DateTime? now]) =>
      PrinterActivity.of(s, c, now: now ?? t0.add(const Duration(seconds: 10)));
  PrinterActivity standby({String? idle = 'Ready', String homed = 'xyz', CrealityStatus? c}) =>
      of(snap(state: 'standby', duration: 0, homed: homed, idle: idle), c);

  group('link', () {
    test('offline / connecting / Klipper not ready: label, not reachable or not ready, nothing allowed', () {
      final offline = of(const PrinterSnapshot(PrinterLink.offline));
      expect(offline.label, 'Offline');
      expect(offline.reachable, isFalse);
      expect(of(const PrinterSnapshot(PrinterLink.connecting)).label, 'Conectando');
      final notReady = of(const PrinterSnapshot(PrinterLink.klippyNotReady, message: 'startup'));
      expect(notReady.label, 'Indisponível');
      expect(notReady.description, contains('startup'));
      expect(notReady.reachable, isTrue, reason: 'Moonraker answers: reads and the Terminal still work');
      for (final a in [offline, notReady]) {
        expect(a.active || a.canStartPrint || a.canExtrude || a.canJog || a.canPause || a.canCancel, isFalse);
      }
    });
  });

  group('phase from Klipper', () {
    test('every print_stats state', () {
      expect(of(snap()).phase, PrintPhase.printing);
      expect(of(snap(duration: 0)).phase, PrintPhase.preparing, reason: 'printing without print time: heating');
      expect(of(snap(state: 'paused')).phase, PrintPhase.paused);
      expect(of(snap(state: 'cancelling')).phase, PrintPhase.cancelling); // nexusp, observed
      expect(of(snap(state: 'complete')).phase, PrintPhase.complete);
      expect(of(snap(state: 'cancelled')).phase, PrintPhase.cancelled);
      expect(of(snap(state: 'error')).phase, PrintPhase.error);
      expect(standby().phase, PrintPhase.idle);
    });

    test('active = Preparando, Imprimindo, Pausada, Cancelando', () {
      for (final s in ['printing', 'paused', 'cancelling']) {
        expect(of(snap(state: s)).active, isTrue, reason: s);
      }
      expect(of(snap(duration: 0)).active, isTrue);
      for (final s in ['complete', 'cancelled', 'error', 'standby']) {
        expect(of(snap(state: s, duration: 0)).active, isFalse, reason: s);
      }
    });

    test('pause / resume / cancel', () {
      final printing = of(snap()), preparing = of(snap(duration: 0)), paused = of(snap(state: 'paused'));
      expect([printing.canPause, printing.canResume, printing.canCancel], [true, false, true]);
      expect([preparing.canPause, preparing.canResume, preparing.canCancel], [true, false, true]);
      expect([paused.canPause, paused.canResume, paused.canCancel], [false, true, true]);
      final cancelling = of(snap(state: 'cancelling'));
      expect(cancelling.canPause || cancelling.canResume || cancelling.canCancel, isFalse);
    });

    test('an active print blocks starting, extruding and jogging; the Terminal asks before sending', () {
      for (final a in [of(snap()), of(snap(duration: 0)), of(snap(state: 'paused')), of(snap(state: 'cancelling'))]) {
        expect([a.canStartPrint, a.canExtrude, a.canJog, a.confirmBeforeSend], [false, false, false, true]);
      }
      for (final s in ['complete', 'cancelled', 'error', 'standby']) {
        final a = of(snap(state: s, duration: 0, idle: 'Ready'));
        expect([a.canStartPrint, a.canExtrude, a.canJog, a.confirmBeforeSend], [true, true, true, false], reason: s);
      }
    });
  });

  group('Creality start sequence (:9999 state 9, Klipper still standby)', () {
    test('Preparando, active, no pause/cancel (no captured :9999 frame stops it)', () {
      final a = standby(idle: 'Printing', homed: '', c: creality(state: 9));
      expect(a.phase, PrintPhase.preparing);
      expect(a.label, 'Preparando');
      expect(a.startSequence, isTrue);
      expect(a.active, isTrue);
      expect(a.canPause || a.canResume || a.canCancel, isFalse);
      expect(a.canStartPrint || a.canExtrude || a.canJog, isFalse);
      expect(a.confirmBeforeSend, isTrue);
      expect(a.busy, isNull, reason: 'its homing is part of the print, not Homing');
      expect(a.description, contains('calibração'), reason: 'its own wording, not Klipper\'s heating');
    });

    test('Klipper Ready for a moment inside the sequence (observed 0.5 s and 1.7 s, 2026-11-29): still Preparando', () {
      final a = standby(c: creality(state: 9));
      expect(a.phase, PrintPhase.preparing);
      expect(a.canStartPrint, isFalse);
      expect(standby(idle: 'Idle', c: creality(state: 9)).active, isTrue);
    });

    test('a state 9 older than the limit (a :9999 client the printer stopped pushing to) is ignored', () {
      final late = t0.add(PrinterActivity.startSequenceLimit + const Duration(seconds: 1));
      final a = of(snap(state: 'standby', duration: 0, idle: 'Ready'), creality(state: 9), late);
      expect(a.phase, PrintPhase.idle);
      expect(a.active, isFalse);
      expect(a.canStartPrint, isTrue);
      final within = t0.add(PrinterActivity.startSequenceLimit - const Duration(seconds: 1));
      expect(of(snap(state: 'standby', duration: 0), creality(state: 9), within).active, isTrue);
    });

    test('state 9 after a finished, cancelled or failed job (Klipper keeps that state): Preparando', () {
      for (final k in ['complete', 'cancelled', 'error']) {
        final a = of(snap(state: k, duration: 600, idle: 'Ready'), creality(state: 9));
        expect(a.phase, PrintPhase.preparing, reason: k);
        expect(a.canStartPrint, isFalse, reason: k);
      }
    });

    test('state 9 of unknown age (just reconnected, no push with state yet) is not trusted', () {
      final c = creality(state: 9).reconnected();
      expect(c.printStateSince, isNull);
      expect(standby(c: c).active, isFalse);
    });

    test('the age counts from when state 9 arrived, not from later pushes', () {
      final c = creality(state: 9).merge('{"state": 9, "lightSw": 1}', at: t0.add(const Duration(minutes: 4)));
      expect(c.printStateSince, t0);
      expect(c.merge('{"state": 1}', at: t0.add(const Duration(minutes: 5))).printStateSince, isNot(t0));
    });

    test('once Klipper prints, Klipper decides (pause/cancel allowed)', () {
      final a = of(snap(idle: 'Printing'), creality(state: 1));
      expect(a.phase, PrintPhase.printing);
      expect(a.startSequence, isFalse);
      expect(a.canPause && a.canCancel, isTrue);
      expect(of(snap(duration: 0, idle: 'Printing'), creality(state: 9)).canCancel, isTrue);
    });
  });

  group('busy outside a print (idle_timeout Printing)', () {
    test('homing by homed axes (no flag of its own), Ocupada when all homed', () {
      expect(standby(idle: 'Printing', homed: 'x').busy, PrinterBusy.homing);
      expect(standby(idle: 'Printing', homed: 'x').label, 'Homing');
      expect(standby(idle: 'Printing').busy, PrinterBusy.other);
      expect(standby(idle: 'Printing').label, 'Ocupada');
    });

    test(':9999 deviceState 3 = Calibrando, trusted only while Klipper is busy (it stays 3 after leveling)', () {
      expect(standby(idle: 'Printing', c: creality(device: 3)).label, 'Calibrando');
      expect(standby(idle: 'Ready', c: creality(device: 3)).label, 'Parada');
      expect(standby(idle: 'Ready', c: creality(device: 3)).busy, isNull);
    });

    test('busy blocks starting a print and extruding, not jogging or sending', () {
      final a = standby(idle: 'Printing');
      expect(a.active, isFalse);
      expect([a.canStartPrint, a.canExtrude, a.canJog, a.confirmBeforeSend], [false, false, true, false]);
    });

    test('after a print ended, homing shows Homing (not Concluída)', () {
      expect(of(snap(state: 'complete', homed: '', idle: 'Printing')).label, 'Homing');
      expect(of(snap(state: 'error', homed: '', idle: 'Printing')).label, 'Erro');
    });
  });

  group('why a control is off (text for the screens)', () {
    test('starting a print', () {
      expect(standby().whyNoStart, isNull);
      expect(of(snap()).whyNoStart, contains('Impressão em andamento'));
      expect(standby(idle: 'Printing', homed: '').whyNoStart, contains('Homing'));
      expect(of(const PrinterSnapshot(PrinterLink.connecting)).whyNoStart, isNull, reason: 'the link shows itself');
    });

    test('extruding', () {
      expect(standby().whyNoExtrude, isNull);
      expect(of(snap(state: 'paused')).whyNoExtrude, 'Indisponível durante a impressão');
      expect(standby(idle: 'Printing', c: creality(device: 3)).whyNoExtrude, 'Indisponível agora (Calibrando)');
      expect(of(const PrinterSnapshot(PrinterLink.offline)).whyNoExtrude, isNull);
    });

    test('jogging: only a print or a missing link blocks it', () {
      expect(standby().canJog, isTrue);
      expect(
        standby(idle: 'Printing', homed: 'x').canJog,
        isTrue,
        reason: 'Klipper queues the move',
      );
      expect(of(snap()).canJog, isFalse);
      expect(of(const PrinterSnapshot(PrinterLink.klippyNotReady)).canJog, isFalse);
    });
  });

  test('one word per state, feminine (a impressora), with a description and a tone', () {
    final cases = <PrinterActivity, (String, ActivityTone)>{
      standby(): ('Parada', ActivityTone.free),
      of(snap(duration: 0)): ('Preparando', ActivityTone.busy),
      of(snap()): ('Imprimindo', ActivityTone.printing),
      of(snap(state: 'paused')): ('Pausada', ActivityTone.warning),
      of(snap(state: 'cancelling')): ('Cancelando', ActivityTone.warning),
      of(snap(state: 'complete')): ('Concluída', ActivityTone.free),
      of(snap(state: 'cancelled')): ('Cancelada', ActivityTone.free),
      of(snap(state: 'error')): ('Erro', ActivityTone.error),
      standby(idle: 'Printing', homed: ''): ('Homing', ActivityTone.busy),
      standby(idle: 'Printing', c: creality(device: 3)): ('Calibrando', ActivityTone.busy),
      standby(idle: 'Printing'): ('Ocupada', ActivityTone.busy),
      of(const PrinterSnapshot(PrinterLink.klippyNotReady)): ('Indisponível', ActivityTone.warning),
      of(const PrinterSnapshot(PrinterLink.connecting)): ('Conectando', ActivityTone.offline),
      of(const PrinterSnapshot(PrinterLink.offline)): ('Offline', ActivityTone.offline),
    };
    for (final MapEntry(key: a, value: (label, tone)) in cases.entries) {
      expect(a.label, label);
      expect(a.label.contains(' '), isFalse);
      expect(a.tone, tone, reason: label);
      expect(a.description, isNotEmpty, reason: label);
    }
    expect(standby().description, 'Impressora livre, pronta para imprimir'); // v2/25 wording stays
  });

  group('plain values (background isolate, ADR 0006)', () {
    test('agrees with the snapshot entry for the same inputs', () {
      final inputs = [
        ('printing', 600.0, 'Printing', 'xyz', null, null),
        ('printing', 0.0, 'Printing', 'xyz', null, null),
        ('paused', 600.0, 'Ready', 'xyz', null, null),
        ('cancelling', 600.0, 'Printing', 'xyz', null, null),
        ('complete', 600.0, 'Ready', 'xyz', null, null),
        ('cancelled', 600.0, 'Ready', 'xyz', null, null),
        ('error', 600.0, 'Ready', 'xyz', null, null),
        ('standby', 0.0, 'Ready', 'xyz', 9, null),
        ('standby', 0.0, 'Printing', '', 9, null),
        ('standby', 0.0, 'Printing', 'x', 0, null),
        ('standby', 0.0, 'Printing', 'xyz', 0, 3),
        ('standby', 0.0, 'Ready', 'xyz', 0, 3),
      ];
      for (final (state, duration, idle, homed, cState, device) in inputs) {
        final fromSnapshot = of(
          snap(state: state, duration: duration, homed: homed, idle: idle),
          creality(state: cState, device: device),
        );
        final fromValues = PrinterActivity.fromValues(
          klipperState: state,
          printDuration: duration,
          idleState: idle,
          allAxesHomed: homed.length == 3,
          creality: creality(state: cState, device: device),
          now: t0.add(const Duration(seconds: 10)),
        );
        final why = '$state $duration $idle $homed $cState $device';
        expect(fromValues.phase, fromSnapshot.phase, reason: why);
        expect(fromValues.busy, fromSnapshot.busy, reason: why);
        expect(fromValues.label, fromSnapshot.label, reason: why);
        expect(fromValues.active, fromSnapshot.active, reason: why);
        expect(fromValues.canStartPrint, fromSnapshot.canStartPrint, reason: why);
      }
    });

    test('an unknown Klipper state reads as idle', () {
      expect(PrinterActivity.fromValues(klipperState: 'weird', printDuration: 0).phase, PrintPhase.idle);
    });
  });
}
