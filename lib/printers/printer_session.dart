import 'dart:async';

import 'package:moonraker_core/data/dto/files/gcode_file.dart';
import 'package:moonraker_core/network/json_rpc_client.dart';
import 'package:moonraker_core/util/logger.dart';
import 'package:rxdart/rxdart.dart';

import '../files/gcode_files.dart';
import 'console.dart';
import 'device_info.dart';
import 'printer_config.dart';
import 'printer_snapshot.dart';
import 'snapshot_assembler.dart';

export 'printer_snapshot.dart';

/// Live connection to one printer's Moonraker (nexusp). Owns the websocket,
/// keeps reconnecting while alive, and publishes [PrinterSnapshot]s.
class PrinterSession {
  PrinterSession(this.config);

  static const appVersion = '1.0.0';

  final PrinterConfig config;

  /// No live printer state for this long while not in a "known" state → rebuild the socket.
  /// Android suspends backgrounded apps and the websocket dies without a close event.
  static const staleAfter = Duration(seconds: 20);

  late JsonRpcClient _client;
  DateTime _lastProgress = DateTime.now();
  final _snapshots = BehaviorSubject<PrinterSnapshot>.seeded(const PrinterSnapshot(PrinterLink.connecting));
  StreamSubscription<ClientState>? _stateSub;
  Timer? _watchdog;
  Timer? _klippyRetry;
  bool _initializing = false;
  bool _disposed = false;

  Stream<PrinterSnapshot> get snapshots => _snapshots.stream;

  /// Waits for the websocket before a one-shot read (files, device info), instead of failing while connecting.
  Future<PrinterSnapshot> untilReachable({required Duration timeout}) => snapshots.untilReachable(timeout: timeout);

  final _assembler = SnapshotAssembler();

  final _fileListChanged = StreamController<void>.broadcast();

  /// Fires on Moonraker's `notify_filelist_changed` (upload, delete, rename — from any client).
  Stream<void> get fileListChanged => _fileListChanged.stream;

  PrinterSnapshot get current => _assembler.current;

  final _gcodeResponses = StreamController<ConsoleLine>.broadcast();

  /// Klipper console output as it happens (`notify_gcode_response`), for the Terminal (ticket v2/27).
  Stream<ConsoleLine> get gcodeResponses => _gcodeResponses.stream;

  void start() {
    _attachClient();
    _watchdog = Timer.periodic(const Duration(seconds: 5), (_) => _checkHealth());
  }

  /// Drops the current websocket and connects again from scratch.
  void reconnect() {
    if (_disposed) return;
    talker.info('[PrinterSession ${config.host}] reconnecting');
    final old = _client;
    _stateSub?.cancel();
    _klippyRetry?.cancel();
    _initializing = false;
    old.dispose();
    _apply(_assembler.link(PrinterLink.connecting, DateTime.now()));
    _attachClient();
  }

  void _checkHealth() {
    if (_disposed) return;
    if (_client.curState case ClientState.disconnected || ClientState.error) {
      _client.ensureConnection();
      return;
    }
    final known = current.link.reachable;
    if (!known && DateTime.now().difference(_lastProgress) > staleAfter) reconnect();
  }

  void _attachClient() {
    _lastProgress = DateTime.now();
    _client = JsonRpcClient(uri: config.moonrakerWebsocket, timeout: const Duration(seconds: 10));
    _client.addMethodListener(_onStatusUpdate, 'notify_status_update');
    _client.addMethodListener((_) => _initPrinter(), 'notify_klippy_ready');
    _client.addMethodListener(
      (_) => _apply(_assembler.link(PrinterLink.klippyNotReady, DateTime.now())),
      'notify_klippy_shutdown',
    );
    _client.addMethodListener(
      (_) => _apply(_assembler.link(PrinterLink.klippyNotReady, DateTime.now())),
      'notify_klippy_disconnected',
    );
    _client.addMethodListener((_) {
      if (!_fileListChanged.isClosed) _fileListChanged.add(null);
    }, 'notify_filelist_changed');
    _client.addMethodListener((m) {
      final params = m['params'];
      if (params is! List || _gcodeResponses.isClosed) return;
      for (final p in params.whereType<String>()) {
        _gcodeResponses.add(ConsoleLine.response(p, DateTime.now()));
      }
    }, 'notify_gcode_response');

    _stateSub = _client.stateStream.listen((state) {
      switch (state) {
        case ClientState.connected:
          _client.identifyConnection(appVersion, null).whenComplete(_initPrinter);
        case ClientState.connecting:
          _apply(_assembler.clientConnecting(DateTime.now()));
        case ClientState.disconnected || ClientState.error:
          _apply(_assembler.link(PrinterLink.offline, DateTime.now()));
      }
    });

    _client.openChannel();
  }

  /// Sends a G-code script through Moonraker. Used from stage 2 on.
  Future<void> gcode(String script) =>
      _client.sendJRpcMethod('printer.gcode.script', params: {'script': script}, timeout: Duration.zero);

  /// The last [count] console lines Moonraker kept (`server.gcode_store`), oldest first (ticket v2/27).
  Future<List<ConsoleLine>> gcodeStore(int count) async {
    final resp = await _client.sendJRpcMethod('server.gcode_store', params: {'count': count});
    final entries = (resp.result['gcode_store'] as List?) ?? const [];
    return [for (final e in entries.whereType<Map>()) ConsoleLine.fromStore(e.cast<String, dynamic>())];
  }

  /// Extended commands the printer reports with a description (`printer.gcode.help`), for the Terminal suggestions.
  Future<List<CommandHint>> gcodeHelp() async =>
      CommandHints.fromHelp((await _client.sendJRpcMethod('printer.gcode.help')).result);

  /// Read-only details for "Informações do dispositivo"; each call is optional (nexusp varies).
  Future<DeviceInfoRaw> info() async {
    Future<Map<String, dynamic>?> get(String method, [String? key, Map<String, dynamic>? params]) async {
      try {
        final Map<String, dynamic> m = (await _client.sendJRpcMethod(method, params: params)).result;
        final inner = key == null ? m : m[key];
        return inner is Map ? inner.cast<String, dynamic>() : null;
      } catch (e) {
        talker.warning('[PrinterSession ${config.host}] $method unavailable: $e');
        return null;
      }
    }

    return DeviceInfoRaw(
      printerInfo: await get('printer.info'),
      serverInfo: await get('server.info'),
      systemInfo: await get('machine.system_info', 'system_info'),
      historyTotals: await get('server.history.totals', 'job_totals'),
      diskUsage: await get('server.files.get_directory', 'disk_usage', {'path': GcodeFiles.root}),
    );
  }

  /// Finished and running jobs that ended after [since] (epoch s), oldest first.
  Future<List<Map<String, dynamic>>> historySince(double since) async {
    final resp = await _client.sendJRpcMethod(
      'server.history.list',
      params: {'since': since, 'order': 'asc', 'limit': 200},
      timeout: const Duration(seconds: 15),
    );
    return ((resp.result['jobs'] as List?) ?? const []).cast<Map<String, dynamic>>();
  }

  /// Latest history jobs, newest first (a running job shows as in_progress with end_time -1).
  Future<List<Map<String, dynamic>>> recentJobs() async {
    final resp = await _client.sendJRpcMethod('server.history.list', params: {'order': 'desc', 'limit': 5});
    return ((resp.result['jobs'] as List?) ?? const []).cast<Map<String, dynamic>>();
  }

  /// `gcodes` root with slicer metadata (one call; nexusp supports `extended`).
  Future<List<GCodeFile>> listGcodes() async {
    final resp = await _client.sendJRpcMethod(
      'server.files.get_directory',
      params: {'path': GcodeFiles.root, 'extended': true},
      timeout: const Duration(seconds: 15),
    );
    return GcodeFiles.fromDirectory(resp.result);
  }

  String? _gcodesRoot;

  /// A JSON-RPC method that answers a LIST (server.files.roots…): moonraker_core's RpcResponse.result is always a map,
  /// so its client wraps lists as {'list': [...]}. Read them through here.
  static List<Map<String, dynamic>> listResult(Map<String, dynamic> result) =>
      ((result['list'] as List?) ?? const []).cast<Map<String, dynamic>>();

  /// Absolute path of the gcodes folder on the printer (server.files.roots), cached (ticket v2/20).
  Future<String?> gcodesRootPath() async {
    if (_gcodesRoot != null) return _gcodesRoot;
    final resp = await _client.sendJRpcMethod('server.files.roots');
    final roots = listResult(resp.result);
    return _gcodesRoot = GcodeFiles.gcodesRootPath(roots);
  }

  /// Moonraker start: skips Creality's start sequence (no automatic bed calibration). Fallback only (ticket v2/20).
  Future<void> startPrint(GCodeFile file) =>
      _client.sendJRpcMethod('printer.print.start', params: {'filename': file.pathForPrint});

  Future<void> deleteGcode(GCodeFile file) =>
      _client.sendJRpcMethod('server.files.delete_file', params: {'path': '${GcodeFiles.root}/${file.pathForPrint}'});

  Future<void> renameGcode(GCodeFile file, String newName) => _client.sendJRpcMethod(
    'server.files.move',
    params: {'source': '${GcodeFiles.root}/${file.pathForPrint}', 'dest': '${GcodeFiles.root}/$newName'},
  );

  Future<void> _initPrinter() async {
    if (_initializing || _disposed) return;
    _initializing = true;
    _klippyRetry?.cancel();
    try {
      final info = await _client.sendJRpcMethod('server.info');
      final klippyState = info.result['klippy_state'] as String?;
      if (klippyState != 'ready') {
        _apply(_assembler.link(PrinterLink.klippyNotReady, DateTime.now(), message: klippyState));
        _klippyRetry = Timer(const Duration(seconds: 3), _initPrinter);
        return;
      }

      final list = await _client.sendJRpcMethod('printer.objects.list');
      final objects = (list.result['objects'] as List).cast<String>();
      final resp = await _client.sendJRpcMethod(
        'printer.objects.subscribe',
        params: {'objects': SnapshotAssembler.subscribeQuery(objects)},
      );
      _apply(_assembler.subscribed(objects, resp.result['status'] as Map<String, dynamic>, DateTime.now()));
    } catch (e, s) {
      talker.error('[PrinterSession ${config.host}] init failed', e, s);
      _klippyRetry = Timer(const Duration(seconds: 3), _initPrinter);
    } finally {
      _initializing = false;
    }
  }

  void _onStatusUpdate(Map<String, dynamic> message) {
    final params = message['params'] as List?;
    if (params == null || params.isEmpty) return;
    final status = params.first;
    if (status is Map<String, dynamic>) _apply(_assembler.statusUpdate(status, DateTime.now()));
  }

  Future<void> _fetchMetadata(String filename) async {
    try {
      final resp = await _client.sendJRpcMethod('server.files.metadata', params: {'filename': filename});
      _apply(_assembler.metadataFetched(filename, resp.result, DateTime.now()));
    } catch (e) {
      talker.warning('[PrinterSession ${config.host}] no metadata for $filename: $e');
      _assembler.metadataFailed(filename, DateTime.now());
    }
  }

  void _apply(AssemblerStep step) {
    final fetch = step.metadataToFetch;
    if (fetch != null) unawaited(_fetchMetadata(fetch));
    final snapshot = step.snapshot;
    if (snapshot == null) return;
    if (snapshot.link != PrinterLink.connecting) _lastProgress = DateTime.now();
    if (!_snapshots.isClosed) _snapshots.add(snapshot);
  }

  Future<void> dispose() async {
    _disposed = true;
    _watchdog?.cancel();
    _klippyRetry?.cancel();
    await _stateSub?.cancel();
    await _client.dispose();
    await _snapshots.close();
    await _fileListChanged.close();
    await _gcodeResponses.close();
  }
}
