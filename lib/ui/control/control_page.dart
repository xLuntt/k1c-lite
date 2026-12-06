import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moonraker_core/data/dto/machine/printer_axis_enum.dart';

import '../../app/theme.dart';
import '../../printers/printer_commands.dart';
import '../../printers/printer_config.dart';
import '../../printers/printer_providers.dart';
import '../camera/camera_tile.dart';
import '../k1c_icons.dart';
import '../printer_command.dart';
import 'control_sheets.dart';
import 'fans_sheet.dart';
import 'speed_sheet.dart';
import 'temperature_sheet.dart';
import 'terminal_page.dart';

/// "Tudo" page of the reference app: tabs Controle | XYZ (stage 2).
class ControlPage extends ConsumerWidget {
  const ControlPage({super.key, required this.config, this.initialTab = 0});

  final PrinterConfig config;
  final int initialTab;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DefaultTabController(
      length: 2,
      initialIndex: initialTab,
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const SizedBox(
            width: 220,
            child: TabBar(
              labelStyle: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
              tabs: [
                Tab(text: 'Controle'),
                Tab(text: 'XYZ'),
              ],
            ),
          ),
        ),
        body: TabBarView(children: [_ControlTab(config), _XyzTab(config)]),
      ),
    );
  }
}

String _temp(double? cur, double? target) =>
    '${cur?.round() ?? '--'}℃/${(target == null || target == 0) ? '--' : '${target.round()}℃'}';

class _ControlTab extends ConsumerWidget {
  const _ControlTab(this.config);

  final PrinterConfig config;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = ref.watch(printerSnapshotProvider(config)).value?.printer;
    final light = ref.watch(crealityStatusProvider(config)).value?.lightOn;
    final activity = ref.watch(printerActivityProvider(config));
    final send = printerSender(context, config);
    final nozzleMax = p?.configFile.primaryExtruder?.maxTemp ?? 300;
    final enabled = p != null;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _Tile(
          icon: K1cIcons.bed,
          label: 'Mesa aquecida',
          value: _temp(p?.heaterBed?.temperature, p?.heaterBed?.target),
          onTap: !enabled ? null : () => showTemperatureSheet(context, config, Heater.bed),
        ),
        _Tile(
          icon: K1cIcons.nozzle,
          label: 'Temperatura do bocal',
          value: _temp(p?.extruder?.temperature, p?.extruder?.target),
          onTap: !enabled ? null : () => showTemperatureSheet(context, config, Heater.nozzle),
        ),
        _Tile(
          icon: Icons.speed,
          label: 'Velocidade',
          value: p == null ? '--' : '${(p.gCodeMove.speedFactor * 100).round()}%',
          onTap: !enabled ? null : () => showSpeedSheet(context, config),
        ),
        _Tile(
          icon: Icons.light_mode_outlined,
          label: 'luz LED',
          trailing: Switch(
            value: light ?? false,
            onChanged: light == null
                ? null
                : (v) {
                    final ok = ref.read(crealityChannelProvider(config)).setLight(v);
                    if (!ok) {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(const SnackBar(content: Text('LED indisponível (porta 9999 sem conexão)')));
                    }
                  },
          ),
        ),
        _Tile(
          icon: Icons.swap_vert,
          label: 'Extrusão/Retração',
          subtitle: enabled ? activity.whyNoExtrude : null,
          onTap: !enabled || !activity.canExtrude
              ? null
              : () => showK1cSheet(
                  context,
                  title: 'Extrusão/Retração',
                  builder: (_) => ExtrudeSheet(
                    initialTemp: ((p.extruder?.target ?? 0) >= 170 ? p.extruder!.target : 220).round(),
                    maxTemp: nozzleMax,
                    send: send,
                  ),
                ),
        ),
        _Tile(
          icon: Icons.wind_power_outlined,
          label: 'Ventiladores',
          onTap: !enabled ? null : () => showFansSheet(context, config),
        ),
        _Tile(
          icon: Icons.terminal,
          label: 'Terminal',
          onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => TerminalPage(config: config))),
        ),
      ],
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({required this.icon, required this.label, this.value, this.subtitle, this.trailing, this.onTap});

  final IconData icon;

  final String label;
  final String? value;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: K1cColors.card,
        borderRadius: BorderRadius.circular(10),
        child: ListTile(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          leading: Icon(icon, color: K1cColors.textSecondary),
          title: Text(label, style: const TextStyle(fontSize: 17)),
          subtitle: subtitle == null ? null : Text(subtitle!, style: const TextStyle(color: K1cColors.textSecondary)),
          trailing:
              trailing ??
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (value != null) Text(value!, style: const TextStyle(fontSize: 16)),
                  const Icon(Icons.chevron_right, color: K1cColors.textSecondary),
                ],
              ),
          onTap: onTap,
          enabled: onTap != null || trailing != null,
        ),
      ),
    );
  }
}

class _XyzTab extends ConsumerStatefulWidget {
  const _XyzTab(this.config);

  final PrinterConfig config;

  @override
  ConsumerState<_XyzTab> createState() => _XyzTabState();
}

class _XyzTabState extends ConsumerState<_XyzTab> {
  double _step = 10;

  @override
  Widget build(BuildContext context) {
    final snapshot = ref.watch(printerSnapshotProvider(widget.config)).value;
    final p = snapshot?.printer;
    final send = printerSender(context, widget.config);
    final activity = ref.watch(printerActivityProvider(widget.config));
    final canMove = p != null && activity.canJog;
    final homed = p?.toolhead.homedAxes ?? const <PrinterAxis>{};
    bool can(PrinterAxis a) => canMove && PrinterCommands.canJog(a, homed);
    final canX = can(PrinterAxis.X), canY = can(PrinterAxis.Y), canZ = can(PrinterAxis.Z);
    final missingHome = [
      for (final a in const [PrinterAxis.X, PrinterAxis.Y, PrinterAxis.Z])
        if (!homed.contains(a)) a.name,
    ];

    // Latest saved config (the manual Z height may have changed since this page opened).
    final zOverride = (ref.watch(printersProvider).value ?? const <PrinterConfig>[])
        .where((c) => c.id == widget.config.id)
        .firstOrNull
        ?.zHeightOverride;
    final safe = p == null ? null : AxisLimits.of(p).withSafetyMargins(zHeightOverride: zOverride);
    void jog(PrinterAxis axis, double dir) {
      final cmd = PrinterCommands.jog(axis, dir * _step, gcodePosition: p!.gCodeMove.gcodePosition, limits: safe!);
      if (cmd != null) {
        send(cmd);
      } else {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              duration: const Duration(seconds: 2),
              content: Text(
                axis == PrinterAxis.Z
                    ? 'Limite de segurança da mesa atingido (5 mm)'
                    : 'Limite de segurança atingido (10 mm da borda)',
              ),
            ),
          );
      }
    }

    final pos = p?.gCodeMove.gcodePosition;
    String fmt(int i) => pos == null ? '--' : pos[i].toStringAsFixed(2);

    return ListView(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: CameraTile(config: widget.config, tileId: 'xyz'),
          ),
        ),
        const SizedBox(height: 12),
        InfoBanner(
          activity.active
              ? 'Movimentação indisponível durante a impressão.'
              : missingHome.isNotEmpty && p != null
              ? 'Faça o home antes de mover (${missingHome.join(', ')} sem home). Use os botões de casa.'
              : 'Fique de olho na impressora enquanto move os eixos, para evitar batidas e danos.',
        ),
        Container(
          color: K1cColors.card,
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Mover', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  for (final (i, a) in const [(0, 'X'), (1, 'Y'), (2, 'Z')])
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '$a: ',
                            style: const TextStyle(color: K1cColors.textSecondary),
                          ),
                          TextSpan(text: fmt(i), style: const TextStyle(fontSize: 17)),
                          const TextSpan(
                            text: ' mm',
                            style: TextStyle(color: K1cColors.textSecondary, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _DPad(
                    homeEnabled: canMove,
                    xEnabled: canX,
                    yEnabled: canY,
                    onXMinus: () => jog(PrinterAxis.X, -1),
                    onXPlus: () => jog(PrinterAxis.X, 1),
                    onYPlus: () => jog(PrinterAxis.Y, 1),
                    onYMinus: () => jog(PrinterAxis.Y, -1),
                    onHome: () => send(PrinterCommands.homeXY),
                  ),
                  Column(
                    children: [
                      _SquareButton(
                        enabled: canZ,
                        onTap: () => jog(PrinterAxis.Z, PrinterCommands.bedUpSign.toDouble()),
                        icon: Icons.arrow_upward,
                        label: 'Z',
                      ),
                      const SizedBox(height: 12),
                      _SquareButton(
                        enabled: canMove,
                        onTap: () => send(PrinterCommands.homeZ),
                        icon: Icons.home,
                        label: 'Z',
                      ),
                      const SizedBox(height: 12),
                      _SquareButton(
                        enabled: canZ,
                        onTap: () => jog(PrinterAxis.Z, -PrinterCommands.bedUpSign.toDouble()),
                        icon: Icons.arrow_downward,
                        label: 'Z',
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  _QuickButton(
                    enabled: canX && canY,
                    icon: Icons.filter_center_focus,
                    label: 'Cabeça no centro',
                    onTap: () => send(PrinterCommands.headToCenter(safe!)),
                  ),
                  const SizedBox(width: 8),
                  _QuickButton(
                    enabled: canX && canY,
                    icon: Icons.north_east,
                    label: 'Cabeça no canto',
                    onTap: () => send(PrinterCommands.headToCorner(safe!)),
                  ),
                  const SizedBox(width: 8),
                  _QuickButton(
                    enabled: canZ,
                    icon: Icons.height,
                    label: 'Mesa no meio',
                    onTap: () => send(PrinterCommands.bedToMiddle(safe!)),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Center(
                child: SegmentedButton<double>(
                  showSelectedIcon: false,
                  style: SegmentedButton.styleFrom(
                    selectedBackgroundColor: K1cColors.primary,
                    selectedForegroundColor: Colors.black,
                  ),
                  segments: [
                    for (final s in PrinterCommands.jogSteps) ButtonSegment(value: s, label: Text('${s.round()} mm')),
                  ],
                  selected: {_step},
                  onSelectionChanged: (s) => setState(() => _step = s.first),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DPad extends StatelessWidget {
  const _DPad({
    required this.homeEnabled,
    required this.xEnabled,
    required this.yEnabled,
    required this.onXMinus,
    required this.onXPlus,
    required this.onYPlus,
    required this.onYMinus,
    required this.onHome,
  });

  final bool homeEnabled, xEnabled, yEnabled;
  final VoidCallback onXMinus, onXPlus, onYPlus, onYMinus, onHome;

  @override
  Widget build(BuildContext context) {
    Color colorOf(bool on) => on ? K1cColors.primary : K1cColors.textSecondary;
    final color = colorOf(homeEnabled);
    Widget arm(String label, VoidCallback onTap, Alignment align, bool enabled) => Align(
      alignment: align,
      child: SizedBox(
        width: 64,
        height: 64,
        child: TextButton(
          onPressed: enabled ? onTap : null,
          child: Text(label, style: TextStyle(color: colorOf(enabled), fontSize: 17)),
        ),
      ),
    );
    return Container(
      width: 220,
      height: 220,
      decoration: const BoxDecoration(color: K1cColors.cardHigh, shape: BoxShape.circle),
      child: Stack(
        children: [
          arm('Y+', onYPlus, Alignment.topCenter, yEnabled),
          arm('Y-', onYMinus, Alignment.bottomCenter, yEnabled),
          arm('X-', onXMinus, Alignment.centerLeft, xEnabled),
          arm('X+', onXPlus, Alignment.centerRight, xEnabled),
          Center(
            child: Material(
              color: K1cColors.surface,
              shape: const CircleBorder(side: BorderSide(color: K1cColors.background, width: 10)),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: homeEnabled ? onHome : null,
                child: SizedBox(
                  width: 96,
                  height: 96,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.home, color: color, size: 36),
                      Text(
                        'XY',
                        style: TextStyle(color: color, fontWeight: FontWeight.w600),
                      ),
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

class _SquareButton extends StatelessWidget {
  const _SquareButton({required this.enabled, required this.onTap, required this.icon, required this.label});

  final bool enabled;
  final VoidCallback onTap;
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final color = enabled ? K1cColors.primary : K1cColors.textSecondary;
    return Material(
      color: K1cColors.cardHigh,
      borderRadius: BorderRadius.circular(6),
      child: InkWell(
        borderRadius: BorderRadius.circular(6),
        onTap: enabled ? onTap : null,
        child: SizedBox(
          width: 64,
          height: 64,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color),
              Text(label, style: TextStyle(color: color)),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickButton extends StatelessWidget {
  const _QuickButton({required this.enabled, required this.icon, required this.label, required this.onTap});

  final bool enabled;
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = enabled ? K1cColors.primary : K1cColors.textSecondary;
    return Expanded(
      child: Material(
        color: K1cColors.cardHigh,
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: enabled ? onTap : null,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
            child: Column(
              children: [
                Icon(icon, color: color),
                const SizedBox(height: 6),
                Text(
                  label,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: color, fontSize: 13),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
