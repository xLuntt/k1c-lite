import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app/accent_store.dart';
import '../app/theme.dart';
import '../notify/print_notifications.dart';
import '../printers/printer_config.dart';
import '../printers/printer_providers.dart';
import '../printers/printer_session.dart';
import 'add_printer_page.dart';
import 'device_info_page.dart';
import 'activity_colors.dart';

/// Configurações: printers (edit / remove / info) and about the app.
class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final printers = ref.watch(printersProvider).value ?? const [];
    return Scaffold(
      appBar: AppBar(title: const Text('Configurações')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          const _SectionTitle('Impressoras'),
          _Group(
            children: [
              for (final p in printers) _PrinterRow(p),
              ListTile(
                leading: Icon(Icons.add, color: K1cColors.primary),
                title: const Text('Adicionar impressora'),
                onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AddPrinterPage())),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const _SectionTitle('Notificações'),
          _Group(
            children: [
              SwitchListTile(
                title: const Text('Notificações'),
                subtitle: const Text('Progresso da impressão e aviso ao concluir ou dar erro'),
                value: ref.watch(notificationsEnabledProvider),
                onChanged: (v) => ref.read(notificationsEnabledProvider.notifier).set(v),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const _SectionTitle('Tema'),
          const _Group(children: [_AccentPicker()]),
          const SizedBox(height: 20),
          const _SectionTitle('Sobre'),
          _Group(
            children: [
              const ListTile(
                title: Text('K1C Lite'),
                trailing: Text('v${PrinterSession.appVersion}', style: TextStyle(color: K1cColors.textSecondary)),
              ),
              const ListTile(
                title: Text('Conexão'),
                subtitle: Text(
                  'Somente rede local: Moonraker (porta 7125), câmera WebRTC (8000) e LED (9999). Nada passa pela nuvem.',
                ),
              ),
              ListTile(
                title: const Text('Licenças de código aberto'),
                subtitle: const Text('Inclui código do Mobileraker e do flutter_webrtc'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => showLicensePage(
                  context: context,
                  applicationName: 'K1C Lite',
                  applicationVersion: PrinterSession.appVersion,
                  applicationLegalese:
                      '© 2026 xLuntt. PolyForm Noncommercial 1.0.0: uso, modificação e redistribuição '
                      'somente para fins não comerciais, mantendo a licença e este aviso.\n'
                      'Núcleo Moonraker © Patrick Schmidt (Mobileraker License v2, não comercial).\n'
                      'Sem vínculo com a Creality; "Creality" e "K1C" são marcas dela.',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Accent colour choice (ticket v2/08): the palette is AccentTheme.values, more colours can be added there.
class _AccentPicker extends ConsumerWidget {
  const _AccentPicker();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(accentProvider);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Cor de destaque'),
          const SizedBox(height: 12),
          Wrap(
            spacing: 20,
            runSpacing: 12,
            children: [
              for (final a in AccentTheme.values)
                InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => ref.read(accentProvider.notifier).select(a, context),
                  child: Padding(
                    padding: const EdgeInsets.all(4),
                    child: Column(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: a.color,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: a == current ? K1cColors.textPrimary : Colors.transparent,
                              width: 3,
                            ),
                          ),
                          child: a == current ? const Icon(Icons.check, color: Colors.black) : null,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          a.label,
                          style: TextStyle(color: a == current ? K1cColors.textPrimary : K1cColors.textSecondary),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PrinterRow extends ConsumerWidget {
  const _PrinterRow(this.printer);

  final PrinterConfig printer;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activity = ref.watch(printerActivityProvider(printer));
    return ListTile(
      leading: Container(
        width: 10,
        height: 10,
        decoration: BoxDecoration(color: activity.tone.dot, shape: BoxShape.circle),
      ),
      minLeadingWidth: 10,
      title: Text(printer.name),
      subtitle: Text('${printer.host}:${printer.port} · ${activity.label}'),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => DeviceInfoPage(printer: printer))),
    );
  }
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
