import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/theme.dart';
import '../../printers/console.dart';
import '../../printers/console_store.dart';
import '../../printers/printer_config.dart';
import '../../printers/printer_providers.dart';

/// Terminal (ticket v2/27): the printer's G-code console on top, a command box with suggestions at the bottom.
/// Tab "Comandos" (ticket v2/28): every known command with search and favourites; a tap fills the Console box.
/// Decisions live in `ConsoleRules` / `ConsoleNotifier` (ticket v2/29); this file only wires them.
class TerminalPage extends ConsumerStatefulWidget {
  const TerminalPage({super.key, required this.config});

  final PrinterConfig config;

  @override
  ConsumerState<TerminalPage> createState() => _TerminalPageState();
}

class _TerminalPageState extends ConsumerState<TerminalPage> with SingleTickerProviderStateMixin {
  late final _tabs = TabController(length: 2, vsync: this)..addListener(() => setState(() {}));
  final _input = TextEditingController();
  final _focus = FocusNode();
  final _scroll = ScrollController();
  bool _showAll = false;

  /// Lines last drawn; frozen while the user reads further up, so the flood of new lines does not move the text.
  List<ConsoleLine> _shown = const [];
  List<ConsoleLine>? _frozen;

  @override
  void initState() {
    super.initState();
    _input.addListener(() => setState(() {}));
    _scroll.addListener(_onScroll);
  }

  @override
  void dispose() {
    _tabs.dispose();
    _input.dispose();
    _focus.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _onScroll() {
    final away = ConsoleRules.readingBack(_scroll.offset);
    if (away && _frozen == null) setState(() => _frozen = _shown);
    if (!away && _frozen != null) setState(() => _frozen = null);
  }

  /// A frozen view thaws as soon as nothing keeps it away from the newest line (list gone or back at the bottom).
  void _thawIfAtBottom() {
    if (!mounted || _frozen == null) return;
    if (!_scroll.hasClients || !ConsoleRules.readingBack(_scroll.offset)) setState(() => _frozen = null);
  }

  void _toBottom() {
    _scroll.animateTo(0, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
  }

  void _pick(CommandHint hint) {
    final text = ConsoleRules.pickedText(hint);
    _input.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
    _focus.requestFocus();
  }

  /// From the Comandos tab: back to the Console with the command in the box, keyboard open (nothing is sent).
  void _pickFromList(CommandHint hint) {
    _tabs.animateTo(0);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _pick(hint);
    });
  }

  Future<void> _send() async {
    final command = _input.text.trim();
    if (command.isEmpty) return;
    if (ref.read(printerActivityProvider(widget.config)).confirmBeforeSend) {
      final ok = await showDialog<bool>(
        context: context,
        builder: (c) => AlertDialog(
          backgroundColor: K1cColors.surface,
          title: const Text('Enviar mesmo assim?'),
          content: Text('A impressora está imprimindo. Um comando errado pode estragar a peça.\n\n$command'),
          actions: [
            TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Voltar')),
            FilledButton(onPressed: () => Navigator.pop(c, true), child: const Text('Enviar')),
          ],
        ),
      );
      if (ok != true || !mounted) return;
    }
    _input.clear();
    _focus.requestFocus();
    if (_frozen != null) _toBottom();
    await ref.read(consoleProvider(widget.config).notifier).send(command);
  }

  @override
  Widget build(BuildContext context) {
    final console = ref.watch(consoleProvider(widget.config));
    // Watched (not only read at send time) so the :9999 status behind confirmBeforeSend is live.
    final online = ref.watch(printerActivityProvider(widget.config)).reachable;
    _shown = _showAll ? console.all : console.shown;
    final lines = _frozen ?? _shown;
    if (_frozen != null) WidgetsBinding.instance.addPostFrameCallback((_) => _thawIfAtBottom());
    final suggestions = CommandSuggestions.match(_input.text, hints: console.hints, history: console.history);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Terminal'),
        bottom: TabBar(
          controller: _tabs,
          tabs: const [
            Tab(text: 'Console'),
            Tab(text: 'Comandos'),
          ],
        ),
        actions: [
          if (_tabs.index == 0) ...[
            const Text('Mostrar tudo', style: TextStyle(fontSize: 14, color: K1cColors.textSecondary)),
            Switch(
              value: _showAll,
              onChanged: (v) {
                setState(() {
                  _showAll = v;
                  _frozen = null;
                });
                if (_scroll.hasClients) _scroll.jumpTo(0);
              },
            ),
            const SizedBox(width: 8),
          ],
        ],
      ),
      body: SafeArea(
        top: false,
        child: IndexedStack(
          index: _tabs.index,
          children: [
            Column(
              children: [
                Expanded(
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      if (console.loading && lines.isEmpty)
                        const Center(child: CircularProgressIndicator())
                      else if (lines.isEmpty)
                        Center(
                          child: Text(
                            ConsoleRules.emptyMessage(storeFailed: console.storeFailed, hidden: console.hiddenCount),
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: K1cColors.textSecondary),
                          ),
                        )
                      else
                        ListView.builder(
                          controller: _scroll,
                          reverse: true,
                          padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
                          itemCount: lines.length,
                          itemBuilder: (_, i) => _LineView(lines[lines.length - 1 - i]),
                        ),
                      if (_frozen != null)
                        Positioned(
                          right: 12,
                          bottom: 12,
                          child: FloatingActionButton.small(
                            backgroundColor: K1cColors.cardHigh,
                            foregroundColor: K1cColors.textPrimary,
                            tooltip: 'Ir para o fim',
                            onPressed: _toBottom,
                            child: const Icon(Icons.arrow_downward),
                          ),
                        ),
                    ],
                  ),
                ),
                if (suggestions.isNotEmpty) _Suggestions(suggestions, onPick: _pick),
                _InputBar(controller: _input, focus: _focus, online: online, onSend: _send),
              ],
            ),
            _CommandsTab(
              console: console,
              onPick: _pickFromList,
              onStar: ref.read(consoleProvider(widget.config).notifier).toggleFavorite,
            ),
          ],
        ),
      ),
    );
  }
}

class _CommandsTab extends StatefulWidget {
  const _CommandsTab({required this.console, required this.onPick, required this.onStar});

  final ConsoleState console;
  final ValueChanged<CommandHint> onPick;
  final ValueChanged<String> onStar;

  @override
  State<_CommandsTab> createState() => _CommandsTabState();
}

class _CommandsTabState extends State<_CommandsTab> {
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = CommandCatalog.sections(widget.console.hints, favorites: widget.console.favorites, query: _search.text);
    Widget header(String text) => Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
      child: Text(text, style: const TextStyle(fontSize: 13, color: K1cColors.textSecondary)),
    );
    Widget row(CommandHint h, bool starred) => InkWell(
      onTap: () => widget.onPick(h),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 6, 4, 6),
        child: Row(
          children: [
            Expanded(child: _HintText(h)),
            IconButton(
              tooltip: starred ? 'Tirar dos favoritos' : 'Favoritar',
              onPressed: () => widget.onStar(h.name),
              icon: Icon(
                starred ? Icons.star : Icons.star_border,
                color: starred ? K1cColors.primary : K1cColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 0),
          child: TextField(
            controller: _search,
            onChanged: (_) => setState(() {}),
            autocorrect: false,
            enableSuggestions: false,
            decoration: InputDecoration(
              isDense: true,
              hintText: 'Buscar comando',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: _search.text.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Limpar',
                      icon: const Icon(Icons.close),
                      onPressed: () => setState(_search.clear),
                    ),
              filled: true,
              fillColor: K1cColors.card,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
            ),
          ),
        ),
        Expanded(
          child: s.favorites.isEmpty && s.others.isEmpty
              ? const Center(
                  child: Text('Nenhum comando', style: TextStyle(color: K1cColors.textSecondary)),
                )
              : ListView(
                  padding: const EdgeInsets.only(bottom: 16),
                  children: [
                    if (s.favorites.isNotEmpty) ...[header('Favoritos'), for (final h in s.favorites) row(h, true)],
                    if (s.others.isNotEmpty) ...[header('Todos'), for (final h in s.others) row(h, false)],
                  ],
                ),
        ),
      ],
    );
  }
}

const _mono = TextStyle(fontFamily: 'monospace', fontSize: 12.5, height: 1.35);

class _LineView extends StatelessWidget {
  const _LineView(this.line);

  final ConsoleLine line;

  @override
  Widget build(BuildContext context) {
    final t = line.time;
    String two(int n) => n.toString().padLeft(2, '0');
    final color = switch (line.kind) {
      ConsoleKind.command => K1cColors.primary,
      ConsoleKind.error => K1cColors.error,
      ConsoleKind.response => K1cColors.textPrimary,
    };
    return GestureDetector(
      onLongPress: () {
        Clipboard.setData(ClipboardData(text: line.text));
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Linha copiada')));
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 1),
        child: Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: '${two(t.hour)}:${two(t.minute)}:${two(t.second)}  ',
                style: const TextStyle(color: K1cColors.textSecondary),
              ),
              TextSpan(
                text: line.kind == ConsoleKind.command ? '› ${line.text}' : line.text,
                style: TextStyle(color: color),
              ),
            ],
          ),
          style: _mono,
        ),
      ),
    );
  }
}

/// Command name + its description: one look for the suggestions and the Comandos list.
class _HintText extends StatelessWidget {
  const _HintText(this.hint);

  final CommandHint hint;

  @override
  Widget build(BuildContext context) {
    final description = hint.description;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          hint.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: _mono.copyWith(fontSize: 14, fontWeight: FontWeight.w700),
        ),
        if (description != null && description.isNotEmpty)
          Text(
            description,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12, color: K1cColors.textSecondary),
          ),
      ],
    );
  }
}

class _Suggestions extends StatelessWidget {
  const _Suggestions(this.hints, {required this.onPick});

  final List<CommandHint> hints;
  final ValueChanged<CommandHint> onPick;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: K1cColors.card,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Divider(height: 1, color: K1cColors.divider),
          for (final h in hints)
            InkWell(
              onTap: () => onPick(h),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                child: Row(
                  children: [
                    Icon(h.fromHistory ? Icons.history : Icons.code, size: 18, color: K1cColors.textSecondary),
                    const SizedBox(width: 10),
                    Expanded(child: _HintText(h)),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _InputBar extends StatelessWidget {
  const _InputBar({required this.controller, required this.focus, required this.online, required this.onSend});

  final TextEditingController controller;
  final FocusNode focus;
  final bool online;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    final canSend = online && controller.text.trim().isNotEmpty;
    return Container(
      color: K1cColors.surface,
      padding: const EdgeInsets.fromLTRB(12, 8, 4, 8),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              focusNode: focus,
              enabled: online,
              autocorrect: false,
              enableSuggestions: false,
              // No forced caps: parameter values are case-sensitive (FAN=side_fan).
              textInputAction: TextInputAction.send,
              // Keeps the keyboard open after sending (onSubmitted would drop the focus).
              onEditingComplete: onSend,
              style: _mono.copyWith(fontSize: 15),
              decoration: InputDecoration(
                isDense: true,
                hintText: online ? 'Comando G-code' : 'Impressora sem conexão',
                filled: true,
                fillColor: K1cColors.card,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              ),
            ),
          ),
          IconButton(
            tooltip: 'Enviar',
            onPressed: canSend ? onSend : null,
            icon: Icon(Icons.send, color: canSend ? K1cColors.primary : K1cColors.textSecondary),
          ),
        ],
      ),
    );
  }
}
