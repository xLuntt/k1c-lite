import 'package:moonraker_core/data/dto/machine/print_state_enum.dart';
import 'package:moonraker_core/data/dto/machine/printer_axis_enum.dart';

import '../printers/creality_channel.dart';
import '../printers/printer_session.dart';

/// Where a print stands as shown to the user (GLOSSARY "Print phase"). Labels are one word, feminine (a impressora).
enum PrintPhase {
  idle('Parada'),

  /// `printing` but no print time yet (heating, purge), or Creality's start sequence (:9999 state 9).
  preparing('Preparando'),
  printing('Imprimindo'),
  paused('Pausada'),
  complete('Concluída'),
  cancelled('Cancelada'),

  /// nexusp transient state while CANCEL_PRINT runs.
  cancelling('Cancelando'),
  error('Erro');

  const PrintPhase(this.label);

  final String label;

  /// A print is under way (ticket v2/30 Q2: Cancelando too): no new print, no extrusion or jog, notifications on.
  bool get isActive => this == preparing || this == printing || this == paused || this == cancelling;
}

/// What keeps Klipper busy outside a print (idle_timeout "Printing" with no job).
enum PrinterBusy {
  homing('Homing', 'Levando os eixos à origem…'),
  calibrating('Calibrando', 'Calibrando a mesa…'),
  other('Ocupada', 'Executando comandos…');

  const PrinterBusy(this.label, this.description);

  final String label;
  final String description;
}

/// Colour role of an activity; screens map it to their palette (dot, chip).
enum ActivityTone { offline, free, printing, busy, warning, error }

/// What a printer is doing right now and what that allows (GLOSSARY "Printer activity", ticket v2/30). Every screen
/// and the background service ask this instead of reading Klipper or :9999 states themselves.
class PrinterActivity {
  const PrinterActivity._(this.link, this.phase, {this.busy, this.startSequence = false, this.klippyMessage});

  /// From the live Moonraker snapshot plus the :9999 status (null while that channel has said nothing).
  /// [now] defaults to the clock; tests pin it.
  factory PrinterActivity.of(PrinterSnapshot snapshot, CrealityStatus? creality, {DateTime? now}) {
    final printer = snapshot.printer;
    if (snapshot.link != PrinterLink.ready || printer == null) {
      return PrinterActivity._(snapshot.link, PrintPhase.idle, klippyMessage: snapshot.message);
    }
    return _resolve(
      state: printer.print.state,
      printDuration: printer.print.printDuration,
      idleState: snapshot.idleState,
      allAxesHomed: printer.toolhead.homedAxes.containsAll(const {PrinterAxis.X, PrinterAxis.Y, PrinterAxis.Z}),
      creality: creality,
      now: now,
    );
  }

  /// Same rule from plain values, for the background isolate (ADR 0006), which polls Moonraker over HTTP and has its
  /// own :9999 channel ([creality]). [klipperState] is `print_stats.state` as Moonraker sends it; an unknown one reads
  /// as standby.
  factory PrinterActivity.fromValues({
    required String klipperState,
    required double printDuration,
    String? idleState,
    bool allAxesHomed = true,
    CrealityStatus? creality,
    DateTime? now,
  }) => _resolve(
    state: PrintState.values.where((s) => s.toJson() == klipperState).firstOrNull ?? PrintState.standby,
    printDuration: printDuration,
    idleState: idleState,
    allAxesHomed: allAxesHomed,
    creality: creality,
    now: now,
  );

  /// The phase Klipper alone reports (no :9999 start sequence): for [PrintJob] without a live activity and for
  /// [PrintStart], which matches Klipper's own job.
  static PrintPhase klipperPhase({required PrintState state, required double printDuration}) =>
      _klipperPhase(state, printDuration);

  static PrinterActivity _resolve({
    required PrintState state,
    required double printDuration,
    required String? idleState,
    required bool allAxesHomed,
    required CrealityStatus? creality,
    required DateTime? now,
  }) {
    final klipper = _klipperPhase(state, printDuration);
    if (_inStartSequence(klipper, creality, now ?? DateTime.now())) {
      return const PrinterActivity._(PrinterLink.ready, PrintPhase.preparing, startSequence: true);
    }
    // Outside a print Klipper is "Printing" only while running commands: homing, leveling, moves.
    PrinterBusy? busy;
    if (!klipper.isActive && klipper != PrintPhase.error && idleState == _klipperBusy) {
      // :9999 deviceState stays 3 for minutes after leveling ends → only trusted while Klipper is busy (v2/02).
      busy = creality?.calibrating == true
          ? PrinterBusy.calibrating
          // Homing has no flag (deviceState stays 0); the axes become homed one by one while busy.
          : !allAxesHomed
          ? PrinterBusy.homing
          : PrinterBusy.other;
    }
    return PrinterActivity._(PrinterLink.ready, klipper, busy: busy);
  }

  static const _klipperBusy = 'Printing';

  static PrintPhase _klipperPhase(PrintState state, double printDuration) => switch (state) {
    PrintState.printing => printDuration <= 0 ? PrintPhase.preparing : PrintPhase.printing,
    PrintState.paused => PrintPhase.paused,
    PrintState.complete => PrintPhase.complete,
    PrintState.cancelled => PrintPhase.cancelled,
    PrintState.cancelling => PrintPhase.cancelling,
    PrintState.error => PrintPhase.error,
    PrintState.standby => PrintPhase.idle,
  };

  /// Longest Creality start sequence trusted: observed 63 s with a full 7x7 calibration (2026-11-29, ticket v2/30).
  static const startSequenceLimit = Duration(minutes: 5);

  /// Creality's start sequence: :9999 state 9 while Klipper has no job running (v2/20; standby, or still showing how
  /// the last job ended: complete, cancelled, error). Not gated by idle_timeout (it reads "Ready" for 0.5 s at Z homing
  /// and 1.7 s before the hand-off, capture 2026-11-29) but by age: a :9999 client the printer stopped pushing to keeps
  /// the old value, and a stale 9 must not hold the printer "Preparando" (and the notification on) after the print.
  static bool _inStartSequence(PrintPhase klipper, CrealityStatus? creality, DateTime now) {
    final since = creality?.printStateSince;
    return creality?.printState == CrealityStatus.startSequenceState &&
        since != null &&
        now.difference(since) < startSequenceLimit &&
        !klipper.isActive;
  }

  final PrinterLink link;

  /// [PrintPhase.idle] whenever the link is not ready.
  final PrintPhase phase;

  /// Busy outside a print; null during a print, on error, or when idle.
  final PrinterBusy? busy;

  /// Preparando comes from Creality's start sequence, not from Klipper: Klipper has no job to pause or cancel yet and
  /// no :9999 frame to stop the sequence was ever captured (CODING_STANDARDS rule 8, ticket v2/30 Q6).
  final bool startSequence;

  /// Klippy state message when [link] is [PrinterLink.klippyNotReady].
  final String? klippyMessage;

  /// Moonraker answers (Klipper may still be starting): reads and Terminal sends can go through.
  bool get reachable => link.reachable;

  bool get _ready => link == PrinterLink.ready;

  bool get active => phase.isActive;

  /// A new print needs Klipper ready, no print under way and Klipper not busy (homing, leveling — ticket v2/30 Q4).
  bool get canStartPrint => _ready && !active && busy == null;

  /// Why a print cannot start, for the Arquivos screens; null when it can, or when the link is not ready (those
  /// screens show the connection state themselves).
  String? get whyNoStart => !_ready || canStartPrint
      ? null
      : active
      ? 'Impressão em andamento: não é possível iniciar outra.'
      : 'Impressora ocupada (${busy!.label}): aguarde para imprimir.';

  /// Extrusion/retraction: same rule as starting a print.
  bool get canExtrude => canStartPrint;

  /// Why Extrusão/Retração is off; null when it is allowed or the link is not ready.
  String? get whyNoExtrude => !_ready || canExtrude
      ? null
      : active
      ? 'Indisponível durante a impressão'
      : 'Indisponível agora (${busy!.label})';

  /// Jog moves queue behind whatever Klipper is doing, so only a print blocks them.
  bool get canJog => _ready && !active;

  bool get canPause => !startSequence && (phase == PrintPhase.printing || phase == PrintPhase.preparing);

  bool get canResume => phase == PrintPhase.paused;

  bool get canCancel =>
      !startSequence && (phase == PrintPhase.preparing || phase == PrintPhase.printing || phase == PrintPhase.paused);

  /// The Terminal asks before sending while a print is active, not while merely busy (ticket v2/30 Q7).
  bool get confirmBeforeSend => active;

  /// One word for the chip and the printer title (ticket v2/30 Q5).
  String get label => switch (link) {
    PrinterLink.offline => 'Offline',
    PrinterLink.connecting => 'Conectando',
    PrinterLink.klippyNotReady => 'Indisponível',
    PrinterLink.ready => busy?.label ?? phase.label,
  };

  /// One line under the title (v2/25 wording; Homing/Calibrando/Ocupada/Preparando new in v2/30).
  String get description => switch (link) {
    PrinterLink.offline => 'Não foi possível conectar. Verifique se a impressora está ligada e o IP.',
    PrinterLink.connecting => 'Conectando à impressora…',
    PrinterLink.klippyNotReady => 'Klipper não está pronto (${klippyMessage ?? 'iniciando'}).',
    PrinterLink.ready =>
      busy?.description ??
          switch (phase) {
            PrintPhase.idle => 'Impressora livre, pronta para imprimir',
            PrintPhase.preparing when startSequence => 'Preparando a impressão (home e calibração)…',
            PrintPhase.preparing => 'Preparando a impressão…',
            PrintPhase.printing => 'Impressão em andamento',
            PrintPhase.paused => 'Impressão pausada',
            PrintPhase.complete => 'Impressão concluída, impressora livre',
            PrintPhase.cancelled => 'Impressão cancelada, impressora livre',
            PrintPhase.cancelling => 'Cancelando a impressão…',
            PrintPhase.error => 'A impressora reportou um erro',
          },
  };

  ActivityTone get tone => switch (link) {
    PrinterLink.offline || PrinterLink.connecting => ActivityTone.offline,
    PrinterLink.klippyNotReady => ActivityTone.warning,
    PrinterLink.ready when busy != null => ActivityTone.busy,
    PrinterLink.ready => switch (phase) {
      PrintPhase.idle || PrintPhase.complete || PrintPhase.cancelled => ActivityTone.free,
      PrintPhase.preparing => ActivityTone.busy,
      PrintPhase.printing => ActivityTone.printing,
      PrintPhase.paused || PrintPhase.cancelling => ActivityTone.warning,
      PrintPhase.error => ActivityTone.error,
    },
  };
}
