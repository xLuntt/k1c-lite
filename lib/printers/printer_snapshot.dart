import 'dart:async';

import 'package:moonraker_core/data/dto/machine/printer.dart';

enum PrinterLink {
  /// Websocket to Moonraker not open (wrong IP, printer off, Wi-Fi…).
  offline,
  connecting,

  /// Moonraker reachable but Klipper is not ready (startup, shutdown, error).
  klippyNotReady,
  ready,
}

extension PrinterLinkReach on PrinterLink {
  /// Moonraker answers (Klipper may still be starting): reads and G-code sends can go through.
  bool get reachable => this == PrinterLink.ready || this == PrinterLink.klippyNotReady;
}

extension UntilReachable on Stream<PrinterSnapshot> {
  /// The first reachable snapshot; [TimeoutException] if none comes within [timeout] (ticket v2/32).
  Future<PrinterSnapshot> untilReachable({required Duration timeout}) =>
      firstWhere((s) => s.link.reachable).timeout(timeout);
}

class PrinterSnapshot {
  const PrinterSnapshot(this.link, {this.printer, this.message, this.idleState});

  final PrinterLink link;
  final Printer? printer;

  /// Klipper `idle_timeout.state`: "Idle" | "Ready" | "Printing" ("Printing" also while homing/leveling
  /// outside a print). Not parsed by the Mobileraker core, kept here for the device status chip.
  final String? idleState;

  /// Klippy state message when [link] is [PrinterLink.klippyNotReady].
  final String? message;

  PrinterSnapshot copyWith({Printer? printer, String? idleState}) =>
      PrinterSnapshot(link, printer: printer ?? this.printer, message: message, idleState: idleState ?? this.idleState);
}
