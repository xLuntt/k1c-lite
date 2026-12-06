import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../app/theme.dart';
import '../../filament/filament.dart';
import '../../filament/filament_store.dart';
import '../../filament/money.dart';
import '../../print/print_job.dart';
import '../../printers/printer_config.dart';
import '../../printers/printer_providers.dart';
import 'spool_widgets.dart';

/// "Adicionar filamento" / edit: type (or a named "Outro" over a base, v2/21), colour, capacity (1000 / 1350 /
/// other) and remaining grams (G13′).
class SpoolEditPage extends ConsumerStatefulWidget {
  const SpoolEditPage({super.key, required this.config, this.editing});

  final PrinterConfig config;
  final Spool? editing;

  @override
  ConsumerState<SpoolEditPage> createState() => _SpoolEditPageState();
}

class _SpoolEditPageState extends ConsumerState<SpoolEditPage> {
  static const _capacityPresets = [1000.0, 1350.0];

  late FilamentType _type = widget.editing?.type ?? FilamentType.pla;
  late String? _customName = widget.editing?.customName;
  late int _color = widget.editing?.color ?? spoolColors.first.$2;
  late final _capacity = TextEditingController(text: '${(widget.editing?.capacityG ?? 1000).round()}');
  late final _remaining = TextEditingController(
    text: widget.editing == null ? '' : '${widget.editing!.remainingG.round()}',
  );
  late final _hex = TextEditingController();
  PriceMode _priceMode = PriceMode.perKg;
  late final _price = TextEditingController(text: Money.field(widget.editing?.pricePerKg ?? 0));
  late bool _useNow = widget.editing == null;
  bool _saving = false;

  @override
  void dispose() {
    _capacity.dispose();
    _remaining.dispose();
    _hex.dispose();
    _price.dispose();
    super.dispose();
  }

  double? get _cap => double.tryParse(_capacity.text.trim());
  double? get _rem => double.tryParse(_remaining.text.trim());
  double? get _pricePerKg => _priceMode.toPerKg(Money.priceOrNull(_price.text), capacityG: _cap ?? 0);

  String? get _error {
    final cap = _cap, rem = _rem;
    if (cap == null || cap <= 0) return 'Informe a capacidade do rolo';
    if (rem == null || rem < 0) return 'Informe quantos gramas restam';
    if (rem > cap) return 'O restante não pode passar da capacidade';
    return null;
  }

  Future<void> _save() async {
    if (_error != null) return;
    setState(() => _saving = true);
    final notifier = ref.read(filamentProvider.notifier);
    final session = ref.read(printerSessionProvider(widget.config));
    final spool = Spool(
      id: widget.editing?.id ?? const Uuid().v4(),
      type: _type,
      color: _color,
      capacityG: _cap!,
      remainingG: _rem!,
      pricePerKg: _pricePerKg,
      customName: _customName,
    );
    final wasActive = (await notifier.activeFor(widget.config))?.id == spool.id;
    // The grams typed are measured now: settle older jobs before overwriting, then count from now.
    if (wasActive) await syncFilament(session, widget.config, notifier);
    await notifier.upsert(spool);
    // Weighing the spool in use during a print: what that job used so far is already in the typed weight.
    final printer = ref.read(printerSnapshotProvider(widget.config)).value?.printer;
    final usedSoFar = wasActive && printer != null && PrintJob.of(printer).phase.isActive
        ? printer.print.filamentUsed
        : null;
    if (_useNow || wasActive) {
      await switchActiveSpool(session, widget.config, notifier, spool.id, usedSoFarMm: usedSoFar);
    }
    if (mounted) Navigator.of(context).pop();
  }

  /// "Outro": pick the base filament whose data the spool uses and the name it is shown with.
  Future<void> _askCustomType() async {
    final picked = await showDialog<(FilamentType, String)>(
      context: context,
      builder: (_) => _CustomTypeDialog(base: _type, name: _customName),
    );
    if (picked == null) return;
    final (base, name) = picked;
    setState(() {
      _type = base;
      _customName = name;
    });
  }

  Future<void> _delete() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        backgroundColor: K1cColors.surface,
        title: const Text('Excluir rolo?'),
        content: Text(spoolTitle(widget.editing!)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Cancelar')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: K1cColors.error, foregroundColor: Colors.white),
            onPressed: () => Navigator.pop(c, true),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await ref.read(filamentProvider.notifier).delete(widget.editing!.id);
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final preview = Spool(id: '-', type: _type, color: _color, capacityG: _cap ?? 1, remainingG: _rem ?? _cap ?? 1);
    final custom = _customName != null || _type == FilamentType.other;
    final customCap = !_capacityPresets.contains(_cap);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.editing == null ? 'Adicionar filamento' : 'Editar filamento'),
        actions: [
          if (widget.editing != null)
            IconButton(
              tooltip: 'Excluir',
              icon: const Icon(Icons.delete_outline, color: K1cColors.error),
              onPressed: _delete,
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Center(child: SpoolImage(spool: preview, size: 160)),
          const SizedBox(height: 16),
          const _Label('Tipo'),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final t in FilamentType.bases)
                ChoiceChip(
                  label: Text(t.label),
                  selected: !custom && t == _type,
                  selectedColor: K1cColors.primary,
                  labelStyle: TextStyle(color: !custom && t == _type ? K1cColors.background : K1cColors.textPrimary),
                  onSelected: (_) => setState(() {
                    _type = t;
                    _customName = null;
                  }),
                ),
              ChoiceChip(
                avatar: Icon(Icons.edit, size: 16, color: custom ? K1cColors.background : K1cColors.textSecondary),
                label: Text(_customName ?? FilamentType.other.label),
                selected: custom,
                selectedColor: K1cColors.primary,
                labelStyle: TextStyle(color: custom ? K1cColors.background : K1cColors.textPrimary),
                onSelected: (_) => _askCustomType(),
              ),
            ],
          ),
          if (_customName != null) ...[
            const SizedBox(height: 6),
            Text(
              'Usa os dados de ${_type.label}',
              style: const TextStyle(color: K1cColors.textSecondary, fontSize: 12),
            ),
          ],
          const SizedBox(height: 20),
          _Label('Cor · ${spoolColorName(_color)}'),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              for (final (name, argb) in spoolColors)
                Tooltip(
                  message: name,
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: () => setState(() => _color = argb),
                    child: Container(
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: argb == _color ? K1cColors.primary : Colors.transparent, width: 2),
                      ),
                      child: ColorDot(argb, size: 30),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: 180,
            child: TextField(
              controller: _hex,
              decoration: const InputDecoration(labelText: 'Outra cor (hex)', prefixText: '#', isDense: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp('[0-9a-fA-F]')),
                LengthLimitingTextInputFormatter(6),
              ],
              onChanged: (v) {
                if (v.length == 6) setState(() => _color = 0xFF000000 | int.parse(v, radix: 16));
              },
            ),
          ),
          const SizedBox(height: 20),
          const _Label('Capacidade do rolo (rolo cheio)'),
          Wrap(
            spacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              for (final c in _capacityPresets)
                ChoiceChip(
                  label: Text('${c.round()} g'),
                  selected: _cap == c,
                  selectedColor: K1cColors.primary,
                  labelStyle: TextStyle(color: _cap == c ? K1cColors.background : K1cColors.textPrimary),
                  onSelected: (_) => setState(() => _capacity.text = '${c.round()}'),
                ),
              SizedBox(
                width: 110,
                child: TextField(
                  controller: _capacity,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(5)],
                  decoration: InputDecoration(labelText: customCap ? 'Outro' : 'g', suffixText: 'g', isDense: true),
                  onChanged: (_) => setState(() {}),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const _Label('Quanto resta agora'),
          TextField(
            controller: _remaining,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(5)],
            decoration: const InputDecoration(
              hintText: 'ex.: 700',
              suffixText: 'g',
              helperText: 'Peso do filamento, sem o carretel',
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 20),
          const _Label('Valor (opcional)'),
          Wrap(
            spacing: 8,
            children: [
              for (final m in PriceMode.values)
                ChoiceChip(
                  label: Text(m.label),
                  selected: m == _priceMode,
                  selectedColor: K1cColors.primary,
                  labelStyle: TextStyle(color: m == _priceMode ? K1cColors.background : K1cColors.textPrimary),
                  onSelected: (_) => setState(() => _priceMode = m),
                ),
            ],
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _price,
            keyboardType: TextInputType.number,
            inputFormatters: const [CentsInputFormatter()],
            decoration: InputDecoration(
              prefixText: 'R\$ ',
              suffixText: _priceMode == PriceMode.perKg ? '/kg' : 'o carretel',
            ),
            onChanged: (_) => setState(() {}),
          ),
          if (_pricePerKg case final perKg?) ...[
            const SizedBox(height: 6),
            Text(
              '= ${Money.format(perKg)}/kg',
              style: const TextStyle(color: K1cColors.money, fontWeight: FontWeight.w600),
            ),
          ],
          if (widget.editing == null) ...[
            const SizedBox(height: 12),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Usar este rolo agora'),
              subtitle: const Text('As próximas impressões descontam deste rolo'),
              value: _useNow,
              onChanged: (v) => setState(() => _useNow = v),
            ),
          ],
          const SizedBox(height: 16),
          if (_error != null && (_remaining.text.isNotEmpty || widget.editing != null))
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(_error!, style: const TextStyle(color: K1cColors.warning)),
            ),
          SizedBox(
            height: 50,
            child: FilledButton(
              onPressed: _error == null && !_saving ? _save : null,
              child: const Text('Salvar', style: TextStyle(fontSize: 16)),
            ),
          ),
        ],
      ),
    );
  }
}

class _Label extends StatelessWidget {
  const _Label(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(text, style: const TextStyle(color: K1cColors.textSecondary)),
  );
}

/// Base filament + name for an "Outro" spool (ticket v2/21). Pops `(base, name)`.
class _CustomTypeDialog extends StatefulWidget {
  const _CustomTypeDialog({required this.base, this.name});

  final FilamentType base;
  final String? name;

  @override
  State<_CustomTypeDialog> createState() => _CustomTypeDialogState();
}

class _CustomTypeDialogState extends State<_CustomTypeDialog> {
  late FilamentType _base = widget.base == FilamentType.other ? FilamentType.pla : widget.base;
  late final _name = TextEditingController(text: widget.name ?? '');

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _ok() {
    final name = _name.text.trim();
    if (name.isNotEmpty) Navigator.pop(context, (_base, name));
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    backgroundColor: K1cColors.surface,
    title: const Text('Outro filamento'),
    content: SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _Label('Filamento base'),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final t in FilamentType.bases)
                ChoiceChip(
                  label: Text(t.label),
                  selected: t == _base,
                  selectedColor: K1cColors.primary,
                  labelStyle: TextStyle(color: t == _base ? K1cColors.background : K1cColors.textPrimary),
                  onSelected: (_) => setState(() => _base = t),
                ),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'O rolo usa os dados deste filamento',
            style: TextStyle(color: K1cColors.textSecondary, fontSize: 12),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _name,
            autofocus: true,
            textCapitalization: TextCapitalization.words,
            inputFormatters: [LengthLimitingTextInputFormatter(30)],
            decoration: InputDecoration(labelText: 'Nome do filamento', hintText: 'ex.: Hyper ${_base.label}'),
            onChanged: (_) => setState(() {}),
            onSubmitted: (_) => _ok(),
          ),
        ],
      ),
    ),
    actions: [
      TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
      FilledButton(onPressed: _name.text.trim().isEmpty ? null : _ok, child: const Text('OK')),
    ],
  );
}
