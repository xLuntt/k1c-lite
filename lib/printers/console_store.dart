import 'dart:async';
import 'dart:collection';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moonraker_core/util/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'command_runner.dart';
import 'console.dart';
import 'printer_config.dart';
import 'printer_providers.dart';
import 'printer_session.dart';

/// What the Terminal screen shows (tickets v2/27, v2/29).
class ConsoleState {
  const ConsoleState({
    this.all = const [],
    this.shown = const [],
    this.hints = CommandSuggestions.standard,
    this.history = const [],
    this.favorites = const [],
    this.loading = true,
    this.storeFailed = false,
  });

  /// Every line in arrival order ("Mostrar tudo").
  final List<ConsoleLine> all;

  /// Lines without the firmware's debug and temperature reports (default view).
  final List<ConsoleLine> shown;
  int get hiddenCount => all.length - shown.length;

  /// The printer's commands plus Klipper's standard G-codes.
  final List<CommandHint> hints;

  /// Commands sent from this phone to this printer, newest first.
  final List<String> history;

  /// Commands starred on the "Comandos" tab, in the order starred (ticket v2/28).
  final List<String> favorites;
  final bool loading;

  /// `server.gcode_store` could not be read; live lines still arrive, and it is read again on reconnect.
  final bool storeFailed;

  ConsoleState copyWith({
    ConsoleLog? log,
    List<CommandHint>? hints,
    List<String>? history,
    List<String>? favorites,
    bool? loading,
    bool? storeFailed,
  }) => ConsoleState(
    all: log?.all ?? all,
    shown: log?.shown ?? shown,
    hints: hints ?? this.hints,
    history: history ?? this.history,
    favorites: favorites ?? this.favorites,
    loading: loading ?? this.loading,
    storeFailed: storeFailed ?? this.storeFailed,
  );
}

/// Console of one printer while the Terminal screen is open: the last lines Moonraker kept, then live ones. Each
/// time the link comes back (first open, offline → online, the app back from a freeze) the store is read again and
/// lined up with what is already shown (ticket v2/29).
class ConsoleNotifier extends Notifier<ConsoleState> {
  ConsoleNotifier(this.config);

  final PrinterConfig config;

  /// Store lines read per sync: covers a few minutes of normal output (the firmware's debug flood mid-print fills it
  /// in seconds; then older lines are simply not back-filled).
  static const storeCount = 200;

  /// Klipper broadcasts the `!! msg` of a failed command right before answering the RPC; give it this long to arrive
  /// before the app writes the error itself.
  static const echoWait = Duration(milliseconds: 1500);

  /// Without a link for this long after opening, the screen stops showing the spinner (the sync runs on reconnect).
  static const firstLoadTimeout = Duration(seconds: 15);

  String get _historyKey => 'terminal.history.${config.id}';
  String get _favoritesKey => 'terminal.favorites.${config.id}';

  ConsoleLog _log = ConsoleLog();

  /// Live lines (and commands sent) held while the store is read, so they land after it in order.
  List<ConsoleLine>? _pending;

  /// The last live lines received, whatever the buffering: where the `!! msg` echo of a failed send is looked for.
  final _recentLive = ListQueue<ConsoleLine>();
  int _liveCount = 0;

  late PrinterSession _session;
  late Future<void> _saved;
  int _generation = 0;
  bool _reachable = false;
  bool _syncing = false;

  bool _alive(int generation) => ref.mounted && generation == _generation;

  @override
  ConsoleState build() {
    _session = ref.watch(printerSessionProvider(config));
    final generation = ++_generation;
    _log = ConsoleLog();
    _pending = null;
    _reachable = false;
    _syncing = false;
    _recentLive.clear();

    final lines = _session.gcodeResponses.listen(_onLive);
    final links = _session.snapshots.listen((s) {
      final reachable = s.link.reachable;
      if (reachable && !_reachable) unawaited(_sync(generation));
      _reachable = reachable;
    });
    final firstLoad = Timer(firstLoadTimeout, () {
      if (_alive(generation) && state.loading) state = state.copyWith(loading: false, storeFailed: true);
    });
    ref.onDispose(() {
      lines.cancel();
      links.cancel();
      firstLoad.cancel();
    });
    _saved = _readSaved(generation);
    return const ConsoleState();
  }

  Future<void> _readSaved(int generation) async {
    final prefs = await SharedPreferences.getInstance();
    if (!_alive(generation)) return;
    state = state.copyWith(
      history: prefs.getStringList(_historyKey) ?? const [],
      favorites: prefs.getStringList(_favoritesKey) ?? const [],
    );
  }

  void _onLive(ConsoleLine line) {
    _recentLive.add(line);
    _liveCount++;
    if (_recentLive.length > 100) _recentLive.removeFirst();
    _append(line);
  }

  void _append(ConsoleLine line) {
    final pending = _pending;
    if (pending != null) {
      pending.add(line);
      return;
    }
    _log.add(line);
    state = state.copyWith(log: _log);
  }

  Future<void> _sync(int generation) async {
    if (_syncing) return;
    _syncing = true;
    _pending ??= [];
    List<ConsoleLine>? stored;
    List<CommandHint>? hints;
    try {
      stored = await _session.gcodeStore(storeCount);
    } catch (e) {
      talker.warning('[Console ${config.host}] gcode_store unavailable: $e');
    }
    try {
      hints = CommandSuggestions.withStandard(await _session.gcodeHelp());
    } catch (e) {
      talker.warning('[Console ${config.host}] gcode help unavailable: $e');
    }
    if (!_alive(generation)) return;
    final pending = _pending ?? const <ConsoleLine>[];
    if (stored != null) {
      _log.addAll(ConsoleMerge.afterOverlap(_log.knownTail(ConsoleMerge.tail), stored));
      _log.addAll(ConsoleMerge.skipAlreadyStored(stored, pending));
    } else {
      _log.addAll(pending);
    }
    _pending = null;
    _syncing = false;
    state = state.copyWith(log: _log, hints: hints, loading: false, storeFailed: stored == null && _log.all.isEmpty);
  }

  Future<void> toggleFavorite(String name) async {
    final generation = _generation;
    await _saved; // never write over the saved list before it was read
    if (!_alive(generation)) return;
    final favorites = CommandCatalog.toggleFavorite(state.favorites, name);
    state = state.copyWith(favorites: favorites);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_favoritesKey, favorites);
  }

  /// Sends [command] typed by the user through [CommandRunner] without a predicate (ticket v2/33): the 90 s cap and
  /// the failure cause. Klipper echoes its errors as `!! ...` lines; when that echo does not come (no connection, no
  /// answer, a firmware that only answers the RPC), the app writes the cause itself. The states are the snapshots
  /// alone: with no predicate only the link is read.
  Future<void> send(String command) async {
    final c = command.trim();
    if (c.isEmpty) return;
    final generation = _generation;
    _append(ConsoleLine.command(c, DateTime.now()));
    final liveBefore = _liveCount;
    unawaited(_remember(c, generation));
    final outcome = await CommandRunner.run(c, send: _session.gcode, states: _session.snapshots.map(PrinterNow.new));
    final cause = outcome.cause;
    if (cause == null) return;
    if (outcome.fromKlipper) await Future<void>.delayed(echoWait);
    if (!_alive(generation)) return;
    final since = _recentLive.skip(_recentLive.length - (_liveCount - liveBefore).clamp(0, _recentLive.length));
    if (!ConsoleMerge.echoed(since, cause)) _append(ConsoleLine.local('!! $cause', DateTime.now()));
  }

  Future<void> _remember(String command, int generation) async {
    await _saved; // never write over the saved history before it was read
    if (!_alive(generation)) return;
    final history = CommandHistory.push(state.history, command);
    state = state.copyWith(history: history);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_historyKey, history);
  }
}

final consoleProvider = NotifierProvider.autoDispose.family<ConsoleNotifier, ConsoleState, PrinterConfig>(
  ConsoleNotifier.new,
);
