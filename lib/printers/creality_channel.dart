import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:moonraker_core/util/logger.dart';
import 'package:rxdart/rxdart.dart';

import '../util/poll.dart';

/// What we read from Creality's native websocket (port 9999): only the fields Moonraker lacks (ADR 0002, 0005).
class CrealityStatus {
  const CrealityStatus({
    this.lightOn,
    this.maxBedTemp,
    this.deviceState,
    this.model,
    this.modelVersion,
    this.printLeftTime,
    this.printFileName,
    this.printState,
    this.printStateSince,
  });

  /// [printState] when the printer has no job.
  static const idleState = 0;

  /// [printState] during Creality's start sequence (home / calibration, Klipper still standby).
  static const startSequenceState = 9;

  /// [deviceState] during auto bed leveling (sticky after it ends).
  static const levelingDevice = 3;

  /// :9999 `state`, the print state machine. Observed on the K1C (2026-11-21): 0 idle, 9 Creality start sequence
  /// (home / calibration, Klipper still standby, no file name yet), 1 printing.
  final int? printState;

  /// When a push first carried the current [printState] on this connection (pushes repeating it don't refresh it; null
  /// right after a reconnect): a client the printer stopped pushing to keeps an old value, and its age is how the app
  /// tells (ticket v2/30).
  final DateTime? printStateSince;

  /// Remaining seconds computed by the printer itself (what its touch screen shows); follows speed changes at once.
  final int? printLeftTime;

  /// Absolute path of the file the printer is printing (`/usr/data/printer_data/gcodes/pasta/x.gcode`); empty when
  /// idle. Compare with Klipper's file through [isAbout].
  final String? printFileName;

  /// This status is about [klipperFilename] (Klipper's path, relative to the gcodes root): the :9999 absolute path ends
  /// with it. The base name alone dropped [printLeftTime] for files in a subfolder (ticket v2/31); the root is not
  /// fixed here because each printer reports its own.
  bool isAbout(String klipperFilename) {
    final path = printFileName;
    if (path == null || path.isEmpty || klipperFilename.isEmpty) return false;
    return path == klipperFilename || path.endsWith('/$klipperFilename');
  }

  final bool? lightOn;
  final int? maxBedTemp;

  /// Creality's own activity code. Observed on the K1C (2026-11-12): 0 idle (also while homing),
  /// 3 during auto bed leveling started from the printer screen.
  final int? deviceState;

  bool get calibrating => deviceState == levelingDevice;

  final String? model;

  /// e.g. "printer hw ver:;printer sw ver:;DWIN hw ver:CR4SU200382C13;DWIN sw ver:V1.0.0.26.20251024S;"
  final String? modelVersion;

  /// Touch-screen (DWIN) firmware, the only version the K1C reports (printer sw ver is empty).
  String? get screenFirmware => _versionField('DWIN sw ver') ?? _versionField('printer sw ver');

  String? _versionField(String key) {
    for (final part in (modelVersion ?? '').split(';')) {
      final i = part.indexOf(':');
      if (i > 0 && part.substring(0, i).trim() == key) {
        final v = part.substring(i + 1).trim();
        if (v.isNotEmpty) return v;
      }
    }
    return null;
  }

  /// The LED switched optimistically; everything else stays as last pushed.
  CrealityStatus withLight(bool on) => _copy(lightOn: on);

  /// A new connection: the values stay, but the age of [printState] is unknown until a push carries `state` again (a
  /// frozen app may have missed whole state cycles, ticket v2/30 review).
  CrealityStatus reconnected() => _copy(forgetStateAge: true);

  /// Merges one pushed message received [at] (now by default); unknown keys / non-JSON are ignored.
  CrealityStatus merge(String message, {DateTime? at}) {
    final Object? json;
    try {
      json = jsonDecode(message);
    } on FormatException {
      return this;
    }
    if (json is! Map<String, dynamic>) return this;
    final Map<String, dynamic> map = json;
    int? number(String key) => switch (map[key]) {
      final num n => n.toInt(),
      _ => null,
    };
    String? text(String key) => switch (map[key]) {
      final String t => t,
      _ => null,
    };
    final light = number('lightSw'), state = number('state'), fileName = text('printFileName');
    return _copy(
      printState: state,
      printStateSince: state != null && (state != printState || printStateSince == null) ? at ?? DateTime.now() : null,
      lightOn: light == null ? null : light != 0,
      maxBedTemp: number('maxBedTemp'),
      deviceState: number('deviceState'),
      printLeftTime: number('printLeftTime'),
      printFileName: fileName,
      model: text('model')?.trim(),
      modelVersion: text('modelVersion'),
    );
  }

  /// The one place listing every field: a null argument keeps the current value.
  CrealityStatus _copy({
    int? printState,
    DateTime? printStateSince,
    bool forgetStateAge = false,
    bool? lightOn,
    int? maxBedTemp,
    int? deviceState,
    int? printLeftTime,
    String? printFileName,
    String? model,
    String? modelVersion,
  }) => CrealityStatus(
    printState: printState ?? this.printState,
    printStateSince: forgetStateAge ? null : printStateSince ?? this.printStateSince,
    lightOn: lightOn ?? this.lightOn,
    maxBedTemp: maxBedTemp ?? this.maxBedTemp,
    deviceState: deviceState ?? this.deviceState,
    printLeftTime: printLeftTime ?? this.printLeftTime,
    printFileName: printFileName ?? this.printFileName,
    model: model ?? this.model,
    modelVersion: modelVersion ?? this.modelVersion,
  );
}

/// Commands understood by :9999 (ADR 0005). Each frame copies a real capture, key order included: the firmware
/// ignores enableSelfTest when opGcodeFile comes first.
abstract final class CrealityCommands {
  /// Starts a print like Creality Print does (ticket v2/20): through the firmware's own start sequence, which runs the
  /// automatic bed calibration when [calibrate] ("Calibrar antes de imprimir" / enableSelfTest).
  static String print(String absolutePath, {required bool calibrate}) => jsonEncode({
    'method': 'set',
    // Key order matters: a K1C capture (OrcaSlicer #16695) sends enableSelfTest FIRST; with opGcodeFile first the
    // printer started without calibrating (2026-11-21, enableSelfTest stayed 0 in its status).
    'params': {'enableSelfTest': calibrate ? 1 : 0, 'opGcodeFile': 'printprt:$absolutePath'},
  });

  static String light(bool on) => jsonEncode({
    'method': 'set',
    'params': {'lightSw': on ? 1 : 0},
  });
}

/// Connection to `ws://<host>:9999`: status, LED and print start (ticket v2/20).
class CrealityChannel {
  CrealityChannel(
    this.host, {
    this.port = 9999,
    this.connectTimeout = const Duration(seconds: 8),
    this.retryDelay = const Duration(seconds: 5),
  });

  final String host;
  final int port;
  final Duration connectTimeout;
  final Duration retryDelay;
  final _status = BehaviorSubject<CrealityStatus>.seeded(const CrealityStatus());
  WebSocket? _socket;
  Timer? _retry;
  bool _disposed = false;

  Stream<CrealityStatus> get status => _status.stream;

  void start() => _connect();

  /// Bumped by every connect, reconnect and dispose: a socket from an older generation is closed on arrival.
  int _generation = 0;

  /// One connection at a time (ticket v2/20). A connect that outlives [connectTimeout], or that is overtaken by
  /// reconnect()/dispose(), still completes later; that late socket is closed at once instead of being left open
  /// unread. On the S24 such orphans piled up (CLOSE_WAIT with up to 255 KB unread) and the printer's :9999 server
  /// then stalled new connections, so the live channel was down when "Imprimir" was tapped.
  Future<void> _connect() async {
    if (_disposed) return;
    final generation = ++_generation;
    final pending = WebSocket.connect('ws://$host:$port');
    try {
      final socket = await pending.timeout(connectTimeout);
      if (_disposed || generation != _generation) {
        await socket.close();
        return;
      }
      socket.pingInterval = const Duration(seconds: 15);
      _socket = socket;
      if (!_status.isClosed) _status.add(_status.value.reconnected());
      socket.listen(
        (m) {
          if (m is String && !_status.isClosed) _status.add(_status.value.merge(m));
        },
        onDone: () {
          if (identical(_socket, socket)) _scheduleRetry();
        },
        onError: (_) {
          if (identical(_socket, socket)) _scheduleRetry();
        },
        cancelOnError: true,
      );
    } catch (e) {
      // The connect itself keeps running after a timeout: close whatever it produces.
      unawaited(pending.then((late) => late.close(), onError: (_) {}));
      if (_disposed || generation != _generation) return;
      talker.warning('[CrealityChannel $host] connect failed: $e');
      _scheduleRetry();
    }
  }

  void _scheduleRetry() {
    _socket = null;
    if (_disposed) return;
    _retry?.cancel();
    _retry = Timer(retryDelay, _connect);
  }

  /// Drops the socket and connects again (e.g. app back from background).
  void reconnect() {
    if (_disposed) return;
    _retry?.cancel();
    final old = _socket;
    _socket = null;
    old?.close();
    _connect(); // a connect still in flight belongs to an older generation now: closed when it lands
  }

  bool get isConnected => _socket != null;

  /// Waits up to [limit] for the channel to be up (reconnecting at once if it is waiting to retry).
  Future<bool> waitConnected(Duration limit) async {
    if (_socket == null && !_disposed && (_retry?.isActive ?? false)) {
      _retry!.cancel();
      _connect(); // don't sit out the retry delay
    }
    await pollUntil(() => _socket != null || _disposed, limit, every: const Duration(milliseconds: 50));
    return _socket != null;
  }

  /// Returns false when the channel is not connected (nothing sent).
  bool startPrint(String absolutePath, {required bool calibrate}) {
    final socket = _socket;
    if (socket == null) return false;
    socket.add(CrealityCommands.print(absolutePath, calibrate: calibrate));
    return true;
  }

  /// Returns false when the channel is not connected.
  bool setLight(bool on) {
    final socket = _socket;
    if (socket == null) return false;
    socket.add(CrealityCommands.light(on));
    // Optimistic; the printer's next push confirms it.
    if (!_status.isClosed) _status.add(_status.value.withLight(on));
    return true;
  }

  Future<void> dispose() async {
    _disposed = true;
    _generation++;
    _retry?.cancel();
    await _socket?.close();
    await _status.close();
  }
}
