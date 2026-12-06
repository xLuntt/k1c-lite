import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:moonraker_core/data/dto/files/gcode_file.dart';

import '../files/gcode_files.dart';
import '../print/print_job.dart';
import '../print/printer_activity.dart';
import '../printers/creality_channel.dart';
import '../printers/printer_config.dart';
import '../printers/printer_status_parser.dart';
import 'print_watch.dart';

/// The background service's transport (ticket v2/31): one Moonraker HTTP poll → a [WatchSample]. The isolate keeps
/// its own sockets (ADR 0006); what the numbers mean comes from the same [PrintJob.of] as the Impressão screen.
/// The HTTP client is injected in tests.
class PrintPoller {
  PrintPoller(this.config, {http.Client? client}) : _ownsClient = client == null, _client = client ?? http.Client();

  final PrinterConfig config;
  final http.Client _client;
  final bool _ownsClient;
  static const _timeout = Duration(seconds: 4);

  /// Metadata of the last file asked for (one fetch per file; null when the printer has none).
  String? _metaFile;
  GCodeFile? _meta;

  /// [wasActive]: the watch saw an active print at its last poll; when it is no longer active, the sample describes
  /// Moonraker history's latest job (the printer never reports "complete", ADR 0006). Null = unreachable.
  Future<WatchSample?> poll({required bool wasActive, CrealityStatus? creality, DateTime? now}) async {
    try {
      final result = await _get('/printer/objects/query', query: 'print_stats&virtual_sdcard');
      if (result == null) return null;
      final printer = PrinterStatusParser.fromPartialQuery(result['status'] as Map<String, dynamic>);
      final stats = printer.print;
      // Same rule as the app (ticket v2/30): Creality's start sequence counts as an active print.
      final phase = PrinterActivity.fromValues(
        klipperState: stats.state.toJson(),
        printDuration: stats.printDuration,
        creality: creality,
        now: now,
      ).phase;
      if (wasActive && !phase.isActive) {
        final job = await _lastJob();
        if (job != null) {
          final file = await _metadata(job['filename'] as String? ?? '');
          return WatchSample.ended(job, phase: phase, gramsPerMm: _gramsPerMm(file), message: stats.message);
        }
      }
      final file = await _metadata(stats.filename);
      final job = PrintJob.of(
        file == null ? printer : printer.copyWith(currentFile: file),
        now: now,
        creality: creality,
        phase: phase,
      );
      return WatchSample.of(job, filamentUsedMm: stats.filamentUsed, gramsPerMm: _gramsPerMm(file));
    } catch (_) {
      return null;
    }
  }

  /// Largest slicer thumbnail of the last file polled; its path is relative to the file's folder.
  Future<Uint8List?> thumbnail() async {
    final rel = _meta?.bigImagePath, file = _metaFile;
    if (rel == null || file == null) return null;
    final dir = file.contains('/') ? file.substring(0, file.lastIndexOf('/') + 1) : '';
    try {
      final res = await _client.get(GcodeFiles.thumbnailUri(config.host, config.port, '$dir$rel')).timeout(_timeout);
      return res.statusCode == 200 ? res.bodyBytes : null;
    } catch (_) {
      return null;
    }
  }

  /// Closes the HTTP client this poller opened (CODING_STANDARDS rule 4).
  void close() {
    if (_ownsClient) _client.close();
  }

  static double? _gramsPerMm(GCodeFile? file) {
    final weight = file?.filamentWeightTotal, length = file?.filamentTotal;
    return (weight != null && length != null && length > 0) ? weight / length : null;
  }

  /// Latest Moonraker history job: tells how the print ended even if "complete" was missed between polls.
  Future<Map<String, dynamic>?> _lastJob() async {
    try {
      final result = await _get('/server/history/list', params: {'limit': '1', 'order': 'desc'});
      final jobs = (result?['jobs'] as List?) ?? const [];
      return jobs.isEmpty ? null : jobs.first as Map<String, dynamic>;
    } catch (_) {
      return null;
    }
  }

  Future<GCodeFile?> _metadata(String filename) async {
    if (filename.isEmpty) return null;
    if (_metaFile == filename) return _meta;
    try {
      final result = await _get('/server/files/metadata', params: {'filename': filename});
      if (result == null) return null;
      _meta = GCodeFile.fromMetaData(filename, GcodeFiles.root, result);
      _metaFile = filename;
      return _meta;
    } catch (_) {
      return null;
    }
  }

  /// Moonraker's `result`, or null for a non-200 answer. [query]: a raw query (object names without `=`, which
  /// Moonraker reads as "all attributes").
  Future<Map<String, dynamic>?> _get(String path, {Map<String, String>? params, String? query}) async {
    final uri = Uri(
      scheme: 'http',
      host: config.host,
      port: config.port,
      path: path,
      query: query,
      queryParameters: params,
    );
    final res = await _client.get(uri).timeout(_timeout);
    if (res.statusCode != 200) return null;
    return (jsonDecode(res.body) as Map<String, dynamic>)['result'] as Map<String, dynamic>;
  }
}
