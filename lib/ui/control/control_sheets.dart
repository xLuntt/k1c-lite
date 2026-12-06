import 'package:flutter/material.dart';

import '../../app/theme.dart';
import '../../printers/printer_commands.dart';
import '../printer_command.dart';

/// Bottom sheet frame of the reference app: centered title + close (X).
Future<void> showK1cSheet(BuildContext context, {required String title, required WidgetBuilder builder}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: K1cColors.surface,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(14))),
    builder: (c) => Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(c).viewInsets.bottom),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 56,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
                  Positioned(
                    right: 4,
                    child: IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(c)),
                  ),
                ],
              ),
            ),
            builder(c),
          ],
        ),
      ),
    ),
  );
}

class InfoBanner extends StatelessWidget {
  const InfoBanner(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFF2B2C2F),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info, color: K1cColors.warning, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(text, style: const TextStyle(color: K1cColors.warning, height: 1.35)),
          ),
        ],
      ),
    );
  }
}

class ExtrudeSheet extends StatefulWidget {
  const ExtrudeSheet({super.key, required this.initialTemp, required this.maxTemp, required this.send});

  final int initialTemp;
  final double maxTemp;
  final SendGcode send;

  @override
  State<ExtrudeSheet> createState() => _ExtrudeSheetState();
}

class _ExtrudeSheetState extends State<ExtrudeSheet> {
  static const _amountMm = 10.0;
  late int _temp = widget.initialTemp;

  void _run(double mm) {
    Navigator.pop(context);
    widget.send(PrinterCommands.extrude(_temp.clamp(170, widget.maxTemp.floor()), mm));
  }

  @override
  Widget build(BuildContext context) {
    Widget round(IconData icon, VoidCallback onTap) => IconButton.filledTonal(
      onPressed: onTap,
      icon: Icon(icon),
      style: IconButton.styleFrom(backgroundColor: K1cColors.cardHigh),
    );
    return Column(
      children: [
        const InfoBanner('Antes de carregar ou retirar o filamento, o bico é aquecido até a temperatura escolhida.'),
        const SizedBox(height: 16),
        const Text('Bico'),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            round(Icons.remove, () => setState(() => _temp = (_temp - 5).clamp(170, widget.maxTemp.floor()))),
            Container(
              width: 160,
              margin: const EdgeInsets.symmetric(horizontal: 12),
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(color: K1cColors.cardHigh, borderRadius: BorderRadius.circular(8)),
              alignment: Alignment.center,
              child: Text('$_temp', style: const TextStyle(fontSize: 18)),
            ),
            round(Icons.add, () => setState(() => _temp = (_temp + 5).clamp(170, widget.maxTemp.floor()))),
          ],
        ),
        const Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            'Ajuste a temperatura do bico para filamentos especiais, como PETG, TPU e Nylon. Cada toque move ${_amountMm ~/ 1} mm.',
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Row(
            children: [
              Expanded(
                child: FilledButton(onPressed: () => _run(_amountMm), child: const Text('Extrusão')),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: FilledButton(onPressed: () => _run(-_amountMm), child: const Text('Retrair')),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// The K1C's three Klipper fan_generic fans, each with the author's reference photo (v2/22).
