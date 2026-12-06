import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app/theme.dart';
import '../printers/printer_config.dart';
import '../printers/printer_providers.dart';
import 'add_printer_page.dart';
import 'activity_colors.dart';

/// Quick printer switch from the Bancada title (the ▾ next to the name): pick another printer or add one.
void showPrinterListSheet(BuildContext context) {
  showModalBottomSheet<void>(
    context: context,
    backgroundColor: K1cColors.surface,
    showDragHandle: true,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
    builder: (_) => const _PrinterListSheet(),
  );
}

class _PrinterListSheet extends ConsumerWidget {
  const _PrinterListSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final printers = ref.watch(printersProvider).value ?? const [];
    final selected = ref.watch(selectedPrinterProvider);
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Padding(
            padding: EdgeInsets.only(bottom: 8),
            child: Text('Impressoras', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
          ),
          for (final p in printers) _PrinterTile(printer: p, selected: p.id == selected?.id),
          ListTile(
            leading: Icon(Icons.add, color: K1cColors.primary),
            title: const Text('Adicionar impressora'),
            onTap: () {
              Navigator.of(context).pop();
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AddPrinterPage()));
            },
          ),
        ],
      ),
    );
  }
}

class _PrinterTile extends ConsumerWidget {
  const _PrinterTile({required this.printer, required this.selected});

  final PrinterConfig printer;
  final bool selected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activity = ref.watch(printerActivityProvider(printer));
    return ListTile(
      selected: selected,
      selectedColor: K1cColors.primary,
      leading: Icon(Icons.circle, size: 12, color: activity.tone.dot),
      title: Text(printer.name),
      subtitle: Text('${activity.label} · ${printer.host}'),
      trailing: IconButton(
        icon: const Icon(Icons.edit_outlined),
        onPressed: () {
          Navigator.of(context).pop();
          Navigator.of(context).push(MaterialPageRoute(builder: (_) => AddPrinterPage(editing: printer)));
        },
      ),
      onTap: () {
        ref.read(selectedPrinterIdProvider.notifier).select(printer.id);
        Navigator.of(context).pop();
      },
    );
  }
}
