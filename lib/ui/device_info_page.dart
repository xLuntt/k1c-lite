import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app/theme.dart';
import '../printers/device_info.dart';
import '../printers/printer_config.dart';
import '../printers/printer_providers.dart';
import '../printers/printer_session.dart';
import 'add_printer_page.dart';
import 'activity_colors.dart';

/// "Informações do dispositivo" (ticket v2/03): printer image, everything the printer reports, edit/remove.
class DeviceInfoPage extends ConsumerWidget {
  const DeviceInfoPage({super.key, required this.printer});

  final PrinterConfig printer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Follow edits made on the AddPrinterPage (same id, new host/name).
    final current =
        (ref.watch(printersProvider).value ?? const []).where((p) => p.id == printer.id).firstOrNull ?? printer;
    final info = ref.watch(printerInfoProvider(current));
    final snapshot = ref.watch(printerSnapshotProvider(current)).value ?? const PrinterSnapshot(PrinterLink.connecting);
    final creality = ref.watch(crealityStatusProvider(current)).value;
    final activity = ref.watch(printerActivityProvider(current));
    final online = activity.reachable;

    final sections = DeviceInfo.sections(
      config: current,
      raw: info.value ?? const DeviceInfoRaw(),
      printer: snapshot.printer,
      creality: creality,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Informações do dispositivo')),
      body: RefreshIndicator(
        color: K1cColors.primary,
        onRefresh: () => ref.refresh(printerInfoProvider(current).future),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            Center(
              child: Container(
                width: 200,
                height: 220,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: K1cColors.photoBackdrop, borderRadius: BorderRadius.circular(12)),
                child: Opacity(
                  opacity: online ? 1 : .55,
                  child: Image.asset('assets/design/k1c_modelo.png', fit: BoxFit.contain),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: Text(current.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
            ),
            const SizedBox(height: 6),
            Center(
              child: Text(activity.label, style: TextStyle(color: activity.tone.dot)),
            ),
            if (info.isLoading && !info.hasValue)
              Padding(
                padding: EdgeInsets.all(16),
                child: Center(child: CircularProgressIndicator(color: K1cColors.primary)),
              ),
            if (info.hasError || (!online && !info.isLoading))
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Center(
                  child: TextButton.icon(
                    onPressed: () => ref.invalidate(printerInfoProvider(current)),
                    icon: const Icon(Icons.refresh),
                    label: const Text('Impressora não respondeu — tentar de novo'),
                  ),
                ),
              ),
            for (final section in sections) ...[
              const SizedBox(height: 20),
              _SectionTitle(section.title),
              _Group(
                children: [
                  for (final (label, value) in section.rows)
                    _InfoRow(
                      label,
                      value,
                      onTap: label == heightLabel ? () => _editHeight(context, ref, current) : null,
                    ),
                ],
              ),
            ],
            const SizedBox(height: 20),
            _Group(
              children: [
                ListTile(
                  leading: Icon(Icons.edit_outlined, color: K1cColors.primary),
                  title: const Text('Editar nome / IP'),
                  onTap: () =>
                      Navigator.of(context).push(MaterialPageRoute(builder: (_) => AddPrinterPage(editing: current))),
                ),
                ListTile(
                  leading: const Icon(Icons.delete_outline, color: K1cColors.error),
                  title: const Text('Remover impressora', style: TextStyle(color: K1cColors.error)),
                  onTap: () => _remove(context, ref, current),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Manual usable Z height (ticket v2/07); empty = automatic.
  Future<void> _editHeight(BuildContext context, WidgetRef ref, PrinterConfig p) async {
    final ctrl = TextEditingController(text: p.zHeightOverride?.round().toString() ?? '');
    final result = await showDialog<(bool, double?)>(
      context: context,
      builder: (c) => AlertDialog(
        backgroundColor: K1cColors.surface,
        title: const Text('Altura útil (Z)'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Automática: limite do eixo Z do Klipper arredondado para baixo (10 mm). '
              'O movimento manual da mesa para 5 mm antes do bico e 5 mm antes do fundo.',
              style: TextStyle(color: K1cColors.textSecondary),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: ctrl,
              autofocus: true,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(4)],
              decoration: const InputDecoration(suffixText: 'mm', hintText: 'vazio = automática'),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, (true, null)), child: const Text('Automática')),
          TextButton(onPressed: () => Navigator.pop(c), child: const Text('Cancelar')),
          FilledButton(
            onPressed: () {
              final v = double.tryParse(ctrl.text.trim());
              Navigator.pop(c, (true, (v == null || v < 20) ? null : v));
            },
            child: const Text('Salvar'),
          ),
        ],
      ),
    );
    ctrl.dispose();
    if (result == null || !result.$1) return;
    await ref.read(printersProvider.notifier).updatePrinter(p.withZHeight(result.$2));
  }

  Future<void> _remove(BuildContext context, WidgetRef ref, PrinterConfig p) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        backgroundColor: K1cColors.surface,
        title: const Text('Remover impressora?'),
        content: Text('"${p.name}" será removida do app. Nada é apagado na impressora.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Cancelar')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: K1cColors.error, foregroundColor: Colors.white),
            onPressed: () => Navigator.pop(c, true),
            child: const Text('Remover'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await ref.read(printersProvider.notifier).remove(p.id);
    if (context.mounted) Navigator.of(context).popUntil((r) => r.isFirst);
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow(this.label, this.value, {this.onTap});

  final String label;
  final String value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    // Long press copies (IP, MAC…).
    onLongPress: () {
      Clipboard.setData(ClipboardData(text: value));
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$label copiado')));
    },
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: K1cColors.textSecondary)),
          const SizedBox(width: 16),
          Expanded(child: Text(value, textAlign: TextAlign.right)),
          if (onTap != null) ...[
            const SizedBox(width: 6),
            Icon(Icons.edit_outlined, size: 18, color: K1cColors.primary),
          ],
        ],
      ),
    ),
  );
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
    child: Text(text, style: const TextStyle(color: K1cColors.textSecondary, fontSize: 13)),
  );
}

class _Group extends StatelessWidget {
  const _Group({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Card(
    margin: EdgeInsets.zero,
    clipBehavior: Clip.antiAlias,
    child: Column(
      children: [
        for (var i = 0; i < children.length; i++) ...[
          if (i > 0) const Divider(height: 1, indent: 16, endIndent: 16),
          children[i],
        ],
      ],
    ),
  );
}
