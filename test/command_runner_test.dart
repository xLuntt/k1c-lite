import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:k1c_lite/print/printer_activity.dart';
import 'package:k1c_lite/printers/command_runner.dart';
import 'package:k1c_lite/printers/printer_commands.dart';
import 'package:k1c_lite/printers/printer_status_parser.dart';
import 'package:k1c_lite/printers/printer_snapshot.dart';
import 'package:moonraker_core/network/json_rpc_client.dart';
import 'package:moonraker_core/util/logger.dart';
import 'package:rxdart/rxdart.dart';

/// Ticket v2/33: a fake session (the gcode future + the live state stream) and a short cap for the 90 s.
void main() {
  const cap = Duration(milliseconds: 80);
  PrinterNow state(String marker, {PrinterLink link = PrinterLink.ready}) =>
      PrinterNow(PrinterSnapshot(link, idleState: marker));
  bool reached(PrinterNow now) => now.snapshot.idleState == 'target';

  late BehaviorSubject<PrinterNow> states;
  late Completer<void> reply;
  late List<Timer> timers;
  late List<String> sent;

  setUp(() {
    // Like the session's snapshots: the current state replays on listen.
    states = BehaviorSubject.seeded(state('start'));
    reply = Completer<void>();
    timers = [];
    sent = [];
  });

  /// Runs inside a zone that records the timers the runner creates, to check they are all closed.
  Future<CommandOutcome> run({ConfirmedWhen? confirmedWhen}) => runZoned(
    () => CommandRunner.run(
      'M106 S128',
      send: (s) {
        sent.add(s);
        return reply.future;
      },
      states: states.stream,
      confirmedWhen: confirmedWhen,
      timeout: cap,
    ),
    zoneSpecification: ZoneSpecification(
      createTimer: (self, parent, zone, d, f) {
        final t = parent.createTimer(zone, d, f);
        timers.add(t);
        return t;
      },
    ),
  );

  void expectClosed() {
    expect(states.hasListener, isFalse, reason: 'subscription closed');
    expect(timers, isNotEmpty);
    expect(timers.where((t) => t.isActive), isEmpty, reason: 'cap timer closed');
  }

  test('without a predicate, Klipper\'s reply confirms', () async {
    final outcome = run();
    await pumpEventQueue();
    reply.complete();
    expect((await outcome).result, CommandResult.confirmed);
    expect(sent, ['M106 S128']);
    expectClosed();
  });

  test('a reply before the predicate holds keeps waiting; the state then confirms', () async {
    var finished = false;
    final outcome = run(confirmedWhen: reached)..then((_) => finished = true);
    await pumpEventQueue();
    reply.complete();
    states.add(state('other'));
    await pumpEventQueue();
    expect(finished, isFalse);
    states.add(state('target'));
    expect((await outcome).result, CommandResult.confirmed);
    expectClosed();
  });

  test('the predicate holding before the reply confirms at once', () async {
    final outcome = run(confirmedWhen: reached);
    await pumpEventQueue();
    states.add(state('target'));
    expect((await outcome).result, CommandResult.confirmed);
    expect(reply.isCompleted, isFalse);
    expectClosed();
  });

  test('a Klipper error fails with its message', () async {
    final outcome = run(confirmedWhen: reached);
    await pumpEventQueue();
    reply.completeError(JRpcError(400, 'Must home axis first: 10.000 0.000 0.000 [0.000]'));
    final o = await outcome;
    expect(o.result, CommandResult.failed);
    expect(o.fromKlipper, isTrue);
    expect(o.cause, 'Must home axis first: 10.000 0.000 0.000 [0.000]');
    expect(o.message, 'Comando falhou: Must home axis first: 10.000 0.000 0.000 [0.000]');
    expectClosed();
  });

  test('a socket error fails at once, without waiting for the cap', () async {
    final outcome = run();
    await pumpEventQueue();
    reply.completeError(const SocketExceptionLike());
    final o = await outcome.timeout(cap ~/ 2);
    expect(o.result, CommandResult.failed);
    expect(o.fromKlipper, isFalse);
    expect(o.message, 'Sem conexão com a impressora');
    expectClosed();
  });

  test('the link dropping while waiting fails at once', () async {
    final outcome = run(confirmedWhen: reached);
    await pumpEventQueue();
    states.add(state('other', link: PrinterLink.offline));
    final o = await outcome.timeout(cap ~/ 2);
    expect(o.result, CommandResult.failed);
    expect(o.message, 'Sem conexão com a impressora');
    expectClosed();
  });

  test('no reply and no state within the cap → expired', () async {
    final o = await run(confirmedWhen: reached);
    expect(o.result, CommandResult.expired);
    expect(o.message, 'Sem resposta; a impressora pode ainda estar executando');
    expectClosed();
  });

  test('a reply without the state within the cap → expired', () async {
    final outcome = run(confirmedWhen: reached);
    await pumpEventQueue();
    reply.complete();
    final o = await outcome;
    expect(o.result, CommandResult.expired);
    expectClosed();
  });

  test('a link not reachable on the first state fails at once and sends nothing', () async {
    states.add(state('start', link: PrinterLink.connecting));
    final o = await run().timeout(cap ~/ 2);
    expect(o.result, CommandResult.failed);
    expect(o.message, 'Sem conexão com a impressora');
    expect(sent, isEmpty);
    expectClosed();
  });

  test('the cap is 90 s', () => expect(CommandRunner.cap, const Duration(seconds: 90)));

  group('ConfirmWhen', confirmWhenTests);
}

/// What each screen waits for, on the K1C fixture (mid-print, model_fan 100 %, nozzle 220, bed 50).
void confirmWhenTests() {
  Map<String, dynamic> load(String name) =>
      (jsonDecode(File('test/fixtures/$name').readAsStringSync()) as Map<String, dynamic>)['result']
          as Map<String, dynamic>;
  late PrinterNow Function([Map<String, dynamic> update]) now;

  setUpAll(() {
    setupIsolateLogger();
    final objects = (load('k1c_objects_list.json')['objects'] as List).cast<String>();
    final status = load('k1c_objects_query.json')['status'] as Map<String, dynamic>;
    now = ([update = const {}]) => PrinterNow(
      PrinterSnapshot(
        PrinterLink.ready,
        printer: PrinterStatusParser.applyUpdate(PrinterStatusParser.fromQuery(objects, status), {
          'print_stats': {'print_duration': 600.0},
          'toolhead': {'homed_axes': 'xyz'},
          ...update,
        }),
      ),
    );
  });

  test('fanAt: the reported % of that fan', () {
    expect(ConfirmWhen.fanAt('model_fan', 100)(now()), isTrue);
    expect(ConfirmWhen.fanAt('model_fan', 50)(now()), isFalse);
    expect(
      ConfirmWhen.fanAt('model_fan', 50)(
        now({
          'fan_generic model_fan': {'speed': 0.5},
        }),
      ),
      isTrue,
    );
    expect(ConfirmWhen.fanAt('side_fan', 100)(now()), isFalse, reason: 'another fan');
  });

  test('heaterTarget: the reported target of that heater', () {
    expect(ConfirmWhen.heaterTarget(Heater.nozzle, 220)(now()), isTrue);
    expect(ConfirmWhen.heaterTarget(Heater.bed, 220)(now()), isFalse);
    expect(
      ConfirmWhen.heaterTarget(Heater.bed, 60)(
        now({
          'heater_bed': {'target': 60.0},
        }),
      ),
      isTrue,
    );
  });

  test('leftPhase: the print is no longer in the phase it was sent from', () {
    expect(now().activity.phase, PrintPhase.printing);
    expect(ConfirmWhen.leftPhase(PrintPhase.printing)(now()), isFalse);
    expect(
      ConfirmWhen.leftPhase(PrintPhase.printing)(
        now({
          'print_stats': {'state': 'paused', 'print_duration': 600.0},
        }),
      ),
      isTrue,
    );
  });
}

class SocketExceptionLike implements Exception {
  const SocketExceptionLike();
}
