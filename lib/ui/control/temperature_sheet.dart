import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moonraker_core/data/dto/machine/printer.dart';

import '../../app/theme.dart';
import '../../printers/printer_commands.dart';
import '../../printers/printer_config.dart';
import '../../printers/printer_providers.dart';
import '../k1c_icons.dart';
import '../printer_command.dart';
import 'control_sheets.dart' show showK1cSheet;

/// Icon of each heater (v2/05; MDI since v2/23).
extension HeaterIcon on Heater {
  IconData get icon => this == Heater.nozzle ? K1cIcons.nozzle : K1cIcons.bed;
}

/// "Temp" sheet: wheel with the current temperature, "Defina temp" − [n] +, heater selector, "Sim".
Future<void> showTemperatureSheet(BuildContext context, PrinterConfig config, Heater initial) => showK1cSheet(
  context,
  title: 'Temp',
  builder: (_) => _TemperatureBody(config: config, initial: initial),
);

double? _current(Printer? p, Heater h) => h == Heater.nozzle ? p?.extruder?.temperature : p?.heaterBed?.temperature;

/// Limits come from the printer's own Klipper config (dynamic per printer).
double _max(Printer? p, Heater h) =>
    (h == Heater.nozzle ? p?.configFile.primaryExtruder?.maxTemp : p?.configFile.configHeaterBed?.maxTemp) ??
    (h == Heater.nozzle ? 300 : 110);

class _TemperatureBody extends ConsumerStatefulWidget {
  const _TemperatureBody({required this.config, required this.initial});

  final PrinterConfig config;
  final Heater initial;

  @override
  ConsumerState<_TemperatureBody> createState() => _TemperatureBodyState();
}

class _TemperatureBodyState extends ConsumerState<_TemperatureBody> {
  late Heater _heater = widget.initial;
  final _ctrl = TextEditingController();
  Timer? _repeat;
  bool _sending = false;

  /// Value just sent: counts as the setpoint until its command ends, confirmed once the printer reports it as the
  /// target (keeps "Sim" grey), or failed/expired (ticket v2/33).
  int? _sent;
  int _sends = 0;

  @override
  void initState() {
    super.initState();
    final p = ref.read(printerSnapshotProvider(widget.config)).value?.printer;
    _setField(_heater.target(p)?.round() ?? 0);
  }

  @override
  void dispose() {
    _repeat?.cancel();
    _ctrl.dispose();
    super.dispose();
  }

  void _setField(int v) {
    _ctrl.text = '$v';
    _ctrl.selection = TextSelection.collapsed(offset: _ctrl.text.length);
  }

  int? get _typed => int.tryParse(_ctrl.text.trim());

  void _step(int delta, double max) => setState(() => _setField(TempInput.step(_typed, delta, max: max)));

  void _startRepeat(int delta, double max) {
    _repeat?.cancel();
    _repeat = Timer.periodic(const Duration(milliseconds: 90), (_) => _step(delta, max));
  }

  void _select(Heater h, Printer? p) {
    if (h == _heater) return;
    setState(() {
      _heater = h;
      _sent = null;
      _sending = false;
      _sends++;
      _setField(h.target(p)?.round() ?? 0);
    });
  }

  Future<void> _confirm(double max) async {
    final v = _typed;
    if (v == null) return;
    final ticket = ++_sends;
    final heater = _heater;
    setState(() {
      _sending = true;
      _sent = v;
    });
    await sendPrinterCommand(
      context,
      widget.config,
      heater.command(v, max: max),
      confirmedWhen: ConfirmWhen.heaterTarget(heater, v),
      isCurrent: () => ticket == _sends,
    );
    if (!mounted || ticket != _sends) return;
    setState(() {
      _sending = false;
      _sent = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = ref.watch(printerSnapshotProvider(widget.config)).value?.printer;
    final current = _current(p, _heater);
    final target = _heater.target(p);
    final max = _max(p, _heater);
    final setpoint = (_sent ?? target ?? 0).toDouble();
    final canConfirm = !_sending && p != null && TempInput.canConfirm(_typed, setpoint: setpoint, max: max);

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _Wheel(
            current: current,
            heaterName: _heater.label,
            heating: TempInput.isHeating(_sent?.toDouble() ?? target),
          ),
          const SizedBox(height: 16),
          const Text('Defina temp', style: TextStyle(color: K1cColors.textSecondary)),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _StepButton(
                icon: Icons.remove,
                onTap: () => _step(-1, max),
                onHold: () => _startRepeat(-1, max),
                onRelease: () => _repeat?.cancel(),
              ),
              const SizedBox(width: 12),
              SizedBox(
                width: 140,
                child: TextField(
                  controller: _ctrl,
                  textAlign: TextAlign.center,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(fontSize: 18),
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(3)],
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    isDense: true,
                    filled: true,
                    fillColor: K1cColors.cardHigh,
                    suffixText: '℃',
                    helperText: '0–${max.floor()}',
                    helperStyle: const TextStyle(color: K1cColors.textSecondary),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              _StepButton(
                icon: Icons.add,
                onTap: () => _step(1, max),
                onHold: () => _startRepeat(1, max),
                onRelease: () => _repeat?.cancel(),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              for (final h in Heater.values)
                _HeaterChoice(heater: h, selected: h == _heater, onTap: () => _select(h, p)),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: FilledButton(
              style: FilledButton.styleFrom(
                disabledBackgroundColor: K1cColors.cardHigh,
                disabledForegroundColor: K1cColors.textSecondary,
              ),
              onPressed: canConfirm ? () => _confirm(max) : null,
              child: _sending
                  ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2))
                  : const Text('Sim', style: TextStyle(fontSize: 16)),
            ),
          ),
        ],
      ),
    );
  }
}

/// Temperature wheel (drawn by [_WheelPainter], v2/23) with the readout in the middle; a small ring orbits the
/// accent track while heating.
class _Wheel extends StatefulWidget {
  const _Wheel({required this.current, required this.heaterName, required this.heating});

  final double? current;
  final String heaterName;
  final bool heating;

  @override
  State<_Wheel> createState() => _WheelState();
}

class _WheelState extends State<_Wheel> with SingleTickerProviderStateMixin {
  static const _size = 220.0;

  /// Radius of the accent track relative to half the wheel.
  static const _trackRadius = 0.765;
  late final _orbit = AnimationController(vsync: this, duration: const Duration(milliseconds: 2400));

  @override
  void initState() {
    super.initState();
    if (widget.heating) _orbit.repeat();
  }

  @override
  void didUpdateWidget(_Wheel old) {
    super.didUpdateWidget(old);
    if (widget.heating && !_orbit.isAnimating) _orbit.repeat();
    if (!widget.heating && _orbit.isAnimating) _orbit.stop();
  }

  @override
  void dispose() {
    _orbit.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const r = _size / 2 * _trackRadius;
    return SizedBox(
      width: _size,
      height: _size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: const Size.square(_size),
            painter: _WheelPainter(trackRadius: _trackRadius, accent: K1cColors.primary),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('TEMP atual', style: TextStyle(color: K1cColors.textSecondary, fontSize: 13)),
              const SizedBox(height: 6),
              Text(
                widget.current == null ? '--' : '${widget.current!.round()}℃',
                style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 6),
              Text(widget.heaterName, style: const TextStyle(color: K1cColors.textSecondary, fontSize: 13)),
            ],
          ),
          if (widget.heating)
            AnimatedBuilder(
              animation: _orbit,
              builder: (_, child) {
                // Starts at the bottom-right like the reference and runs clockwise.
                final a = math.pi / 4 + _orbit.value * 2 * math.pi;
                return Transform.translate(offset: Offset(r * math.cos(a), r * math.sin(a)), child: child);
              },
              child: Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: K1cColors.surface,
                  border: Border.all(color: K1cColors.primary, width: 2.5),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Temperature wheel drawn in code (v2/23, replaces the reference app's image): outer disc with a ring of ticks, an accent track with a light-to-dark sweep, a dark centre.
class _WheelPainter extends CustomPainter {
  const _WheelPainter({required this.trackRadius, required this.accent});

  /// Centre line of the track, relative to the wheel's radius.
  final double trackRadius;
  final Color accent;

  static const _ticks = 120;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.shortestSide / 2;
    canvas.drawCircle(c, r, Paint()..color = K1cColors.cardHigh);

    final tick = Paint()
      ..color = K1cColors.textSecondary
      ..strokeWidth = r * .012
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < _ticks; i++) {
      final a = i * 2 * math.pi / _ticks;
      final d = Offset(math.cos(a), math.sin(a));
      canvas.drawLine(c + d * (r * .86), c + d * (r * .93), tick);
    }

    final track = r * trackRadius;
    final width = r * .085;
    final dark = Color.lerp(accent, Colors.black, .35)!;
    canvas.drawCircle(
      c,
      track,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = width
        ..shader = SweepGradient(
          colors: [dark, accent, accent, dark],
          stops: const [0, .35, .65, 1],
          transform: const GradientRotation(math.pi / 2),
        ).createShader(Rect.fromCircle(center: c, radius: track)),
    );
    canvas.drawCircle(c, track - width / 2, Paint()..color = K1cColors.surface);
  }

  @override
  bool shouldRepaint(_WheelPainter old) => old.trackRadius != trackRadius || old.accent != accent;
}

class _StepButton extends StatelessWidget {
  const _StepButton({required this.icon, required this.onTap, required this.onHold, required this.onRelease});

  final IconData icon;
  final VoidCallback onTap;
  final VoidCallback onHold;
  final VoidCallback onRelease;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    onLongPressStart: (_) => onHold(),
    onLongPressEnd: (_) => onRelease(),
    onLongPressCancel: onRelease,
    child: Container(
      width: 40,
      height: 40,
      decoration: const BoxDecoration(color: K1cColors.cardHigh, shape: BoxShape.circle),
      child: Icon(icon, color: K1cColors.textPrimary),
    ),
  );
}

class _HeaterChoice extends StatelessWidget {
  const _HeaterChoice({required this.heater, required this.selected, required this.onTap});

  final Heater heater;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    borderRadius: BorderRadius.circular(40),
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsets.all(4),
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(color: selected ? K1cColors.primary : K1cColors.cardHigh, shape: BoxShape.circle),
            alignment: Alignment.center,
            child: Icon(heater.icon, size: 28, color: selected ? K1cColors.background : K1cColors.primary),
          ),
          const SizedBox(height: 6),
          Text(heater.label, style: const TextStyle(fontSize: 13)),
        ],
      ),
    ),
  );
}
