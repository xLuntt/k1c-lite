import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app/theme.dart';
import '../filament/filament_store.dart';
import '../printers/printer_config.dart';
import '../printers/printer_providers.dart';
import '../printers/printer_session.dart';
import 'add_printer_page.dart';
import 'bancada_page.dart';
import '../print/printer_activity.dart';
import 'activity_colors.dart';
import 'settings_page.dart';
import 'device_info_page.dart';
import 'empty_state.dart';
import 'k1c_icons.dart';

/// Start screen "Dispositivos(N)" (design: Modelo Tela Resumo). Tap a card → Bancada of that printer.
class DevicesPage extends ConsumerWidget {
  const DevicesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final printers = ref.watch(printersProvider);
    final list = printers.value ?? const <PrinterConfig>[];
    void add() => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AddPrinterPage()));

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 64,
        title: Text('Dispositivos(${list.length})', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600)),
        actions: [
          IconButton(
            tooltip: 'Adicionar impressora',
            icon: Icon(Icons.add, color: K1cColors.primary, size: 30),
            onPressed: add,
          ),
          IconButton(
            tooltip: 'Configurações',
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SettingsPage())),
          ),
        ],
      ),
      body: switch (printers) {
        AsyncData() when list.isEmpty => NoPrintersAdded(onAdd: add),
        AsyncData() => ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
          itemCount: list.length,
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (_, i) => _DeviceCard(list[i]),
        ),
        AsyncError(:final error) => Center(child: Text('Erro ao carregar impressoras: $error')),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }
}

class _DeviceCard extends ConsumerWidget {
  const _DeviceCard(this.config);

  final PrinterConfig config;

  Future<void> _open(BuildContext context, WidgetRef ref) async {
    await ref.read(selectedPrinterIdProvider.notifier).select(config.id);
    if (context.mounted) Navigator.of(context).push(MaterialPageRoute(builder: (_) => const BancadaPage()));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Deducts jobs finished while the app was closed as soon as the printer answers (ticket v2/06).
    ref.watch(filamentSyncProvider(config));
    final snapshot = ref.watch(printerSnapshotProvider(config)).value ?? const PrinterSnapshot(PrinterLink.connecting);
    final creality = ref.watch(crealityStatusProvider(config)).value;
    final activity = ref.watch(printerActivityProvider(config));
    final online = activity.reachable;
    final printer = snapshot.printer;
    final chamber = printer?.temperatureSensors['chassis']?.temperature;

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _open(context, ref),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 12, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: online ? const Color(0xFF2FD4A6) : K1cColors.textSecondary,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(switch (snapshot.link) {
                    PrinterLink.connecting => 'Conectando',
                    PrinterLink.offline => 'Off-line',
                    _ => 'On-line',
                  }, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  const Spacer(),
                  Material(
                    color: K1cColors.cardHigh,
                    shape: const CircleBorder(),
                    child: IconButton(
                      tooltip: 'Informações do dispositivo',
                      icon: const Icon(Icons.settings, color: K1cColors.textSecondary),
                      onPressed: () => Navigator.of(
                        context,
                      ).push(MaterialPageRoute(builder: (_) => DeviceInfoPage(printer: config))),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _ModelImage(name: creality?.model ?? '', online: online),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          spacing: 10,
                          runSpacing: 6,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(config.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
                            if (online) _StatusChip(activity),
                          ],
                        ),
                        const SizedBox(height: 14),
                        if (online && printer != null)
                          Wrap(
                            spacing: 16,
                            runSpacing: 8,
                            children: [
                              _Temp(K1cIcons.nozzle, printer.extruder?.temperature),
                              _Temp(K1cIcons.bed, printer.heaterBed?.temperature),
                              if (chamber != null) _Temp(K1cIcons.chamber, chamber),
                            ],
                          )
                        else
                          Text('${config.host}:${config.port}', style: const TextStyle(color: K1cColors.textSecondary)),
                      ],
                    ),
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

/// `K1C MODELO.png` on a light tile with the model name band (green online, grey offline).
class _ModelImage extends StatelessWidget {
  const _ModelImage({required this.name, required this.online});

  final String name;
  final bool online;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(6),
    child: SizedBox(
      width: 100,
      height: 100,
      child: ColoredBox(
        color: K1cColors.photoBackdrop,
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Opacity(
                  opacity: online ? 1 : .55,
                  child: Image.asset('assets/design/k1c_modelo.png', fit: BoxFit.contain),
                ),
              ),
            ),
            Container(
              height: 22,
              width: double.infinity,
              alignment: Alignment.center,
              color: online ? K1cColors.primaryDark : const Color(0xFF8B8E94),
              child: Text(name, style: const TextStyle(color: Colors.white, fontSize: 13)),
            ),
          ],
        ),
      ),
    ),
  );
}

class _StatusChip extends StatelessWidget {
  const _StatusChip(this.activity);

  final PrinterActivity activity;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
    decoration: BoxDecoration(color: activity.tone.chip, borderRadius: BorderRadius.circular(14)),
    child: Text(
      activity.label,
      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14),
    ),
  );
}

class _Temp extends StatelessWidget {
  const _Temp(this.icon, this.value);

  final IconData icon;
  final double? value;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, size: 20, color: K1cColors.textSecondary),
      const SizedBox(width: 6),
      Text(
        value == null ? '--' : '${value!.round()}℃',
        style: const TextStyle(color: K1cColors.textSecondary, fontSize: 16),
      ),
    ],
  );
}
