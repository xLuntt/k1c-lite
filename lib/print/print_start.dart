import 'package:moonraker_core/data/dto/machine/printer.dart';

import '../files/gcode_files.dart';
import '../printers/creality_channel.dart';
import 'printer_activity.dart';
import '../util/poll.dart';

/// Why a :9999 start was not sent (ticket v2/20). Each has its own message: a Moonraker failure must not read as a
/// :9999 one (that is how the JSON-RPC list wrapper bug hid behind "porta 9999 não disponível").
enum StartOutcome { sent, filesUnavailable, channelUnavailable }

/// Starting a print the way the printer's screen does (ticket v2/20). Pure: the UI passes in how to reach the printer.
abstract final class PrintStart {
  /// Resolves the absolute path of [file] (Moonraker gcodes root), waits for :9999 and sends the start.
  static Future<StartOutcome> send({
    required String file,
    required Future<String?> Function() gcodesRoot,
    required Future<bool> Function(Duration limit) waitConnected,
    required bool Function(String absolutePath) startPrint,
    void Function(Object error, StackTrace stack)? onError,
  }) async {
    String? root;
    try {
      root = await gcodesRoot();
    } catch (e, s) {
      onError?.call(e, s);
    }
    if (root == null) return StartOutcome.filesUnavailable;
    if (!await waitConnected(const Duration(seconds: 5))) return StartOutcome.channelUnavailable;
    return startPrint(GcodeFiles.absolutePath(root, file)) ? StartOutcome.sent : StartOutcome.channelUnavailable;
  }

  /// The printer took the job: Klipper prints [file], or the :9999 print state left [crealityStateBefore] (the value
  /// read just before sending) for a busy one — 9 is Creality's start sequence, when Klipper is still standby.
  static bool confirmed({
    required String file,
    required Printer? klipper,
    required CrealityStatus? creality,
    required int? crealityStateBefore,
  }) {
    final job = klipper?.print;
    if (job != null &&
        job.filename == file &&
        PrinterActivity.klipperPhase(state: job.state, printDuration: job.printDuration).isActive) {
      return true;
    }
    final now = creality?.printState;
    return now != null && now != CrealityStatus.idleState && now != crealityStateBefore;
  }

  /// Polls [read] until [confirmed] or [limit].
  static Future<bool> waitConfirmed({
    required String file,
    required (Printer?, CrealityStatus?) Function() read,
    required int? crealityStateBefore,
    Duration limit = const Duration(seconds: 20),
  }) => pollUntil(() {
    final (klipper, creality) = read();
    return confirmed(file: file, klipper: klipper, creality: creality, crealityStateBefore: crealityStateBefore);
  }, limit);
}
