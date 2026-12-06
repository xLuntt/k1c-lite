import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:k1c_lite/printers/creality_channel.dart';
import 'package:moonraker_core/util/logger.dart';

/// A :9999 stand-in whose WebSocket handshake can be slower than the client's timeout (ticket v2/20: on the S24 the
/// app held several :9999 sockets nobody read — CLOSE_WAIT with up to 255 KB unread — and its live channel could not
/// connect when "Imprimir" was tapped).
class SlowServer {
  SlowServer(this.handshakeDelay);

  final Duration handshakeDelay;
  late HttpServer _server;
  final open = <WebSocket>{};
  int accepted = 0;

  int get port => _server.port;

  Future<void> start() async {
    _server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    _server.listen((req) async {
      await Future<void>.delayed(handshakeDelay);
      final ws = await WebSocketTransformer.upgrade(req);
      accepted++;
      open.add(ws);
      ws.listen((_) {}, onDone: () => open.remove(ws));
      // The printer pushes status about once a second.
      Timer.periodic(const Duration(milliseconds: 50), (t) {
        if (!open.contains(ws)) return t.cancel();
        ws.add('{"lightSw":1}');
      });
    });
  }

  Future<void> stop() => _server.close(force: true);
}

void main() {
  setUpAll(setupIsolateLogger);

  test('a connection that completes AFTER the timeout is closed, never left open unread', () async {
    final server = SlowServer(const Duration(milliseconds: 300));
    await server.start();
    final ch = CrealityChannel(
      '127.0.0.1',
      port: server.port,
      connectTimeout: const Duration(milliseconds: 100),
      retryDelay: const Duration(seconds: 30),
    )..start();
    await Future<void>.delayed(const Duration(milliseconds: 900));
    expect(server.accepted, 1, reason: 'the late handshake did complete on the server');
    expect(server.open, isEmpty, reason: 'the client must close the late socket');
    await ch.dispose();
    await server.stop();
  });

  test('reconnect() while a connect is in flight leaves exactly one open connection', () async {
    final server = SlowServer(const Duration(milliseconds: 150));
    await server.start();
    final ch = CrealityChannel('127.0.0.1', port: server.port, connectTimeout: const Duration(seconds: 2))..start();
    await Future<void>.delayed(const Duration(milliseconds: 20));
    ch.reconnect(); // e.g. app back from background while the first connect is still running
    await Future<void>.delayed(const Duration(milliseconds: 700));
    expect(server.open.length, 1);
    expect(ch.isConnected, isTrue);
    await ch.dispose();
    await server.stop();
  });

  test('dispose() during a connect closes the socket when it arrives', () async {
    final server = SlowServer(const Duration(milliseconds: 150));
    await server.start();
    final ch = CrealityChannel('127.0.0.1', port: server.port)..start();
    await Future<void>.delayed(const Duration(milliseconds: 20));
    await ch.dispose();
    await Future<void>.delayed(const Duration(milliseconds: 500));
    expect(server.open, isEmpty);
    await server.stop();
  });

  test('waitConnected: true as soon as the channel is up, false after the limit', () async {
    final server = SlowServer(const Duration(milliseconds: 100));
    await server.start();
    final ch = CrealityChannel('127.0.0.1', port: server.port)..start();
    expect(await ch.waitConnected(const Duration(seconds: 2)), isTrue);
    await ch.dispose();
    await server.stop();
    final dead = CrealityChannel('127.0.0.1', port: 1, retryDelay: const Duration(milliseconds: 50))..start();
    expect(await dead.waitConnected(const Duration(milliseconds: 300)), isFalse);
    await dead.dispose();
  });
}
