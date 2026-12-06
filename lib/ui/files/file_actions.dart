import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moonraker_core/data/dto/files/gcode_file.dart';
import 'package:moonraker_core/network/json_rpc_client.dart' show JRpcError;
import 'package:moonraker_core/util/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../app/theme.dart';
import '../../files/gcode_files.dart';
import '../../printers/printer_config.dart';
import '../../filament/filament_store.dart';
import '../../print/print_start.dart';
import '../../printers/printer_providers.dart';
import '../../printers/printer_session.dart';

/// Print / rename / delete with confirmation, shared by the list and the detail page.
/// Each returns true when the printer accepted the operation.
class FileActions {
  FileActions(this.context, this.ref, this.config);

  final BuildContext context;
  final WidgetRef ref;
  final PrinterConfig config;

  /// Read from the page's own watch of [printerActivityProvider] (the list and the detail page watch it).
  bool get canPrint => ref.read(printerActivityProvider(config)).canStartPrint;

  static const _calibrateKey = 'print.calibrate';

  Future<bool> print(GCodeFile file) async {
    if (!canPrint) {
      _snack(ref.read(printerActivityProvider(config)).whyNoStart ?? 'A impressora não está pronta');
      return false;
    }
    final prefs = await SharedPreferences.getInstance();
    final spool = await ref.read(filamentProvider.notifier).activeFor(config);
    final insufficient = spool != null && spool.isInsufficientFor(file.filamentWeightTotal);
    final temps = [
      if (file.firstLayerTempExtruder != null) 'Bico ${file.firstLayerTempExtruder!.round()}℃',
      if (file.firstLayerTempBed != null) 'Mesa ${file.firstLayerTempBed!.round()}℃',
      'Tempo ${GcodeFiles.formatDuration(file.estimatedTime)}',
    ].join(' · ');
    if (!context.mounted) return false;
    // G14 (insufficient filament) and the normal confirmation both carry "Calibrar antes de imprimir" (ticket v2/20).
    final calibrate = await showDialog<bool>(
      context: context,
      builder: (c) => _PrintConfirmDialog(
        title: insufficient ? 'Filamento insuficiente' : 'Iniciar impressão?',
        body: insufficient
            ? '${file.name}\n\nO arquivo precisa de ${file.filamentWeightTotal!.toStringAsFixed(1)} g, '
                  'mas o rolo em uso (${spool.label}) tem ${spool.remainingG.round()} g.\n\nDeseja imprimir assim mesmo?'
            : '${file.name}\n\n$temps\n\nConfira se a mesa está limpa.',
        action: insufficient ? 'Imprimir assim mesmo' : 'Imprimir',
        destructive: insufficient,
        calibrate: prefs.getBool(_calibrateKey) ?? true,
      ),
    );
    if (calibrate == null) return false;
    await prefs.setBool(_calibrateKey, calibrate);
    return _startViaCreality(file, calibrate: calibrate);
  }

  /// Same path as the printer's screen / Creality Print: ws :9999 opGcodeFile + enableSelfTest (ticket v2/20).
  ///
  /// Subscriptions go through the ProviderContainer, not this page's WidgetRef: they keep the (autoDispose) channel
  /// and statuses alive and live for the whole action even if the user leaves the page meanwhile, and are not paused
  /// like the subscriptions of covered pages (Riverpod 3 TickerMode).
  Future<bool> _startViaCreality(GCodeFile file, {required bool calibrate}) async {
    final container = ProviderScope.containerOf(context, listen: false);
    final session = container.read(printerSessionProvider(config));
    final channel = container.listen(crealityChannelProvider(config), (_, _) {});
    final snapshot = container.listen(printerSnapshotProvider(config), (_, _) {});
    final creality = container.listen(crealityStatusProvider(config), (_, _) {});
    try {
      final stateBefore = creality.read().value?.printState;
      final outcome = await PrintStart.send(
        file: file.pathForPrint,
        gcodesRoot: session.gcodesRootPath,
        waitConnected: channel.read().waitConnected,
        startPrint: (path) => channel.read().startPrint(path, calibrate: calibrate),
        onError: (e, s) => talker.error('[Print ${config.host}] gcodes root unavailable', e, s),
      );
      if (outcome != StartOutcome.sent) return _offerMoonrakerStart(file, outcome, session, calibrate: calibrate);
      final ok = await PrintStart.waitConfirmed(
        file: file.pathForPrint,
        read: () => (snapshot.read().value?.printer, creality.read().value),
        crealityStateBefore: stateBefore,
      );
      _snack(
        ok
            ? (calibrate ? 'Impressão iniciada · calibrando a mesa' : 'Impressão iniciada')
            : 'A impressora não confirmou o início; confira na tela dela',
      );
      return ok;
    } finally {
      channel.close();
      snapshot.close();
      creality.close();
    }
  }

  /// G3 A: the printer's own start is unavailable; offer the Moonraker start (no Creality start sequence, so no
  /// calibration). The message names the real cause.
  Future<bool> _offerMoonrakerStart(
    GCodeFile file,
    StartOutcome outcome,
    PrinterSession session, {
    required bool calibrate,
  }) async {
    final cause = outcome == StartOutcome.filesUnavailable
        ? 'Não foi possível ler a pasta de arquivos da impressora (Moonraker).'
        : 'A conexão de controle da impressora (porta 9999) não está disponível agora.';
    final consequence = calibrate
        ? 'Dá para imprimir mesmo assim, mas sem a calibração automática da mesa.'
        : 'Dá para imprimir mesmo assim, pelo início simples (sem a sequência de preparo da impressora).';
    final go = await _confirm(
      title: calibrate ? 'Não foi possível calibrar' : 'Início pela impressora indisponível',
      body: '$cause\n\n$consequence',
      action: calibrate ? 'Imprimir sem calibrar' : 'Imprimir assim mesmo',
    );
    if (!go) return false;
    return _run(
      () => session.startPrint(file),
      calibrate ? 'Impressão iniciada (sem calibração)' : 'Impressão iniciada',
    );
  }

  Future<bool> delete(GCodeFile file) async {
    final printing = ref.read(printerSnapshotProvider(config)).value?.printer?.print;
    if (printing != null && !canPrint && printing.filename == file.pathForPrint) {
      _snack('Esse arquivo está sendo impresso');
      return false;
    }
    final ok = await _confirm(
      title: 'Excluir arquivo?',
      body: '${file.name}\n\nO arquivo será apagado da impressora.',
      action: 'Excluir',
      destructive: true,
    );
    if (!ok) return false;
    return _run(() => ref.read(printerSessionProvider(config)).deleteGcode(file), 'Arquivo excluído');
  }

  Future<bool> rename(GCodeFile file, Iterable<String> existing) async {
    final newName = await showDialog<String>(
      context: context,
      builder: (_) => _RenameDialog(file: file, existing: existing),
    );
    if (newName == null) return false;
    return _run(() => ref.read(printerSessionProvider(config)).renameGcode(file, newName), 'Arquivo renomeado');
  }

  Future<bool> _run(Future<void> Function() op, String done) async {
    try {
      await op();
      ref.invalidate(gcodeFilesProvider(config));
      _snack(done);
      return true;
    } on JRpcError catch (e) {
      _snack('A impressora recusou: ${e.message}');
    } catch (e) {
      _snack('Falhou: $e');
    }
    return false;
  }

  Future<bool> _confirm({
    required String title,
    required String body,
    required String action,
    bool destructive = false,
  }) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        backgroundColor: K1cColors.surface,
        title: Text(title),
        content: Text(body),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Cancelar')),
          FilledButton(
            style: destructive
                ? FilledButton.styleFrom(backgroundColor: K1cColors.error, foregroundColor: Colors.white)
                : null,
            onPressed: () => Navigator.pop(c, true),
            child: Text(action),
          ),
        ],
      ),
    );
    return ok == true;
  }

  void _snack(String text) {
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }
}

/// Print confirmation with "Calibrar antes de imprimir" (ticket v2/20). Pops the checkbox value, or null on cancel.
class _PrintConfirmDialog extends StatefulWidget {
  const _PrintConfirmDialog({
    required this.title,
    required this.body,
    required this.action,
    required this.destructive,
    required this.calibrate,
  });

  final String title;
  final String body;
  final String action;
  final bool destructive;
  final bool calibrate;

  @override
  State<_PrintConfirmDialog> createState() => _PrintConfirmDialogState();
}

class _PrintConfirmDialogState extends State<_PrintConfirmDialog> {
  late bool _calibrate = widget.calibrate;

  @override
  Widget build(BuildContext context) => AlertDialog(
    backgroundColor: K1cColors.surface,
    title: Text(widget.title),
    content: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.body),
        const SizedBox(height: 8),
        CheckboxListTile(
          contentPadding: EdgeInsets.zero,
          controlAffinity: ListTileControlAffinity.leading,
          value: _calibrate,
          activeColor: K1cColors.primary,
          title: const Text('Calibrar antes de imprimir'),
          subtitle: const Text('Nivelamento automático da mesa', style: TextStyle(color: K1cColors.textSecondary)),
          onChanged: (v) => setState(() => _calibrate = v ?? true),
        ),
      ],
    ),
    actions: [
      TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
      FilledButton(
        style: widget.destructive
            ? FilledButton.styleFrom(backgroundColor: K1cColors.error, foregroundColor: Colors.white)
            : null,
        onPressed: () => Navigator.pop(context, _calibrate),
        child: Text(widget.action),
      ),
    ],
  );
}

class _RenameDialog extends StatefulWidget {
  const _RenameDialog({required this.file, required this.existing});

  final GCodeFile file;
  final Iterable<String> existing;

  @override
  State<_RenameDialog> createState() => _RenameDialogState();
}

class _RenameDialogState extends State<_RenameDialog> {
  late final _controller = TextEditingController(text: widget.file.name);
  String? _error;

  @override
  void initState() {
    super.initState();
    // Select the name without the extension, like a file manager.
    final dot = widget.file.name.lastIndexOf('.');
    _controller.selection = TextSelection(baseOffset: 0, extentOffset: dot > 0 ? dot : widget.file.name.length);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final name = GcodeFiles.withGcodeExtension(_controller.text);
    final error = GcodeFiles.renameError(name, widget.file.name, widget.existing);
    if (error != null) {
      setState(() => _error = error);
      return;
    }
    Navigator.pop(context, name);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: K1cColors.surface,
      title: const Text('Renomear'),
      content: TextField(
        controller: _controller,
        autofocus: true,
        decoration: InputDecoration(errorText: _error, helperText: '.gcode é adicionado se faltar'),
        onSubmitted: (_) => _submit(),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
        FilledButton(onPressed: _submit, child: const Text('Salvar')),
      ],
    );
  }
}
