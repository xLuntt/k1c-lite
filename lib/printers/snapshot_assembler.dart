import 'package:moonraker_core/data/dto/files/gcode_file.dart';

import '../files/gcode_files.dart';
import 'printer_snapshot.dart';
import 'printer_status_parser.dart';

/// What the session does after feeding the assembler: emit [snapshot] (if any) and fetch the slicer metadata of
/// [metadataToFetch] (if any) through `server.files.metadata`, reporting back with `metadataFetched`/`metadataFailed`.
class AssemblerStep {
  const AssemblerStep({this.snapshot, this.metadataToFetch});

  static const none = AssemblerStep();

  final PrinterSnapshot? snapshot;
  final String? metadataToFetch;
}

/// Joins what the Moonraker websocket reports into the [PrinterSnapshot] the app shows (ticket v2/32): the link
/// state, the subscribed Klipper status and its updates, `idle_timeout.state` (not parsed by the core) and the
/// printing file's metadata. Pure: no socket, no timer; the caller passes the time where a retry depends on it.
class SnapshotAssembler {
  /// Wait after a failed metadata fetch before asking again (the file may still be uploading).
  static const metadataRetry = Duration(seconds: 30);

  PrinterSnapshot _current = const PrinterSnapshot(PrinterLink.connecting);
  String? _idleState;
  GCodeFile? _currentFile;
  String? _fetchingFile;
  DateTime _metadataRetryAt = DateTime(0);

  /// The last snapshot handed out.
  PrinterSnapshot get current => _current;

  /// What to subscribe to: the objects the parser reads plus `idle_timeout.state` when the printer has it.
  static Map<String, dynamic> subscribeQuery(List<String> objects) => {
    ...PrinterStatusParser.queryableObjects(objects),
    if (objects.contains('idle_timeout')) 'idle_timeout': ['state'],
  };

  /// A link change without Klipper status (connecting, offline, Klipper not ready with its [message]).
  AssemblerStep link(PrinterLink link, DateTime now, {String? message}) =>
      _emit(PrinterSnapshot(link, message: message), now);

  /// The websocket started (re)connecting: shown only when coming from offline, not over a live state.
  AssemblerStep clientConnecting(DateTime now) =>
      _current.link == PrinterLink.offline ? link(PrinterLink.connecting, now) : AssemblerStep.none;

  /// The answer to `printer.objects.subscribe`: the printer is ready.
  AssemblerStep subscribed(List<String> objects, Map<String, dynamic> status, DateTime now) => _emit(
    PrinterSnapshot(PrinterLink.ready, printer: PrinterStatusParser.fromQuery(objects, _takeExtras(status))),
    now,
  );

  /// One `notify_status_update` payload; ignored until the printer is ready.
  AssemblerStep statusUpdate(Map<String, dynamic> status, DateTime now) {
    final printer = _current.printer;
    if (_current.link != PrinterLink.ready || printer == null) return AssemblerStep.none;
    return _emit(
      PrinterSnapshot(PrinterLink.ready, printer: PrinterStatusParser.applyUpdate(printer, _takeExtras(status))),
      now,
    );
  }

  /// `server.files.metadata` answered for [filename]; attached only if that file is still the one printing.
  AssemblerStep metadataFetched(String filename, Map<String, dynamic> metadata, DateTime now) {
    _fetchDone(filename);
    _currentFile = GCodeFile.fromMetaData(filename, GcodeFiles.root, metadata);
    if (_current.printer?.print.filename != filename) return AssemblerStep.none;
    return _emit(_current, now);
  }

  /// `server.files.metadata` failed for [filename]: no new fetch before [metadataRetry].
  void metadataFailed(String filename, DateTime now) {
    _fetchDone(filename);
    _metadataRetryAt = now.add(metadataRetry);
  }

  void _fetchDone(String filename) {
    if (_fetchingFile == filename) _fetchingFile = null;
  }

  /// Pulls the objects the core does not parse out of a status map (keeps the rest for the parser).
  Map<String, dynamic> _takeExtras(Map<String, dynamic> status) {
    final idle = status['idle_timeout'];
    if (idle is! Map) return status;
    final state = idle['state'];
    if (state is String) _idleState = state;
    return {...status}..remove('idle_timeout');
  }

  AssemblerStep _emit(PrinterSnapshot snapshot, DateTime now) {
    String? fetch;
    final printer = snapshot.printer;
    if (printer != null) {
      final filename = printer.print.filename;
      if (filename.isNotEmpty) {
        if (_currentFile?.name == filename) {
          if (printer.currentFile != _currentFile) {
            snapshot = snapshot.copyWith(printer: printer.copyWith(currentFile: _currentFile));
          }
        } else if (_fetchingFile != filename && now.isAfter(_metadataRetryAt)) {
          fetch = _fetchingFile = filename;
        }
      }
    }
    if (snapshot.link == PrinterLink.ready && snapshot.idleState != _idleState) {
      snapshot = snapshot.copyWith(idleState: _idleState);
    }
    _current = snapshot;
    return AssemblerStep(snapshot: snapshot, metadataToFetch: fetch);
  }
}
