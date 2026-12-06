import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../printers/printer_config.dart';
import '../printers/printer_providers.dart';

/// Add a printer by IP (no discovery, ADR 0002), or edit an existing one.
class AddPrinterPage extends ConsumerStatefulWidget {
  const AddPrinterPage({super.key, this.editing});

  final PrinterConfig? editing;

  @override
  ConsumerState<AddPrinterPage> createState() => _AddPrinterPageState();
}

class _AddPrinterPageState extends ConsumerState<AddPrinterPage> {
  final _form = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.editing?.name ?? 'K1C');
  late final _host = TextEditingController(text: widget.editing?.host ?? '');
  late final _port = TextEditingController(text: '${widget.editing?.port ?? 7125}');
  bool _saving = false;

  static final _hostPattern = RegExp(r'^[A-Za-z0-9.\-]+$');

  @override
  void dispose() {
    _name.dispose();
    _host.dispose();
    _port.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _saving = true);
    final notifier = ref.read(printersProvider.notifier);
    final name = _name.text.trim();
    final host = _host.text.trim();
    final port = int.parse(_port.text.trim());
    if (widget.editing case final editing?) {
      await notifier.updatePrinter(editing.copyWith(name: name, host: host, port: port));
    } else {
      await notifier.add(name: name, host: host, port: port);
    }
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.editing == null ? 'Adicionar impressora' : 'Editar impressora')),
      body: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _name,
              decoration: const InputDecoration(labelText: 'Nome'),
              validator: (v) => (v == null || v.trim().isEmpty) ? 'Informe um nome' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _host,
              decoration: const InputDecoration(labelText: 'Endereço IP', hintText: '192.168.1.50'),
              keyboardType: TextInputType.url,
              autocorrect: false,
              validator: (v) => (v == null || !_hostPattern.hasMatch(v.trim())) ? 'Informe o IP da impressora' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _port,
              decoration: const InputDecoration(labelText: 'Porta do Moonraker'),
              keyboardType: TextInputType.number,
              validator: (v) {
                final p = int.tryParse(v?.trim() ?? '');
                return (p == null || p < 1 || p > 65535) ? 'Porta inválida' : null;
              },
            ),
            const SizedBox(height: 32),
            FilledButton(
              onPressed: _saving ? null : _save,
              child: Text(widget.editing == null ? 'Adicionar' : 'Salvar'),
            ),
          ],
        ),
      ),
    );
  }
}
