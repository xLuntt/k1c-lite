import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moonraker_core/data/dto/machine/printer.dart';

import '../../app/theme.dart';
import '../../files/gcode_files.dart';
import '../../print/print_job.dart';
import '../../print/printer_activity.dart';
import '../../printers/printer_commands.dart';
import '../../printers/printer_config.dart';
import '../../printers/printer_providers.dart';
import '../camera/camera_tile.dart';
import '../control/control_page.dart';
import '../control/speed_sheet.dart';
import '../control/temperature_sheet.dart';
import '../files/files_page.dart';
import '../files/gcode_thumbnail.dart';
import '../printer_command.dart';

/// After starting a print: back to the Bancada, then onto the Impressão page.
void openPrintPageFromRoot(BuildContext context, PrinterConfig config) {
  final nav = Navigator.of(context);
  nav.popUntil((r) => r.isFirst);
  nav.push(MaterialPageRoute(builder: (_) => PrintPage(config: config)));
}

/// "Impressão": the running job (reference: device_detail_printing_widget).
class PrintPage extends ConsumerStatefulWidget {
  const PrintPage({super.key, required this.config});

  final PrinterConfig config;

  @override
  ConsumerState<PrintPage> createState() => _PrintPageState();
}

class _PrintPageState extends ConsumerState<PrintPage> {
  /// Command sent and waiting for the printer to leave the phase it was sent from (PAUSE moves the head, takes
  /// seconds); cleared on its outcome (ticket v2/33).
  String? _pending;
  Timer? _clock;

  @override
  void initState() {
    super.initState();
    // Remaining/ETA move with time even between status updates.
    _clock = Timer.periodic(const Duration(seconds: 30), (_) => setState(() {}));
  }

  @override
  void dispose() {
    _clock?.cancel();
    super.dispose();
  }

  Future<void> _send(String label, String script, PrintPhase from) async {
    setState(() => _pending = label);
    await sendPrinterCommand(context, widget.config, script, confirmedWhen: ConfirmWhen.leftPhase(from));
    if (mounted) setState(() => _pending = null);
  }

  Future<void> _confirmCancel(PrintPhase from) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        backgroundColor: K1cColors.surface,
        title: const Text('Cancelar impressão?'),
        content: const Text('A impressão para de vez; não dá para continuar depois.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Voltar')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: K1cColors.error, foregroundColor: Colors.white),
            onPressed: () => Navigator.pop(c, true),
            child: const Text('Cancelar impressão'),
          ),
        ],
      ),
    );
    if (ok == true) await _send('cancel', PrinterCommands.cancel, from);
  }

  @override
  Widget build(BuildContext context) {
    final printer = ref.watch(printerSnapshotProvider(widget.config)).value?.printer;
    final job = ref.watch(printJobProvider(widget.config));
    final activity = ref.watch(printerActivityProvider(widget.config));

    return Scaffold(
      appBar: AppBar(title: const Text('Impressão')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        children: [
          Card(
            margin: EdgeInsets.zero,
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                CameraTile(config: widget.config, tileId: 'print'),
                if (printer == null || job == null)
                  const Padding(padding: EdgeInsets.all(32), child: Text('Conectando à impressora…'))
                else if (!job.shown)
                  _Idle(config: widget.config)
                else
                  _JobCard(config: widget.config, printer: printer, job: job),
              ],
            ),
          ),
          if (printer != null) ...[
            const SizedBox(height: 16),
            _LiveParams(
              printer: printer,
              onTap: () =>
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => ControlPage(config: widget.config))),
              onSpeed: () => showSpeedSheet(context, widget.config),
              onHeater: (h) => showTemperatureSheet(context, widget.config, h),
            ),
          ],
        ],
      ),
      bottomNavigationBar: job == null || !activity.active ? null : _controls(job, activity),
    );
  }

  /// Shown for every active print; during Creality's start sequence and while cancelling the buttons stay disabled
  /// ([PrinterActivity.canPause] / [PrinterActivity.canCancel], ticket v2/30 Q6).
  Widget _controls(PrintJob job, PrinterActivity activity) {
    Widget spinner(Color c) =>
        SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: c));
    final busy = _pending != null;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
        child: Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 50,
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: K1cColors.error,
                    side: const BorderSide(color: K1cColors.error),
                  ),
                  onPressed: busy || !activity.canCancel ? null : () => _confirmCancel(job.phase),
                  icon: _pending == 'cancel' ? spinner(K1cColors.error) : const Icon(Icons.stop),
                  label: const Text('Cancelar'),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: SizedBox(
                height: 50,
                child: activity.canResume
                    ? FilledButton.icon(
                        onPressed: busy ? null : () => _send('resume', PrinterCommands.resume, job.phase),
                        icon: _pending == 'resume' ? spinner(Colors.black) : const Icon(Icons.play_arrow),
                        label: const Text('Retomar'),
                      )
                    : FilledButton.icon(
                        onPressed: busy || !activity.canPause
                            ? null
                            : () => _send('pause', PrinterCommands.pause, job.phase),
                        icon: _pending == 'pause' ? spinner(Colors.black) : const Icon(Icons.pause),
                        label: const Text('Pausar'),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _JobCard extends StatelessWidget {
  const _JobCard({required this.config, required this.printer, required this.job});

  final PrinterConfig config;
  final Printer printer;
  final PrintJob job;

  Color get _phaseColor => switch (job.phase) {
    PrintPhase.printing || PrintPhase.preparing || PrintPhase.complete => K1cColors.primary,
    PrintPhase.paused || PrintPhase.cancelling => K1cColors.warning,
    PrintPhase.error || PrintPhase.cancelled => K1cColors.error,
    PrintPhase.idle => K1cColors.textSecondary,
  };

  @override
  Widget build(BuildContext context) {
    final file = printer.currentFile;
    final pct = (job.progress * 100).floor();
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (file != null && file.name == job.filename)
                GcodeThumbnail(config: config, file: file, size: 84)
              else
                Container(
                  width: 84,
                  height: 84,
                  decoration: BoxDecoration(color: K1cColors.cardHigh, borderRadius: BorderRadius.circular(8)),
                  child: const Icon(Icons.print_outlined, size: 40, color: K1cColors.textSecondary),
                ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(job.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 16)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Container(
                          width: 9,
                          height: 9,
                          decoration: BoxDecoration(color: _phaseColor, shape: BoxShape.circle),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          job.phase.label,
                          style: TextStyle(color: _phaseColor, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                    if (job.message.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(job.message, style: const TextStyle(color: K1cColors.textSecondary, fontSize: 13)),
                    ],
                  ],
                ),
              ),
              Text('$pct%', style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w700)),
            ],
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: job.phase == PrintPhase.preparing ? null : job.progress,
              minHeight: 8,
              backgroundColor: K1cColors.cardHigh,
              color: _phaseColor,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _Stat(
                'Camada',
                job.currentLayer == null
                    ? '--/${job.totalLayers ?? '--'}'
                    : '${job.currentLayer}/${job.totalLayers ?? '--'}',
              ),
              _Stat('Decorrido', GcodeFiles.formatDuration(job.elapsed.inSeconds.toDouble())),
              _Stat(
                'Restante',
                job.remaining == null ? '--' : GcodeFiles.formatDuration(job.remaining!.inSeconds.toDouble()),
              ),
              _Stat('Término', job.eta == null ? '--' : _clock(job.eta!)),
            ],
          ),
        ],
      ),
    );
  }

  static String _clock(DateTime t) {
    final now = DateTime.now();
    final hm = '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';
    final sameDay = t.year == now.year && t.month == now.month && t.day == now.day;
    return sameDay
        ? hm
        : '$hm (+${DateTime(t.year, t.month, t.day).difference(DateTime(now.year, now.month, now.day)).inDays}d)';
  }
}

class _Stat extends StatelessWidget {
  const _Stat(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Expanded(
    child: Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: K1cColors.textSecondary, fontSize: 12)),
      ],
    ),
  );
}

class _Idle extends StatelessWidget {
  const _Idle({required this.config});

  final PrinterConfig config;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(20),
    child: Column(
      children: [
        const Text('Nenhuma impressão em andamento', style: TextStyle(color: K1cColors.textSecondary)),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: () =>
              Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => FilesPage(config: config))),
          icon: const Icon(Icons.description_outlined),
          label: const Text('Escolher arquivo'),
        ),
      ],
    ),
  );
}

/// Temperatures + speed while printing; tap opens Controle for adjustments.
class _LiveParams extends StatelessWidget {
  const _LiveParams({required this.printer, required this.onTap, required this.onSpeed, required this.onHeater});

  final Printer printer;
  final VoidCallback onTap;
  final VoidCallback onSpeed;
  final void Function(Heater) onHeater;

  Widget _heater(Heater h, String label, String value) => Expanded(
    child: InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () => onHeater(h),
      child: Column(
        children: [
          Icon(h.icon, size: 20, color: K1cColors.textSecondary),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(color: K1cColors.textSecondary, fontSize: 12)),
        ],
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    String t(double? cur, double? tgt) => '${cur?.round() ?? '--'}/${(tgt == null || tgt == 0) ? '--' : tgt.round()}℃';
    return Card(
      margin: EdgeInsets.zero,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 8, 16),
          child: Column(
            children: [
              const Row(
                children: [
                  Expanded(child: Text('Parâmetros', style: TextStyle(fontSize: 16))),
                  Text('Ajustar', style: TextStyle(color: K1cColors.textSecondary)),
                  Icon(Icons.chevron_right, color: K1cColors.textSecondary),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _heater(Heater.nozzle, 'Bico', t(printer.extruder?.temperature, printer.extruder?.target)),
                  _heater(Heater.bed, 'Mesa', t(printer.heaterBed?.temperature, printer.heaterBed?.target)),
                  Expanded(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(8),
                      onTap: onSpeed,
                      child: Row(children: [_Stat('Velocidade', '${(printer.gCodeMove.speedFactor * 100).round()}%')]),
                    ),
                  ),
                  _Stat(
                    'Z',
                    printer.gCodeMove.gcodePosition.length > 2
                        ? printer.gCodeMove.gcodePosition[2].toStringAsFixed(2)
                        : '--',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
