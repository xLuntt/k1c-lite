import 'package:flutter/material.dart';

import '../app/theme.dart';
import 'k1c_icons.dart';

/// Grey icon over a grey line of text, with an optional action below (empty lists, v2/23).
class EmptyState extends StatelessWidget {
  const EmptyState({super.key, required this.icon, required this.text, this.action});

  final IconData icon;
  final String text;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, size: 120, color: K1cColors.textSecondary),
      const SizedBox(height: 16),
      Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(color: K1cColors.textSecondary),
      ),
      if (action case final action?) ...[const SizedBox(height: 24), action],
    ],
  );
}

/// Dispositivos and Bancada with no printer yet.
class NoPrintersAdded extends StatelessWidget {
  const NoPrintersAdded({super.key, required this.onAdd});

  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(32),
      child: EmptyState(
        icon: K1cIcons.noPrinter,
        text: 'Nenhuma impressora adicionada',
        action: FilledButton.icon(
          onPressed: onAdd,
          icon: const Icon(Icons.add),
          label: const Text('Adicionar impressora'),
        ),
      ),
    ),
  );
}
