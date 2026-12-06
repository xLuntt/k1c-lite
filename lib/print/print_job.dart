import 'dart:math' as math;

import 'package:moonraker_core/data/dto/machine/printer.dart';

import '../printers/creality_channel.dart';
import 'layer_table.dart';
import 'printer_activity.dart';

/// What the Impressão screen shows, derived from the live [Printer] (+ its file metadata in `currentFile`).
class PrintJob {
  const PrintJob({
    required this.phase,
    required this.filename,
    required this.progress,
    required this.elapsed,
    this.remaining,
    this.eta,
    this.currentLayer,
    this.totalLayers,
    this.message = '',
  });

  final PrintPhase phase;
  final String filename;

  /// 0..1, gcode byte position inside the slicer's start/end bytes when metadata is known.
  final double progress;
  final Duration elapsed;
  final Duration? remaining;
  final DateTime? eta;
  final int? currentLayer;
  final int? totalLayers;
  final String message;

  /// The Impressão card is shown for an active print or the last file; Creality's start sequence has no file yet.
  bool get shown => filename.isNotEmpty || phase.isActive;

  String get title => filename.isNotEmpty ? filename : 'Preparando a impressão…';

  /// [layerZ]: nozzle Z for the layer counter, ideally filtered by [LayerZFilter]; defaults to the raw gcode Z.
  /// [creality]: the :9999 status; its `printLeftTime` is the printer's own remaining time, preferred when > 0 and
  /// about this file ([CrealityStatus.isAbout]) because it is what the printer screen shows and reacts to speed
  /// changes immediately (ticket v2/09). Both transports (app websocket, background poll) come through here (v2/31).
  /// [layers]: the file's `;Z:` layer tops (ticket v2/15) — right even with variable layer height.
  /// [phase]: the live [PrinterActivity.phase] (Creality's start sequence reads as Preparando, ticket v2/30); without
  /// it, the phase Klipper alone reports.
  factory PrintJob.of(
    Printer printer, {
    DateTime? now,
    double? layerZ,
    CrealityStatus? creality,
    LayerTable? layers,
    PrintPhase? phase,
  }) {
    final stats = printer.print;
    final file = printer.currentFile?.name == stats.filename ? printer.currentFile : null;

    phase ??= PrinterActivity.klipperPhase(state: stats.state, printDuration: stats.printDuration);

    // nexusp's virtual_sdcard.layer and :9999 `layer` jump with Z-hops and drift; derive the layer from the nozzle Z:
    // by the gcode's own layer tops when known (variable layer height), else by the slicer's layer height.
    // Total: the slicer's layer count (metadata object_height can be wrong: 3 mm for a 50 mm tower — ticket v2/15).
    final lh = file?.layerHeight, flh = file?.firstLayerHeight ?? lh, height = file?.objectHeight;
    int? layerAt(double z) => layers != null
        ? layers.layerAt(z)
        : (lh == null || lh <= 0 || flh == null)
        ? null
        : ((z - flh) / lh).round() + 1;
    final totalLayers =
        stats.totalLayer ??
        file?.layerCount ??
        layers?.count ??
        (height != null && lh != null && lh > 0 && flh != null ? ((height - flh) / lh).round() + 1 : null);
    int? currentLayer = stats.currentLayer;
    if (currentLayer == null && phase != PrintPhase.preparing && phase.isActive) {
      final pos = printer.gCodeMove.gcodePosition;
      final z = layerZ ?? (pos.length > 2 ? pos[2] : null);
      final l = z == null ? null : layerAt(z);
      if (l != null) currentLayer = totalLayers == null ? math.max(l, 1) : l.clamp(1, totalLayers);
    }

    Duration? remaining;
    if (phase == PrintPhase.printing || phase == PrintPhase.paused) {
      final printerLeft = creality != null && creality.isAbout(stats.filename) ? creality.printLeftTime : null;
      final secs = (printerLeft != null && printerLeft > 0)
          ? printerLeft
          : estimateRemainingSeconds(
              printed: stats.printDuration,
              progress: printer.printProgress,
              slicerEstimate: file?.estimatedTime,
            );
      if (secs != null) remaining = Duration(seconds: secs);
    }

    return PrintJob(
      phase: phase,
      filename: stats.filename,
      progress: printer.printProgress.clamp(0.0, 1.0),
      elapsed: Duration(seconds: stats.printDuration.toInt()), // print time, like the Creality app (excludes heating)
      remaining: remaining,
      eta: remaining == null ? null : (now ?? DateTime.now()).add(remaining),
      currentLayer: currentLayer,
      totalLayers: totalLayers,
      message: stats.message,
    );
  }
}

/// Remaining time (ticket v2/09): the part of the job still to print (1 − progress) times an estimated total that
/// blends the slicer's estimate with the real pace (print time ÷ progress), weighted by progress — slicer at the
/// start, real pace near the end. (Blending "total − printed" instead collapses to slicer × (1 − p) and ignores the
/// pace.) Adapts to speed changes and never runs out while printing (≥ 1 min). Null when there is nothing to use.
int? estimateRemainingSeconds({required double printed, required double progress, required double? slicerEstimate}) {
  const minProgressForPace = 0.02, floor = 60;
  final p = progress.clamp(0.0, 1.0);
  final slicer = (slicerEstimate != null && slicerEstimate > 0) ? slicerEstimate : null;
  final pace = (p >= minProgressForPace && printed > 0) ? printed / p : null;
  final double total;
  if (slicer != null && pace != null) {
    total = (1 - p) * slicer + p * pace;
  } else if (slicer != null) {
    total = slicer;
  } else if (pace != null) {
    total = pace;
  } else {
    return null;
  }
  return math.max((total * (1 - p)).round(), floor);
}

/// Smooths the nozzle Z for the layer counter: travel Z-hops (> 1 layer up, short-lived) are ignored;
/// a higher Z is accepted after it has persisted for [settle] (app opened mid-print, vase mode…).
class LayerZFilter {
  LayerZFilter(this.layerHeight, {this.settle = const Duration(seconds: 5)});

  final double layerHeight;
  final Duration settle;
  double? _z;
  DateTime? _highSince;

  double update(double z, DateTime now) {
    final cur = _z;
    if (cur == null || z <= cur + layerHeight * 1.5) {
      _highSince = null;
      return _z = z;
    }
    final since = _highSince ??= now;
    if (now.difference(since) >= settle) {
      _highSince = null;
      return _z = z;
    }
    return cur;
  }
}
