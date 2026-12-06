import 'dart:collection';

import 'package:moonraker_core/data/dto/console/gcode_store_entry.dart';

/// Terminal (G-code console) logic, ticket v2/27: what a console line is, which lines are noise, and the command
/// suggestions shown above the input box.

enum ConsoleKind { command, response, error }

class ConsoleLine {
  const ConsoleLine(this.text, this.kind, this.time, {this.local = false});

  ConsoleLine.command(String text, DateTime time) : this(text, ConsoleKind.command, time);

  /// An error written by the app itself (no echo from Klipper); never in the printer's store, so it is left out
  /// when lining the log up with `server.gcode_store` (ticket v2/29).
  ConsoleLine.local(String text, DateTime time) : this(text, ConsoleKind.error, time, local: true);

  /// A Klipper response; `!!` marks an error (e.g. "!! Must home axis first").
  ConsoleLine.response(String text, DateTime time) : this(text, _kindOf(text), time);

  /// One `server.gcode_store` entry: `{message, time (epoch s), type: command|response}`.
  factory ConsoleLine.fromStore(Map<String, dynamic> entry) {
    final text = entry['message'] is String ? entry['message'] as String : '';
    final t = entry['time'];
    final time = t is num ? DateTime.fromMillisecondsSinceEpoch((t * 1000).round()) : DateTime.now();
    return entry['type'] == 'command' ? ConsoleLine.command(text, time) : ConsoleLine.response(text, time);
  }

  final String text;
  final ConsoleKind kind;
  final DateTime time;
  final bool local;

  static ConsoleKind _kindOf(String text) => text.startsWith('!!') ? ConsoleKind.error : ConsoleKind.response;
}

/// Lines hidden unless "Mostrar tudo" is on. The K1C firmware floods the console with pressure-probe debug
/// (`// [PRES_DATA_CH1_SRC_WAVE][...]`, `// [DEBUG]...`, `// probe at X,Y is z=...`): almost all of its last 1000
/// lines (docs/printer-facts.md). Anything not recognised here is shown, so a new kind of line is never lost.
abstract final class ConsoleFilter {
  static final _debugTag = RegExp(r'^//\s*\[[A-Z0-9_]+\]');
  static final _probeAt = RegExp(r'^//\s*probe at ');

  static bool isNoise(String text) =>
      GCodeStoreEntry.temperatureResponsePattern.hasMatch(text) ||
      _debugTag.hasMatch(text) ||
      _probeAt.hasMatch(text) ||
      text.startsWith('_');
}

/// The lines kept in memory for the Terminal screen, oldest first. Useful lines and noise have separate caps
/// (ticket v2/29): the firmware's debug flood fills its 1000 lines in seconds mid-print and must not push the user's
/// commands and their answers out.
class ConsoleLog {
  ConsoleLog({this.maxShown = 1000, this.maxNoise = 1000});

  final int maxShown;
  final int maxNoise;
  final _shown = ListQueue<(int, ConsoleLine)>();
  final _noise = ListQueue<(int, ConsoleLine)>();
  int _seq = 0;

  /// What the screen shows by default.
  List<ConsoleLine> get shown => [for (final e in _shown) e.$2];

  /// Every line in arrival order ("Mostrar tudo").
  List<ConsoleLine> get all {
    final out = <ConsoleLine>[];
    final a = _shown.iterator, b = _noise.iterator;
    var hasA = a.moveNext(), hasB = b.moveNext();
    while (hasA || hasB) {
      if (hasA && (!hasB || a.current.$1 < b.current.$1)) {
        out.add(a.current.$2);
        hasA = a.moveNext();
      } else {
        out.add(b.current.$2);
        hasB = b.moveNext();
      }
    }
    return out;
  }

  int get hiddenCount => _noise.length;

  void add(ConsoleLine line) {
    final (queue, max) = ConsoleFilter.isNoise(line.text) ? (_noise, maxNoise) : (_shown, maxShown);
    queue.add((_seq++, line));
    if (queue.length > max) queue.removeFirst();
  }

  void addAll(Iterable<ConsoleLine> lines) => lines.forEach(add);

  /// Texts of the last [n] lines that came from the printer (the app's own lines skipped), to find where the
  /// printer's store and this log overlap.
  List<String> knownTail(int n) {
    final printer = [
      for (final l in all)
        if (!l.local) l.text,
    ];
    return printer.sublist(printer.length > n ? printer.length - n : 0);
  }
}

/// Lining up `server.gcode_store` with what the screen already has (ticket v2/29). Matched by position (runs of
/// text), not by "seen this text": a genuinely repeated line (`ok`, the same error twice) is kept.
abstract final class ConsoleMerge {
  /// Lines compared to find the overlap. Long enough that a run of repeated `ok`s does not line up by accident with
  /// the debug flood around it, short enough to fit any store window.
  static const tail = 10;

  /// The [store] lines after the latest place where [knownTail] appears in it. No overlap (the gap was longer than the
  /// store window, or nothing known yet) → the whole store.
  static List<ConsoleLine> afterOverlap(List<String> knownTail, List<ConsoleLine> store) {
    final m = knownTail.length;
    if (m == 0) return store;
    for (var end = store.length; end >= m; end--) {
      var same = true;
      for (var k = 0; k < m && same; k++) {
        same = store[end - m + k].text == knownTail[k];
      }
      if (same) return store.sublist(end);
    }
    return store;
  }

  /// Live lines buffered while the store was being read: the first ones may already be its last ones. Drops the
  /// longest prefix of [pending] that equals a suffix of [store].
  static List<ConsoleLine> skipAlreadyStored(List<ConsoleLine> store, List<ConsoleLine> pending) {
    for (var j = pending.length < store.length ? pending.length : store.length; j > 0; j--) {
      var same = true;
      for (var k = 0; k < j && same; k++) {
        same = store[store.length - j + k].text == pending[k].text;
      }
      if (same) return pending.sublist(j);
    }
    return pending;
  }

  /// Klipper answers a failed `printer.gcode.script` twice: the RPC error and a `!! msg` console line. True when the
  /// console line already arrived among [liveSince] (the live lines since the command was sent).
  static bool echoed(Iterable<ConsoleLine> liveSince, String msg) =>
      liveSince.any((l) => l.kind == ConsoleKind.error && l.text.contains(msg));
}

/// Terminal screen decisions (ticket v2/29: out of the widgets).
abstract final class ConsoleRules {
  /// Text put in the box for a picked suggestion or list row: a command name gets a space for its parameters; a past
  /// command line is put back as it was.
  static String pickedText(CommandHint hint) => hint.name.contains(' ') ? hint.name : '${hint.name} ';

  static String emptyMessage({required bool storeFailed, required int hidden}) => storeFailed
      ? 'Não foi possível ler o console da impressora'
      : hidden > 0
      ? '$hidden linhas de debug e temperatura escondidas.\nAtive "Mostrar tudo" para ver.'
      : 'Nada no console ainda';

  /// The list is reversed (offset 0 = newest line). Past this, the user is reading back: the shown lines freeze so
  /// the flood does not move the text under their finger.
  static bool readingBack(double offset) => offset > 40;
}

/// Klipper reads command names without case (`g28` = `G28`): every comparison of names goes through here.
extension type const CommandKey._(String _upper) {
  CommandKey(String name) : this._(name.trim().split(' ').first.toUpperCase());
}

/// A command offered as a suggestion: its name (or a whole past command line) and a short description.
class CommandHint {
  const CommandHint(this.name, this.description, {this.fromHistory = false});

  final String name;
  final String? description;
  final bool fromHistory;
}

abstract final class CommandHints {
  /// `printer.gcode.help`: `{COMMAND: description}`, sorted by name.
  static List<CommandHint> fromHelp(Map<String, dynamic> help) =>
      [for (final e in help.entries) CommandHint(e.key, e.value is String ? e.value as String : null)]
        ..sort((a, b) => a.name.compareTo(b.name));
}

abstract final class CommandSuggestions {
  static const limit = 5;

  /// Klipper's own G-codes (not per model): `printer.gcode.help` lists only the extended commands, not these.
  static const standard = [
    CommandHint('G0', 'Movimento rápido'),
    CommandHint('G1', 'Movimento linear (X Y Z E F)'),
    CommandHint('G4', 'Pausa (P = milissegundos)'),
    CommandHint('G28', 'Home dos eixos'),
    CommandHint('G90', 'Coordenadas absolutas'),
    CommandHint('G91', 'Coordenadas relativas'),
    CommandHint('G92', 'Define a posição atual'),
    CommandHint('M18', 'Desliga os motores'),
    CommandHint('M82', 'Extrusora absoluta'),
    CommandHint('M83', 'Extrusora relativa'),
    CommandHint('M84', 'Desliga os motores'),
    CommandHint('M104', 'Temperatura do bico (S)'),
    CommandHint('M105', 'Lê as temperaturas'),
    CommandHint('M106', 'Ventilador de extrusão (S 0-255)'),
    CommandHint('M107', 'Desliga o ventilador de extrusão'),
    CommandHint('M109', 'Temperatura do bico e espera (S)'),
    CommandHint('M112', 'Parada de emergência'),
    CommandHint('M114', 'Posição atual'),
    CommandHint('M115', 'Versão do firmware'),
    CommandHint('M117', 'Mensagem no visor'),
    CommandHint('M140', 'Temperatura da mesa (S)'),
    CommandHint('M190', 'Temperatura da mesa e espera (S)'),
    CommandHint('M204', 'Aceleração (S)'),
    CommandHint('M220', 'Velocidade em % (S)'),
    CommandHint('M221', 'Fluxo em % (S)'),
    CommandHint('M400', 'Espera os movimentos acabarem'),
  ];

  /// The printer's commands plus [standard]; a command the printer describes keeps the printer's text.
  static List<CommandHint> withStandard(List<CommandHint> printer) {
    final names = {for (final h in printer) CommandKey(h.name)};
    return [...printer, ...standard.where((h) => !names.contains(CommandKey(h.name)))];
  }

  /// Suggestions for the text typed so far. Only while the first word is being typed (a space means parameters).
  /// Order: prefix matches, then contains; within each, past commands (newest first) before known commands (sorted).
  /// Matching looks at the command name only, also for past command lines (their parameters are not searched).
  static List<CommandHint> match(String input, {required List<CommandHint> hints, required List<String> history}) {
    final typed = input.trimLeft();
    if (typed.isEmpty || typed.contains(' ')) return const [];
    final q = typed.toUpperCase();
    final describe = {for (final h in hints) CommandKey(h.name): h.description};

    final past = [for (final c in history) CommandHint(c, describe[CommandKey(c)], fromHistory: true)];
    final known = [...hints]..sort((a, b) => a.name.compareTo(b.name));

    final out = <CommandHint>[];
    final seen = <String>{};
    void take(Iterable<CommandHint> from, bool Function(String upperName) test) {
      for (final h in from) {
        final line = h.name.toUpperCase();
        final name = CommandKey(h.name) as String;
        if (h.name == typed || seen.contains(line) || !test(name)) continue;
        seen.add(line);
        out.add(h);
      }
    }

    take(past, (u) => u.startsWith(q));
    take(known, (u) => u.startsWith(q));
    take(past, (u) => u.contains(q));
    take(known, (u) => u.contains(q));
    return out.take(limit).toList();
  }
}

abstract final class CommandHistory {
  static const max = 50;

  /// Adds [command] as the newest entry; an older copy (any case) is dropped.
  static List<String> push(List<String> history, String command) {
    final c = command.trim();
    if (c.isEmpty) return history;
    // Whole lines compared (SET_FAN_SPEED with other parameters is another entry), without case.
    return [c, ...history.where((h) => h.toUpperCase() != c.toUpperCase())].take(max).toList();
  }
}

/// The Terminal's "Comandos" tab (ticket v2/28): favourites pinned on top, then every other command.
abstract final class CommandCatalog {
  /// Favourites in the order they were starred (kept even if the printer stopped reporting them), then the rest by
  /// name; both filtered by [query] over name and description.
  static ({List<CommandHint> favorites, List<CommandHint> others}) sections(
    List<CommandHint> hints, {
    required List<String> favorites,
    required String query,
  }) {
    final q = query.trim().toUpperCase();
    bool matches(CommandHint h) =>
        q.isEmpty || h.name.toUpperCase().contains(q) || (h.description?.toUpperCase().contains(q) ?? false);
    final byKey = {for (final h in hints) CommandKey(h.name): h};
    final favKeys = {for (final f in favorites) CommandKey(f)};
    final favHints = [for (final f in favorites) byKey[CommandKey(f)] ?? CommandHint(f, null)];
    return (
      favorites: [
        for (final h in favHints)
          if (matches(h)) h,
      ],
      others: [
        for (final h in [...hints]..sort((a, b) => a.name.compareTo(b.name)))
          if (!favKeys.contains(CommandKey(h.name)) && matches(h)) h,
      ],
    );
  }

  static List<String> toggleFavorite(List<String> favorites, String name) {
    final key = CommandKey(name);
    return favorites.any((f) => CommandKey(f) == key)
        ? [...favorites.where((f) => CommandKey(f) != key)]
        : [...favorites, name];
  }
}
