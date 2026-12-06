import 'package:flutter/material.dart';

import '../../filament/filament.dart';

/// Colour presets for spools (name shown in the app).
const spoolColors = <(String, int)>[
  ('Branco', 0xFFF5F5F5),
  ('Preto', 0xFF2A2A2A),
  ('Cinza', 0xFF9E9E9E),
  ('Vermelho', 0xFFE53935),
  ('Laranja', 0xFFFB8C00),
  ('Amarelo', 0xFFFDD835),
  ('Verde', 0xFF43A047),
  ('Azul', 0xFF1E88E5),
  ('Azul-claro', 0xFF4FC3F7),
  ('Roxo', 0xFF8E24AA),
  ('Rosa', 0xFFEC407A),
  ('Marrom', 0xFF6D4C41),
  ('Bege', 0xFFD7C4A8),
];

String spoolColorName(int argb) =>
    spoolColors.where((c) => c.$2 == argb).firstOrNull?.$1 ??
    '#${(argb & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}';

String spoolTitle(Spool s) => '${s.label} · ${spoolColorName(s.color)}';

String grams(double g) => '${g.round()} g';

/// Spool drawing: body n1..n8 with the filament layer n1..n7 tinted in the spool colour (APP_K1C/rolo).
class SpoolImage extends StatelessWidget {
  const SpoolImage({super.key, required this.spool, this.size = 200});

  final Spool spool;
  final double size;

  @override
  Widget build(BuildContext context) {
    final n = spool.level;
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/rolo/n$n-corpo.webp', fit: BoxFit.contain),
          if (n < 8)
            Image.asset(
              'assets/rolo/n$n-fio.webp',
              fit: BoxFit.contain,
              color: Color(spool.color),
              // Keeps the grey texture's shading while taking the spool colour.
              colorBlendMode: BlendMode.modulate,
            ),
        ],
      ),
    );
  }
}

class ColorDot extends StatelessWidget {
  const ColorDot(this.argb, {super.key, this.size = 16});

  final int argb;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      color: Color(argb),
      shape: BoxShape.circle,
      border: Border.all(color: Colors.white24),
    ),
  );
}
