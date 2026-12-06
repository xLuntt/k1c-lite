import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moonraker_core/data/dto/machine/printer.dart';

import '../app/theme.dart';
import '../printers/printer_config.dart';
import '../printers/printer_providers.dart';
import '../printers/printer_session.dart';
import 'add_printer_page.dart';
import 'camera/camera_tile.dart';
import '../printers/printer_commands.dart';
import '../filament/filament_store.dart';
import 'control/control_page.dart';
import 'filament/filament_page.dart';
import 'filament/spool_widgets.dart';
import 'control/temperature_sheet.dart';
import '../files/gcode_files.dart';
import 'files/files_page.dart';
import 'files/gcode_thumbnail.dart';
import 'print/print_page.dart';
import 'printer_list_sheet.dart';
import 'k1c_icons.dart';
import 'empty_state.dart';
import '../print/printer_activity.dart';
import 'activity_colors.dart';

/// "Bancada": one printer's workbench (camera, current print, parameters, filament), opened from Dispositivos —
/// like the reference app's workbench.
class BancadaPage extends ConsumerWidget {
  const BancadaPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final printers = ref.watch(printersProvider);
    final selected = ref.watch(selectedPrinterProvider);

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 64,
        title: selected == null ? const Text('Bancada') : _PrinterHeader(selected),
        actions: [
          if (selected != null)
            IconButton(
              tooltip: 'Reconectar',
              visualDensity: VisualDensity.compact,
              icon: const Icon(Icons.refresh, size: 22, color: K1cColors.textSecondary),
              onPressed: reconnectAllPrinters,
            ),
        ],
      ),
      body: switch (printers) {
        AsyncData() when selected == null => NoPrintersAdded(onAdd: () => _openAdd(context)),
        AsyncData() => _PrinterBody(selected!),
        AsyncError(:final error) => Center(child: Text('Erro ao carregar impressoras: $error')),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }

  static void _openAdd(BuildContext context) =>
      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AddPrinterPage()));
}

class _PrinterHeader extends ConsumerWidget {
  const _PrinterHeader(this.printer);

  final PrinterConfig printer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activity = ref.watch(printerActivityProvider(printer));
    return InkWell(
      onTap: () => showPrinterListSheet(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Text(
                  printer.name,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
                ),
              ),
              const Icon(Icons.arrow_drop_down, size: 30),
            ],
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(color: activity.tone.dot, shape: BoxShape.circle),
              ),
              const SizedBox(width: 6),
              Text(activity.label, style: const TextStyle(fontSize: 14, color: K1cColors.textSecondary)),
            ],
          ),
        ],
      ),
    );
  }
}

class _PrinterBody extends ConsumerWidget {
  const _PrinterBody(this.config);

  final PrinterConfig config;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final snapshot = ref.watch(printerSnapshotProvider(config)).value ?? const PrinterSnapshot(PrinterLink.connecting);
    void openControl() => Navigator.of(context).push(MaterialPageRoute(builder: (_) => ControlPage(config: config)));

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        Card(
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              CameraTile(config: config, tileId: 'bancada'),
              _StatusSection(
                config: config,
                snapshot: snapshot,
                onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => PrintPage(config: config))),
              ),
              const Divider(indent: 16, endIndent: 16),
              TextButton.icon(
                onPressed: () =>
                    Navigator.of(context).push(MaterialPageRoute(builder: (_) => FilesPage(config: config))),
                icon: Icon(Icons.description_outlined, color: K1cColors.primary),
                label: const Text(
                  'Arquivos locais',
                  style: TextStyle(color: K1cColors.textPrimary, fontSize: 16, fontWeight: FontWeight.w600),
                ),
                style: TextButton.styleFrom(minimumSize: const Size.fromHeight(56)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _ParametersCard(
          printer: snapshot.printer,
          onAll: openControl,
          onHeater: (h) => showTemperatureSheet(context, config, h),
        ),
        const SizedBox(height: 16),
        _FilamentCard(config),
      ],
    );
  }
}

class _StatusSection extends ConsumerWidget {
  const _StatusSection({required this.config, required this.snapshot, required this.onTap});

  final PrinterConfig config;
  final PrinterSnapshot snapshot;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activity = ref.watch(printerActivityProvider(config));
    final printer = snapshot.printer;
    final job = ref.watch(printJobProvider(config));
    final active = printer != null && activity.active;
    final title = active ? job?.title ?? activity.label : activity.label;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (active && printer.currentFile?.name == printer.print.filename)
              GcodeThumbnail(config: config, file: printer.currentFile!, size: 84)
            else
              Container(
                width: 84,
                height: 84,
                decoration: BoxDecoration(color: K1cColors.cardHigh, borderRadius: BorderRadius.circular(8)),
                alignment: Alignment.center,
                child: const Icon(Icons.print_outlined, size: 44, color: K1cColors.textSecondary),
              ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 17)),
                  const SizedBox(height: 8),
                  if (active) ...[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: job?.phase == PrintPhase.preparing ? null : job?.progress ?? printer.printProgress,
                        minHeight: 6,
                        backgroundColor: K1cColors.cardHigh,
                        color: activity.tone.dot,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      [
                        activity.label,
                        '${((job?.progress ?? printer.printProgress) * 100).floor()}%',
                        if (job?.currentLayer != null) 'Camada ${job!.currentLayer}/${job.totalLayers ?? '--'}',
                        if (job?.remaining != null)
                          'Restam ${GcodeFiles.formatDuration(job!.remaining!.inSeconds.toDouble())}',
                      ].join(' · '),
                      style: const TextStyle(color: K1cColors.textSecondary),
                    ),
                  ] else
                    Text(activity.description, style: const TextStyle(color: K1cColors.textSecondary, height: 1.4)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// "Filamento" card (G15 A): spool in use, remaining, live use during a print → FilamentPage.
class _FilamentCard extends ConsumerWidget {
  const _FilamentCard(this.config);

  final PrinterConfig config;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(filamentSyncProvider(config));
    final spool = ref.watch(filamentProvider).value?.activeFor(config);
    final usedNow = liveUsedGrams(ref, config, spool);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => FilamentPage(config: config))),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 8, 10),
          child: Row(
            children: [
              if (spool != null)
                SpoolImage(spool: spool, size: 64)
              else
                const SizedBox(
                  width: 64,
                  height: 64,
                  child: Icon(Icons.album_outlined, size: 40, color: K1cColors.textSecondary),
                ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Filamento', style: TextStyle(fontSize: 17)),
                    const SizedBox(height: 4),
                    Text(
                      spool == null
                          ? 'Adicionar filamento'
                          : '${spoolTitle(spool)} · ${grams(usedNow == null ? spool.remainingG : spool.projectedRemaining(usedNow))}'
                                ' (${(spool.fraction * 100).round()}%)',
                      style: TextStyle(color: spool == null ? K1cColors.primary : K1cColors.textSecondary),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: K1cColors.textSecondary),
            ],
          ),
        ),
      ),
    );
  }
}

class _ParametersCard extends StatelessWidget {
  const _ParametersCard({required this.printer, required this.onAll, required this.onHeater});

  final Printer? printer;
  final VoidCallback onAll;
  final void Function(Heater) onHeater;

  @override
  Widget build(BuildContext context) {
    final p = printer;
    final chamber = p?.temperatureSensors['chassis']?.temperature;
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 8, 20),
        child: Column(
          children: [
            Row(
              children: [
                const Expanded(child: Text('Parâmetros de impressão', style: TextStyle(fontSize: 17))),
                TextButton(
                  onPressed: onAll,
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Tudo', style: TextStyle(color: K1cColors.textPrimary, fontSize: 15)),
                      Icon(Icons.chevron_right, color: K1cColors.textPrimary),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            IntrinsicHeight(
              child: Row(
                children: [
                  _Temp(
                    icon: K1cIcons.nozzle,
                    current: p?.extruder?.temperature,
                    target: p?.extruder?.target,
                    onTap: p == null ? null : () => onHeater(Heater.nozzle),
                  ),
                  const VerticalDivider(),
                  _Temp(
                    icon: K1cIcons.bed,
                    current: p?.heaterBed?.temperature,
                    target: p?.heaterBed?.target,
                    onTap: p == null ? null : () => onHeater(Heater.bed),
                  ),
                  const VerticalDivider(),
                  _Temp(icon: K1cIcons.chamber, current: chamber), // sensor only, not tappable (G3)
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Temp extends StatelessWidget {
  const _Temp({required this.icon, required this.current, this.target, this.onTap});

  final IconData icon;
  final double? current;
  final double? target;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final cur = current == null ? '--' : '${current!.round()}℃';
    final hasTargetSlot = target != null || onTap != null;
    final tgt = (target == null || target == 0) ? '--' : '${target!.round()}℃';
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Column(
            children: [
              Icon(icon, size: 26, color: K1cColors.textSecondary),
              const SizedBox(height: 10),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: cur,
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                    ),
                    if (hasTargetSlot)
                      TextSpan(
                        text: '/$tgt',
                        style: const TextStyle(color: K1cColors.textSecondary),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
