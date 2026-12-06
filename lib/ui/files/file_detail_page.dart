import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moonraker_core/data/dto/files/gcode_file.dart';

import '../../app/theme.dart';
import '../../filament/filament_store.dart';
import '../../filament/money.dart';
import '../../files/gcode_files.dart';
import '../../printers/printer_config.dart';
import '../../printers/printer_providers.dart';
import 'file_actions.dart';
import 'files_page.dart' show formatFileDate;
import '../print/print_page.dart';
import 'gcode_thumbnail.dart';

/// One gcode: preview, slicer data and the "Imprimir" button.
class FileDetailPage extends ConsumerWidget {
  const FileDetailPage({super.key, required this.config, required this.file, required this.existingNames});

  final PrinterConfig config;
  final GCodeFile file;
  final List<String> existingNames;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activity = ref.watch(printerActivityProvider(config));
    final canPrint = activity.canStartPrint;
    final actions = FileActions(context, ref, config);
    // Cost (ticket v2/12): slicer weight × price/kg of the spool in use.
    final spool = ref.watch(filamentProvider).value?.activeFor(config);
    final cost = spool?.costOf(file.filamentWeightTotal);

    final rows = <(String, String)>[
      ('Tempo estimado', GcodeFiles.formatDuration(file.estimatedTime)),
      if (file.filamentType != null || file.filamentWeightTotal != null)
        (
          'Filamento',
          [
            if (file.filamentType != null) file.filamentType!,
            if (file.filamentWeightTotal != null) '${file.filamentWeightTotal!.toStringAsFixed(1)} g',
            if (file.filamentTotal != null) '${(file.filamentTotal! / 1000).toStringAsFixed(2)} m',
          ].join(' · '),
        ),
      if (file.filamentWeightTotal != null) ('Custo estimado', cost == null ? '—' : '≈ ${Money.format(cost)}'),
      if (file.layerHeight != null) ('Altura de camada', '${file.layerHeight} mm'),
      if (file.layerCount != null) ('Camadas', '${file.layerCount}'),
      if (file.objectHeight != null) ('Altura do modelo', '${file.objectHeight} mm'),
      if (file.firstLayerTempExtruder != null) ('Bico (1ª camada)', '${file.firstLayerTempExtruder!.round()}℃'),
      if (file.firstLayerTempBed != null) ('Mesa (1ª camada)', '${file.firstLayerTempBed!.round()}℃'),
      if (file.nozzleDiameter.isNotEmpty) ('Bico', '${file.nozzleDiameter.first} mm'),
      ('Tamanho', GcodeFiles.formatSize(file.size)),
      ('Modificado', formatFileDate(file.modified)),
      if (file.lastPrintDate != null) ('Última impressão', formatFileDate(file.printStartTime!)),
      if (file.slicer != null) ('Fatiador', '${file.slicer} ${file.slicerVersion ?? ''}'.trim()),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalhes do arquivo'),
        actions: [
          PopupMenuButton<String>(
            color: K1cColors.surface,
            onSelected: (v) async {
              final ok = v == 'rename' ? await actions.rename(file, existingNames) : await actions.delete(file);
              if (ok && context.mounted) Navigator.of(context).pop();
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'rename', child: Text('Renomear')),
              PopupMenuItem(
                value: 'delete',
                child: Text('Excluir', style: TextStyle(color: K1cColors.error)),
              ),
            ],
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Center(
            child: GcodeThumbnail(config: config, file: file, size: 240),
          ),
          const SizedBox(height: 16),
          Text(
            file.name,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 16),
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Column(
                children: [
                  for (final (label, value) in rows)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 7),
                      child: Row(
                        children: [
                          Text(label, style: const TextStyle(color: K1cColors.textSecondary)),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Text(
                              value,
                              textAlign: TextAlign.right,
                              style: label == 'Custo estimado' && cost != null
                                  ? const TextStyle(color: K1cColors.money, fontWeight: FontWeight.w600)
                                  : null,
                            ),
                          ),
                        ],
                      ),
                    ),
                  if (file.filamentWeightTotal != null && cost == null)
                    const Padding(
                      padding: EdgeInsets.only(bottom: 6),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          'Defina o preço do carretel em uso',
                          style: TextStyle(color: K1cColors.textSecondary, fontSize: 12),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (activity.whyNoStart case final why?)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(why, style: const TextStyle(color: K1cColors.warning)),
                ),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: FilledButton.icon(
                  onPressed: canPrint
                      ? () async {
                          if (await actions.print(file) && context.mounted) {
                            openPrintPageFromRoot(context, config);
                          }
                        }
                      : null,
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Imprimir', style: TextStyle(fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
