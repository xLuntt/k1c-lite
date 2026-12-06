import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moonraker_core/data/dto/config/config_file_object_identifiers_enum.dart';
import 'package:moonraker_core/data/dto/machine/printer.dart';

import '../../app/theme.dart';
import '../../printers/printer_commands.dart';
import '../../printers/printer_config.dart';
import '../../printers/printer_providers.dart';
import '../printer_command.dart';
import 'control_sheets.dart' show showK1cSheet;

/// Klipper fan_generic names on Creality K1-family printers, with the user's labels and reference photos (ticket v2/04).
/// Fans the printer does not have are not shown.
const _knownFans = {
  'model_fan': ('Ventilador de extrusão', 'assets/design/fan_ref_model.webp'),
  'side_fan': ('Ventilador auxiliar', 'assets/design/fan_ref_side.webp'),
  'chassis_fan': ('Ventilador da câmara', 'assets/design/fan_ref_chassis.webp'),
};

/// Fans of this printer, in the order above, then any other fan_generic it reports.
List<String> _fanNames(Printer? p) {
  final present = [
    for (final key in p?.fans.keys ?? const <(ConfigFileObjectIdentifiers, String)>[])
      if (key.$1 == ConfigFileObjectIdentifiers.fan_generic) key.$2,
  ];
  return [
    for (final n in _knownFans.keys)
      if (present.contains(n)) n,
    for (final n in present)
      if (!_knownFans.containsKey(n)) n,
  ];
}

/// Last % used per printer + fan, so the switch turns a fan back on at that speed (lives while the app runs).
final _lastFanPercent = Provider.family<Map<String, int>, PrinterConfig>((ref, config) => {});

Future<void> showFansSheet(BuildContext context, PrinterConfig config) =>
    showK1cSheet(context, title: 'Ventiladores', builder: (_) => _FansList(config));

class _FansList extends ConsumerWidget {
  const _FansList(this.config);

  final PrinterConfig config;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final printer = ref.watch(printerSnapshotProvider(config)).value?.printer;
    final names = _fanNames(printer);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (names.isEmpty) const Padding(padding: EdgeInsets.all(24), child: Text('Nenhum ventilador encontrado')),
          for (final name in names)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _FanCard(config: config, name: name, percent: PrinterCommands.fanPercent(printer, name)),
            ),
        ],
      ),
    );
  }
}

class _FanCard extends ConsumerStatefulWidget {
  const _FanCard({required this.config, required this.name, required this.percent});

  final PrinterConfig config;
  final String name;

  /// Live value from the printer.
  final int percent;

  @override
  ConsumerState<_FanCard> createState() => _FanCardState();
}

class _FanCardState extends ConsumerState<_FanCard> {
  double? _dragging;

  /// Value just sent, shown until its command ends (avoids the switch jumping back): confirmed once the printer
  /// reports it, or failed/expired (ticket v2/33).
  int? _pending;
  int _sends = 0;

  Map<String, int> get _last => ref.read(_lastFanPercent(widget.config));

  @override
  void didUpdateWidget(_FanCard old) {
    super.didUpdateWidget(old);
    if (widget.percent > 0) _last[widget.name] = widget.percent;
  }

  Future<void> _send(int pct) async {
    final ticket = ++_sends;
    setState(() => _pending = pct);
    if (pct > 0) _last[widget.name] = pct;
    final name = widget.name;
    await sendPrinterCommand(
      context,
      widget.config,
      PrinterCommands.fan(name, pct),
      confirmedWhen: ConfirmWhen.fanAt(name, pct),
      isCurrent: () => ticket == _sends,
    );
    // A later send (slider moved again) owns what is shown.
    if (mounted && ticket == _sends) setState(() => _pending = null);
  }

  @override
  Widget build(BuildContext context) {
    if (widget.percent > 0) _last[widget.name] = widget.percent;
    final shown = _dragging?.round() ?? _pending ?? widget.percent;
    final on = shown > 0;
    final (label, reference) = _knownFans[widget.name] ?? (widget.name.replaceAll('_', ' '), null);

    return Material(
      color: K1cColors.cardHigh,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 8, 8, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SpinningFan(percent: widget.percent, size: 30),
                const SizedBox(width: 12),
                Flexible(child: Text(label, style: const TextStyle(fontSize: 17))),
                if (reference != null)
                  IconButton(
                    tooltip: 'Onde fica',
                    visualDensity: VisualDensity.compact,
                    icon: const Icon(Icons.help_outline, color: K1cColors.textSecondary),
                    onPressed: () => _showReference(context, label, reference),
                  ),
                const Spacer(),
                Switch(
                  value: on,
                  onChanged: (v) => _send(v ? PrinterCommands.fanSwitchOnTarget(_last[widget.name]) : 0),
                ),
              ],
            ),
            if (on) ...[
              Padding(
                padding: const EdgeInsets.only(left: 2, top: 4),
                child: Text('$shown%', style: const TextStyle(fontSize: 16)),
              ),
              Row(
                children: [
                  const SpinningFan(percent: 0, size: 20),
                  Expanded(
                    child: Slider(
                      value: shown.toDouble().clamp(1, 100),
                      min: 1,
                      max: 100,
                      onChanged: (v) => setState(() => _dragging = v),
                      // Sends on release only (G8).
                      onChangeEnd: (v) {
                        setState(() => _dragging = null);
                        _send(v.round());
                      },
                    ),
                  ),
                  const SpinningFan(percent: 0, size: 28),
                  const SizedBox(width: 6),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  static void _showReference(BuildContext context, String label, String asset) {
    showDialog<void>(
      context: context,
      builder: (c) => Dialog(
        backgroundColor: K1cColors.surface,
        clipBehavior: Clip.antiAlias,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(asset, fit: BoxFit.contain),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 8, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  ),
                  TextButton(onPressed: () => Navigator.pop(c), child: const Text('Fechar')),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Green fan icon; spins while [percent] > 0, faster with higher % (G9).
class SpinningFan extends StatefulWidget {
  const SpinningFan({super.key, required this.percent, this.size = 28});

  final int percent;
  final double size;

  @override
  State<SpinningFan> createState() => _SpinningFanState();
}

class _SpinningFanState extends State<SpinningFan> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(vsync: this);

  @override
  void initState() {
    super.initState();
    _apply();
  }

  @override
  void didUpdateWidget(SpinningFan old) {
    super.didUpdateWidget(old);
    if (old.percent != widget.percent) _apply();
  }

  void _apply() {
    final tps = PrinterCommands.fanTurnsPerSecond(widget.percent);
    if (tps <= 0) {
      _controller.stop();
      return;
    }
    final from = _controller.value;
    _controller.duration = Duration(milliseconds: (1000 / tps).round());
    _controller
      ..value = from
      ..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => RotationTransition(
    turns: _controller,
    child: Image.asset(
      'assets/design/icon_fan.webp',
      width: widget.size,
      height: widget.size,
      color: K1cColors.primary,
      colorBlendMode: BlendMode.srcIn,
    ),
  );
}
