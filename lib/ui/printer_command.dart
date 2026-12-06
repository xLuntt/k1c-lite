import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../printers/command_runner.dart';
import '../printers/printer_config.dart';
import '../printers/printer_providers.dart';

export '../printers/command_runner.dart' show CommandOutcome, ConfirmWhen, ConfirmedWhen;

/// A G-code send from a button: the outcome, a snackbar already shown when it did not confirm.
typedef SendGcode = Future<CommandOutcome> Function(String script);

/// Runs [script] from a user action (ticket v2/33) and shows why it failed or expired, unless [isCurrent] says a
/// later send replaced it (fan slider moved again, another temperature). The messenger and the container are taken
/// now: the wait may outlive [context] (a sheet closed, a page left).
Future<CommandOutcome> sendPrinterCommand(
  BuildContext context,
  PrinterConfig config,
  String script, {
  ConfirmedWhen? confirmedWhen,
  bool Function()? isCurrent,
}) async {
  final messenger = ScaffoldMessenger.of(context);
  final container = ProviderScope.containerOf(context, listen: false);
  final outcome = await runPrinterCommand(container, config, script, confirmedWhen: confirmedWhen);
  final message = outcome.message;
  if (message != null && (isCurrent?.call() ?? true)) messenger.showSnackBar(SnackBar(content: Text(message)));
  return outcome;
}

/// [sendPrinterCommand] without a predicate, for screens that pass a sender down (extrude sheet, jog, home).
SendGcode printerSender(BuildContext context, PrinterConfig config) =>
    (script) => sendPrinterCommand(context, config, script);
