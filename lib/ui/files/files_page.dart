import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moonraker_core/data/dto/files/gcode_file.dart';

import '../../app/theme.dart';
import '../../files/gcode_files.dart';
import '../../printers/printer_config.dart';
import '../../printers/printer_providers.dart';
import 'file_actions.dart';
import 'file_detail_page.dart';
import '../print/print_page.dart';
import '../empty_state.dart';
import '../k1c_icons.dart';
import 'gcode_thumbnail.dart';

/// "Arquivos locais": the gcodes stored on the printer (reference: device_local_file_list_page).
class FilesPage extends ConsumerStatefulWidget {
  const FilesPage({super.key, required this.config});

  final PrinterConfig config;

  @override
  ConsumerState<FilesPage> createState() => _FilesPageState();
}

class _FilesPageState extends ConsumerState<FilesPage> {
  FileSort _sort = FileSort.newest;

  @override
  Widget build(BuildContext context) {
    final files = ref.watch(gcodeFilesProvider(widget.config));
    final busy = ref.watch(printerActivityProvider(widget.config)).whyNoStart;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Arquivos locais'),
        actions: [
          PopupMenuButton<FileSort>(
            tooltip: 'Ordenar',
            icon: const Icon(Icons.sort),
            initialValue: _sort,
            color: K1cColors.surface,
            onSelected: (s) => setState(() => _sort = s),
            itemBuilder: (_) => [for (final s in FileSort.values) PopupMenuItem(value: s, child: Text(s.label))],
          ),
        ],
      ),
      body: RefreshIndicator(
        color: K1cColors.primary,
        onRefresh: () => ref.refresh(gcodeFilesProvider(widget.config).future),
        child: switch (files) {
          AsyncData(:final value) when value.isEmpty => const _Empty(),
          AsyncData(:final value) => _list(_sort.apply(value), busy),
          AsyncError(:final error) when !files.isLoading => _Error(
            error: error,
            onRetry: () => ref.invalidate(gcodeFilesProvider(widget.config)),
          ),
          _ when files.hasValue => _list(_sort.apply(files.value!), busy),
          _ => Center(child: CircularProgressIndicator(color: K1cColors.primary)),
        },
      ),
    );
  }

  /// [busy]: why a print cannot start now, shown above the list.
  Widget _list(List<GCodeFile> files, String? busy) {
    final names = files.map((f) => f.name).toList();
    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      itemCount: files.length + (busy != null ? 1 : 0),
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, i) {
        if (busy != null && i == 0) return _BusyBanner(busy);
        final file = files[busy != null ? i - 1 : i];
        return _FileTile(
          config: widget.config,
          file: file,
          onOpen: () => Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => FileDetailPage(config: widget.config, file: file, existingNames: names),
            ),
          ),
          onMore: () => _showActions(file, names),
        );
      },
    );
  }

  Future<void> _showActions(GCodeFile file, List<String> names) async {
    final actions = FileActions(context, ref, widget.config);
    final choice = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: K1cColors.surface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(14))),
      builder: (c) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
              child: Text(
                file.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            ListTile(
              enabled: actions.canPrint,
              leading: Icon(Icons.play_arrow, color: K1cColors.primary),
              title: const Text('Imprimir'),
              onTap: () => Navigator.pop(c, 'print'),
            ),
            ListTile(
              leading: const Icon(Icons.edit_outlined),
              title: const Text('Renomear'),
              onTap: () => Navigator.pop(c, 'rename'),
            ),
            ListTile(
              leading: const Icon(Icons.delete_outline, color: K1cColors.error),
              title: const Text('Excluir', style: TextStyle(color: K1cColors.error)),
              onTap: () => Navigator.pop(c, 'delete'),
            ),
          ],
        ),
      ),
    );
    if (!mounted) return;
    switch (choice) {
      case 'print':
        if (await actions.print(file) && mounted) openPrintPageFromRoot(context, widget.config);
      case 'rename':
        await actions.rename(file, names);
      case 'delete':
        await actions.delete(file);
    }
  }
}

class _FileTile extends StatelessWidget {
  const _FileTile({required this.config, required this.file, required this.onOpen, required this.onMore});

  final PrinterConfig config;
  final GCodeFile file;
  final VoidCallback onOpen;
  final VoidCallback onMore;

  @override
  Widget build(BuildContext context) {
    const secondary = TextStyle(color: K1cColors.textSecondary, fontSize: 13);
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onOpen,
        onLongPress: onMore,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(10, 10, 0, 10),
          child: Row(
            children: [
              GcodeThumbnail(config: config, file: file, size: 76),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(file.name, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 15)),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 12,
                      runSpacing: 2,
                      children: [
                        _Meta(Icons.schedule, GcodeFiles.formatDuration(file.estimatedTime)),
                        if (file.filamentWeightTotal != null)
                          _Meta(Icons.scale_outlined, '${file.filamentWeightTotal!.toStringAsFixed(1)} g'),
                        if (file.layerHeight != null) _Meta(Icons.layers_outlined, '${file.layerHeight} mm'),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text('${formatFileDate(file.modified)} · ${GcodeFiles.formatSize(file.size)}', style: secondary),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Mais',
                icon: const Icon(Icons.more_vert, color: K1cColors.textSecondary),
                onPressed: onMore,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  const _Meta(this.icon, this.text);

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, size: 14, color: K1cColors.textSecondary),
      const SizedBox(width: 3),
      Text(text, style: const TextStyle(color: K1cColors.textSecondary, fontSize: 13)),
    ],
  );
}

class _BusyBanner extends StatelessWidget {
  const _BusyBanner(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(color: K1cColors.warning.withValues(alpha: .15), borderRadius: BorderRadius.circular(8)),
    child: Row(
      children: [
        const Icon(Icons.info_outline, color: K1cColors.warning, size: 20),
        const SizedBox(width: 8),
        Expanded(
          child: Text(text, style: const TextStyle(color: K1cColors.warning)),
        ),
      ],
    ),
  );
}

class _Empty extends StatelessWidget {
  const _Empty();

  @override
  Widget build(BuildContext context) => ListView(
    physics: const AlwaysScrollableScrollPhysics(),
    children: const [
      SizedBox(height: 120),
      EmptyState(icon: K1cIcons.noFiles, text: 'Nenhum arquivo na impressora'),
    ],
  );
}

class _Error extends StatelessWidget {
  const _Error({required this.error, required this.onRetry});

  final Object error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => ListView(
    physics: const AlwaysScrollableScrollPhysics(),
    children: [
      const SizedBox(height: 160),
      const Center(child: Text('Não foi possível listar os arquivos', style: TextStyle(fontSize: 16))),
      const SizedBox(height: 6),
      Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            '$error',
            textAlign: TextAlign.center,
            style: const TextStyle(color: K1cColors.textSecondary),
          ),
        ),
      ),
      const SizedBox(height: 8),
      Center(
        child: TextButton.icon(
          onPressed: onRetry,
          icon: const Icon(Icons.refresh),
          label: const Text('Tentar de novo'),
        ),
      ),
    ],
  );
}

/// dd/mm/aaaa hh:mm from a Moonraker epoch (seconds).
String formatFileDate(double epochSeconds) {
  final d = DateTime.fromMillisecondsSinceEpoch((epochSeconds * 1000).round());
  String two(int v) => v.toString().padLeft(2, '0');
  return '${two(d.day)}/${two(d.month)}/${d.year} ${two(d.hour)}:${two(d.minute)}';
}
