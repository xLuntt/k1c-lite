import '../filament/filament.dart';
import '../files/gcode_files.dart';
import '../print/print_job.dart';
import '../print/printer_activity.dart';

/// One poll of a printer, reduced to what the print notifications need (ticket v2/14). Pure, no Flutter.
class WatchSample {
  const WatchSample({
    required this.phase,
    required this.filename,
    required this.printDuration,
    required this.progress,
    required this.filamentUsedMm,
    this.remainingSeconds,
    this.gramsPerMm,
    this.message = '',
    this.lastJobStatus,
  });

  /// A live print, from the same [PrintJob] the Impressão screen shows (ticket v2/31): same phase, progress and
  /// remaining time on both transports.
  WatchSample.of(PrintJob job, {required this.filamentUsedMm, this.gramsPerMm})
    : phase = job.phase,
      filename = job.filename,
      printDuration = job.elapsed.inSeconds.toDouble(),
      progress = job.progress,
      remainingSeconds = job.remaining?.inSeconds,
      message = job.message,
      lastJobStatus = null;

  /// A print that stopped, told by Moonraker history's latest [job] (the printer never reports "complete", ADR 0006):
  /// its file, time, filament and status; [phase] and [message] are the printer's now.
  WatchSample.ended(Map<String, dynamic> job, {required this.phase, this.gramsPerMm, this.message = ''})
    : filename = job['filename'] as String? ?? '',
      printDuration = (job['print_duration'] as num?)?.toDouble() ?? 0,
      progress = 1,
      filamentUsedMm = (job['filament_used'] as num?)?.toDouble() ?? 0,
      remainingSeconds = null,
      lastJobStatus = job['status'] as String?;

  /// Moonraker history status of the latest job (completed, cancelled, error, klippy_shutdown, in_progress…),
  /// fetched only when the printer is not printing; then filename/time/filament describe that job.
  final String? lastJobStatus;

  /// From [PrinterActivity.fromValues] (Klipper print_stats + the :9999 state, ticket v2/30).
  final PrintPhase phase;
  final String filename;
  final double printDuration;

  /// 0..1, [PrintJob.progress] (gcode bytes inside the slicer's start/end bytes, else the sdcard's).
  final double progress;
  final double filamentUsedMm;
  final int? remainingSeconds;

  /// Slicer weight ÷ length of this file, when the metadata has both.
  final double? gramsPerMm;
  final String message;
}

sealed class PrintNotice {
  const PrintNotice(this.filename);

  final String filename;
}

/// Ongoing "Imprimindo 45% · restam 32 min" with a progress bar.
class OngoingNotice extends PrintNotice {
  const OngoingNotice(super.filename, this.text, this.percent);

  final String text;
  final int percent;
}

class CompletedNotice extends PrintNotice {
  const CompletedNotice(super.filename, this.body);

  final String body;
}

class FailedNotice extends PrintNotice {
  const FailedNotice(super.filename, this.body);

  final String body;
}

/// No print (anymore): remove the ongoing notification, no alert.
class EndNotice extends PrintNotice {
  const EndNotice(super.filename);
}

/// Per printer: turns successive samples into notices. Alerts only for a file it saw Klipper print: being active is not
/// enough since Creality's start sequence counts as active before Klipper has a job (ticket v2/30), and if it is
/// aborted the latest history job is the previous print.
class PrintWatch {
  PrintWatch({this.isActive = false});

  /// A print is running (or was, at the last successful poll).
  bool isActive;

  /// The file Klipper was printing during this active run; null until a sample names one.
  String? _printed;

  /// Null sample = printer unreachable this time: nothing changes.
  PrintNotice? next(WatchSample? s) {
    if (s == null) return null;
    final was = isActive;
    if (s.phase.isActive) {
      isActive = true;
      if (s.filename.isNotEmpty) _printed = s.filename;
      return _ongoing(s);
    }
    // History still shows the job running (Moonraker finishes it a moment later): decide on the next poll.
    if (was && s.lastJobStatus == 'in_progress') return null;
    isActive = false;
    final printed = _printed;
    _printed = null;
    if (!was || printed == null || (s.filename.isNotEmpty && s.filename != printed)) return EndNotice(s.filename);
    final job = s.lastJobStatus;
    if ((s.phase == PrintPhase.complete || job == 'completed')) {
      return CompletedNotice(s.filename, _completedBody(s));
    }
    if ((s.phase == PrintPhase.error || job == 'error' || (job?.startsWith('klippy_') ?? false))) {
      return FailedNotice(s.filename, s.message.isEmpty ? 'A impressora parou com erro' : s.message);
    }
    return EndNotice(s.filename);
  }

  OngoingNotice _ongoing(WatchSample s) {
    final pct = (s.progress.clamp(0.0, 1.0) * 100).floor();
    final text = switch (s.phase) {
      PrintPhase.paused => 'Pausada · $pct%',
      PrintPhase.cancelling => 'Cancelando…',
      PrintPhase.preparing => 'Preparando…',
      _ =>
        s.remainingSeconds == null
            ? 'Imprimindo $pct%'
            : 'Imprimindo $pct% · restam ${formatSpan(s.remainingSeconds!)}',
    };
    return OngoingNotice(s.filename, text, pct);
  }

  String _completedBody(WatchSample s) {
    final grams = s.gramsPerMm != null ? s.filamentUsedMm * s.gramsPerMm! : FilamentType.pla.grams(s.filamentUsedMm);
    return 'Tempo ${formatSpan(s.printDuration.round())} · ${grams.toStringAsFixed(1)} g de filamento';
  }
}

String formatSpan(int seconds) {
  final d = Duration(seconds: seconds);
  final h = d.inHours, m = d.inMinutes.remainder(60);
  return h > 0 ? '${h}h ${m}min' : '$m min';
}

/// "folder/Benchy_PLA.gcode" → "Benchy_PLA".
String displayFile(String path) {
  final name = GcodeFiles.baseName(path);
  return name.toLowerCase().endsWith('.gcode') ? name.substring(0, name.length - 6) : name;
}
