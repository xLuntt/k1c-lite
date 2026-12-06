import 'dart:async';

import 'package:moonraker_core/network/json_rpc_client.dart';
import 'package:rxdart/rxdart.dart';

import '../print/printer_activity.dart';
import 'printer_commands.dart';
import 'creality_channel.dart';
import 'printer_snapshot.dart';

/// The live state a command waits on: the Moonraker snapshot plus the :9999 status (ticket v2/33).
class PrinterNow {
  const PrinterNow(this.snapshot, [this.creality]);

  final PrinterSnapshot snapshot;
  final CrealityStatus? creality;

  PrinterActivity get activity => PrinterActivity.of(snapshot, creality);

  /// Both streams replay their current value on listen (BehaviorSubjects), so this emits at once.
  static Stream<PrinterNow> of(Stream<PrinterSnapshot> snapshots, Stream<CrealityStatus> creality) =>
      Rx.combineLatest2(snapshots, creality, PrinterNow.new);
}

/// "The command did what it was for", judged on the printer's state (ticket v2/33 Q2).
typedef ConfirmedWhen = bool Function(PrinterNow now);

/// The "confirmed when" of each screen (ticket v2/33 Q2), here so screens only wire them.
abstract final class ConfirmWhen {
  /// Fans sheet: the printer reports the fan at [percent].
  static ConfirmedWhen fanAt(String name, int percent) =>
      (now) => PrinterCommands.fanPercent(now.snapshot.printer, name) == percent;

  /// Temperature sheet: the printer reports [target] as the heater's target.
  static ConfirmedWhen heaterTarget(Heater heater, int target) =>
      (now) => heater.target(now.snapshot.printer)?.round() == target;

  /// Impressão pause/resume/cancel: the print left the phase it was sent from.
  static ConfirmedWhen leftPhase(PrintPhase from) =>
      (now) => now.activity.phase != from;
}

enum CommandResult { confirmed, failed, expired }

class CommandOutcome {
  const CommandOutcome.confirmed() : result = CommandResult.confirmed, cause = null, fromKlipper = false;
  const CommandOutcome.klipperError(String this.cause) : result = CommandResult.failed, fromKlipper = true;
  const CommandOutcome.noConnection()
    : result = CommandResult.failed,
      cause = 'Sem conexão com a impressora',
      fromKlipper = false;
  const CommandOutcome.expired()
    : result = CommandResult.expired,
      cause = 'Sem resposta; a impressora pode ainda estar executando',
      fromKlipper = false;

  final CommandResult result;

  /// Why it did not confirm, in pt-BR (Klipper's own text for [fromKlipper], e.g. "Must home axis first").
  final String? cause;

  /// Klipper answered with an error, which it also echoes on the console as `!! cause`.
  final bool fromKlipper;

  bool get confirmed => result == CommandResult.confirmed;

  /// What the screens show when it did not confirm.
  String? get message => switch (result) {
    CommandResult.confirmed => null,
    CommandResult.failed when fromKlipper => 'Comando falhou: $cause',
    _ => cause,
  };
}

/// Runs a G-code script and tells whether it worked (ticket v2/33). Moonraker answers `printer.gcode.script` only
/// when the whole script has run (a PAUSE that parks the head, a heat-and-wait), so there is no short RPC timeout:
/// one [cap] bounds the wait instead, and a dropped link fails at once.
class CommandRunner {
  static const cap = Duration(seconds: 90);

  /// Sends [script] with [send] once [states] shows a reachable link, and waits on them (own subscription and timer,
  /// closed on every outcome):
  /// - no [confirmedWhen]: confirmed by Klipper's reply;
  /// - with it: confirmed once it holds on a state, before or after the reply (a reply alone keeps waiting);
  /// - Klipper error → failed with its message; any other send error or the link not reachable → failed at once.
  ///   Not reachable on the first state → nothing is sent: the websocket would buffer the script and run it on
  ///   connect, after the screen said it failed;
  /// - neither within [timeout] → expired.
  static Future<CommandOutcome> run(
    String script, {
    required Future<void> Function(String script) send,
    required Stream<PrinterNow> states,
    ConfirmedWhen? confirmedWhen,
    Duration timeout = cap,
  }) {
    final done = Completer<CommandOutcome>();
    StreamSubscription<PrinterNow>? sub;
    Timer? timer;
    var sent = false;

    void finish(CommandOutcome outcome) {
      if (done.isCompleted) return;
      sub?.cancel();
      timer?.cancel();
      done.complete(outcome);
    }

    void sendNow() {
      sent = true;
      send(script).then(
        (_) {
          if (confirmedWhen == null) finish(const CommandOutcome.confirmed());
        },
        onError: (Object e) =>
            finish(e is JRpcError ? CommandOutcome.klipperError(e.message) : const CommandOutcome.noConnection()),
      );
    }

    timer = Timer(timeout, () => finish(const CommandOutcome.expired()));
    sub = states.listen(
      (now) {
        if (!now.snapshot.link.reachable) return finish(const CommandOutcome.noConnection());
        if (!sent) sendNow();
        if (confirmedWhen != null && confirmedWhen(now)) finish(const CommandOutcome.confirmed());
      },
      onError: (Object _) => finish(const CommandOutcome.noConnection()),
      onDone: () => finish(const CommandOutcome.noConnection()),
    );
    return done.future;
  }
}
