import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/theme.dart';
import '../../printers/printer_commands.dart';
import '../../printers/printer_config.dart';
import '../../printers/printer_providers.dart';
import '../printer_command.dart';
import 'control_sheets.dart' show showK1cSheet;

/// "Velocidade" sheet (Controle card and Impressão page). The only place that sends a speed (ticket v2/01):
/// the selection mirrors the printer live and a speed is sent only when the user taps an option.
Future<void> showSpeedSheet(BuildContext context, PrinterConfig config) =>
    showK1cSheet(context, title: 'Velocidade', builder: (_) => _SpeedOptions(config));

class _SpeedOptions extends ConsumerStatefulWidget {
  const _SpeedOptions(this.config);

  final PrinterConfig config;

  @override
  ConsumerState<_SpeedOptions> createState() => _SpeedOptionsState();
}

class _SpeedOptionsState extends ConsumerState<_SpeedOptions> {
  SpeedPreset? _sending;

  Future<void> _pick(SpeedPreset preset) async {
    setState(() => _sending = preset);
    // No state to wait for: Klipper's reply confirms (ticket v2/33).
    final outcome = await sendPrinterCommand(context, widget.config, preset.command);
    if (!mounted) return;
    if (outcome.confirmed) {
      Navigator.of(context).pop();
    } else {
      setState(() => _sending = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final factor = ref.watch(printerSnapshotProvider(widget.config)).value?.printer?.gCodeMove.speedFactor;
    final selected = SpeedPreset.matching(factor);
    final pct = SpeedPreset.percentOf(factor);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (selected == null && pct != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Text('Atual: $pct%', style: const TextStyle(color: K1cColors.textSecondary, fontSize: 15)),
            ),
          for (final preset in SpeedPreset.values)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Material(
                color: K1cColors.cardHigh,
                borderRadius: BorderRadius.circular(10),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: factor == null || _sending != null || preset == selected ? null : () => _pick(preset),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text('${preset.label} ${preset.percent}%', style: const TextStyle(fontSize: 17)),
                        ),
                        if (_sending == preset)
                          SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(strokeWidth: 2, color: K1cColors.primary),
                          )
                        else
                          _Radio(selected: preset == selected),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Radio extends StatelessWidget {
  const _Radio({required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) => Container(
    width: 26,
    height: 26,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: selected ? K1cColors.primary : Colors.transparent,
      border: Border.all(color: selected ? K1cColors.primary : K1cColors.textSecondary, width: 2),
    ),
    child: selected
        ? Center(
            child: Container(
              width: 9,
              height: 9,
              decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
            ),
          )
        : null,
  );
}
