import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/theme.dart';
import '../../filament/filament.dart';
import '../../filament/filament_store.dart';
import '../../filament/money.dart';
import '../../print/print_job.dart';
import '../../printers/printer_config.dart';
import '../../printers/printer_providers.dart';
import 'spool_edit_page.dart';
import 'spool_widgets.dart';

/// Grams of the spool in use already consumed by the running print (print_stats.filament_used).
double? liveUsedGrams(WidgetRef ref, PrinterConfig config, Spool? spool) {
  final p = ref.watch(printerSnapshotProvider(config)).value?.printer;
  if (p == null || spool == null || !PrintJob.of(p).phase.isActive) return null;
  return spool.type.grams(p.print.filamentUsed);
}

/// Filamento: spool in use (image + data, like the file detail page) and the list of spools.
class FilamentPage extends ConsumerWidget {
  const FilamentPage({super.key, required this.config});

  final PrinterConfig config;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(filamentSyncProvider(config));
    final state = ref.watch(filamentProvider).value ?? const FilamentState();
    final active = state.activeFor(config);
    final usedNow = liveUsedGrams(ref, config, active);
    void edit([Spool? s]) => Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SpoolEditPage(config: config, editing: s),
      ),
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Filamento')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: edit,
        icon: const Icon(Icons.add),
        label: const Text('Adicionar filamento'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
        children: [
          if (active == null)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 32),
              child: Column(
                children: [
                  Icon(Icons.album_outlined, size: 72, color: K1cColors.textSecondary),
                  SizedBox(height: 12),
                  Text('Nenhum rolo em uso', style: TextStyle(color: K1cColors.textSecondary)),
                ],
              ),
            )
          else ...[
            Center(child: SpoolImage(spool: active, size: 220)),
            const SizedBox(height: 12),
            Text(
              spoolTitle(active),
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            Text(
              '${grams(active.remainingG)} · ${(active.fraction * 100).round()}%',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 16),
            Card(
              margin: EdgeInsets.zero,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Column(
                  children: [
                    _Row('Tipo', active.label),
                    _Row('Cor', spoolColorName(active.color), trailing: ColorDot(active.color)),
                    _Row('Restante', grams(active.remainingG)),
                    _Row('Capacidade', grams(active.capacityG)),
                    _Row('Usado do rolo', grams((active.capacityG - active.remainingG).clamp(0, active.capacityG))),
                    if (active.pricePerKg case final perKg?) ...[
                      _Row('Preço', '${Money.format(perKg)}/kg', money: true),
                      _Row('Gasto', Money.format(active.spentValue!), money: true),
                    ],
                    if (usedNow != null) ...[
                      _Row('Nesta impressão', '−${usedNow.toStringAsFixed(1)} g'),
                      _Row('Restante previsto', grams(active.projectedRemaining(usedNow))),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () => edit(active),
                icon: const Icon(Icons.edit_outlined),
                label: const Text('Editar'),
              ),
            ),
          ],
          const SizedBox(height: 12),
          const Text('Meus rolos', style: TextStyle(color: K1cColors.textSecondary)),
          const SizedBox(height: 8),
          if (state.spools.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: Text(
                'Adicione um rolo para acompanhar o consumo.',
                style: TextStyle(color: K1cColors.textSecondary),
              ),
            ),
          for (final s in state.spools)
            Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                contentPadding: const EdgeInsets.fromLTRB(8, 4, 4, 4),
                leading: SpoolImage(spool: s, size: 52),
                title: Text(spoolTitle(s)),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${grams(s.remainingG)} de ${grams(s.capacityG)}',
                      style: const TextStyle(color: K1cColors.textSecondary),
                    ),
                    if (s.pricePerKg case final perKg?)
                      Text(
                        'Gasto: ${Money.format(s.spentValue!)} · ${Money.format(perKg)}/kg',
                        style: const TextStyle(color: K1cColors.money, fontWeight: FontWeight.w600),
                      ),
                  ],
                ),
                onTap: () => edit(s),
                trailing: s.id == active?.id
                    ? Padding(
                        padding: EdgeInsets.only(right: 12),
                        child: Text(
                          'Em uso',
                          style: TextStyle(color: K1cColors.primary, fontWeight: FontWeight.w600),
                        ),
                      )
                    : TextButton(
                        onPressed: () => switchActiveSpool(
                          ref.read(printerSessionProvider(config)),
                          config,
                          ref.read(filamentProvider.notifier),
                          s.id,
                        ),
                        child: const Text('Usar'),
                      ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row(this.label, this.value, {this.trailing, this.money = false});

  final String label;
  final String value;
  final Widget? trailing;
  final bool money;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 7),
    child: Row(
      children: [
        Text(label, style: const TextStyle(color: K1cColors.textSecondary)),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: money ? const TextStyle(color: K1cColors.money, fontWeight: FontWeight.w600) : null,
          ),
        ),
        if (trailing != null) ...[const SizedBox(width: 8), trailing!],
      ],
    ),
  );
}
