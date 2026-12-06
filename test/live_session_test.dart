import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:k1c_lite/camera/creality_signalling.dart';
import 'package:k1c_lite/filament/filament.dart';
import 'package:k1c_lite/files/gcode_files.dart';
import 'package:k1c_lite/print/print_job.dart';
import 'package:k1c_lite/printers/console.dart';
import 'package:k1c_lite/printers/creality_channel.dart';
import 'package:k1c_lite/printers/printer_config.dart';
import 'package:k1c_lite/printers/printer_session.dart';
import 'package:moonraker_core/data/dto/machine/print_state_enum.dart';
import 'package:moonraker_core/util/logger.dart';

/// Read-only check against a real printer: `K1C_HOST=192.168.1.50 flutter test test/live_session_test.dart`.
void main() {
  final host = Platform.environment['K1C_HOST'];

  test(
    'connects, builds the printer and receives live updates',
    () async {
      await setupIsolateLogger();
      final session = PrinterSession(PrinterConfig(id: 'live', name: 'K1C', host: host!))..start();
      final ready = await session.snapshots
          .firstWhere((s) => s.link == PrinterLink.ready)
          .timeout(const Duration(seconds: 20));
      expect(ready.printer, isNotNull);
      final update = await session.snapshots.skip(1).first.timeout(const Duration(seconds: 10));
      expect(update.link, PrinterLink.ready);
      // ignore: avoid_print
      print(
        'state=${update.printer!.print.state} nozzle=${update.printer!.extruder?.temperature} '
        'bed=${update.printer!.heaterBed?.temperature} progress=${update.printer!.printProgress}',
      );
      // Harmless G-code (firmware info) proves the send path through nexusp. Skipped while printing:
      // Klipper holds the G-code queue during heating (M109), so it would wait for minutes.
      final idle =
          update.printer!.print.state != PrintState.printing && update.printer!.print.state != PrintState.paused;
      if (idle) await session.gcode('M115');

      // Rebuilding the socket (refresh button / app resume) must reach "ready" again.
      session.reconnect();
      expect(session.current.link, PrinterLink.connecting);
      await session.snapshots.firstWhere((s) => s.link == PrinterLink.ready).timeout(const Duration(seconds: 20));
      if (idle) await session.gcode('M115');
      await session.dispose();
    },
    skip: host == null ? 'set K1C_HOST to run against a real printer' : false,
  );
  test(
    'lists gcodes with metadata and serves a thumbnail (read-only)',
    () async {
      await setupIsolateLogger();
      final config = PrinterConfig(id: 'live', name: 'K1C', host: host!);
      final session = PrinterSession(config)..start();
      await session.snapshots.firstWhere((s) => s.link == PrinterLink.ready).timeout(const Duration(seconds: 20));
      final files = await session.listGcodes();
      expect(files, isNotEmpty);
      final withThumb = files.firstWhere((f) => f.bigImagePath != null);
      final res = await http.get(GcodeFiles.thumbnailUri(config.host, config.port, withThumb.bigImagePath!));
      expect(res.statusCode, 200);
      expect(res.headers['content-type'], contains('image/png'));
      // ignore: avoid_print
      print('${files.length} gcodes; thumb ${withThumb.bigImagePath} ${res.bodyBytes.length} B');
      await session.dispose();
    },
    skip: host == null ? 'set K1C_HOST to run against a real printer' : false,
  );
  test(
    'print job view from the live printer (read-only)',
    () async {
      await setupIsolateLogger();
      final session = PrinterSession(PrinterConfig(id: 'live', name: 'K1C', host: host!))..start();
      final ready = await session.snapshots
          .firstWhere((s) => s.link == PrinterLink.ready)
          .timeout(const Duration(seconds: 20));
      var printer = ready.printer!;
      if (printer.print.filename.isNotEmpty) {
        printer =
            (await session.snapshots
                    .firstWhere((s) => s.printer?.currentFile?.name == s.printer?.print.filename)
                    .timeout(const Duration(seconds: 10)))
                .printer!;
      }
      final job = PrintJob.of(printer);
      // ignore: avoid_print
      print(
        '${job.phase} ${job.filename} ${(job.progress * 100).toStringAsFixed(1)}% '
        'layer ${job.currentLayer}/${job.totalLayers} elapsed ${job.elapsed} remaining ${job.remaining}',
      );
      await session.dispose();
    },
    skip: host == null ? 'set K1C_HOST to run against a real printer' : false,
  );
  test('printer info for Configurações (read-only)', () async {
    await setupIsolateLogger();
    final session = PrinterSession(PrinterConfig(id: 'live', name: 'K1C', host: host!))..start();
    await session.snapshots
        .firstWhere((s) => s.link == PrinterLink.ready || s.link == PrinterLink.klippyNotReady)
        .timeout(const Duration(seconds: 20));
    final info = await session.info();
    // ignore: avoid_print
    print(
      'hostname=${info.printerInfo?['hostname']} nexusp=${info.serverInfo?['nexusp_version']} '
      'mac=${(info.systemInfo?['network'] as Map?)?['wlan0']} jobs=${info.historyTotals?['total_jobs']}',
    );
    expect(info.printerInfo, isNotNull);
    expect(info.systemInfo, isNotNull);
    expect(info.historyTotals, isNotNull);
    expect(info.diskUsage?['total'], isA<num>());
    await session.dispose();
  }, skip: host == null ? 'set K1C_HOST to run against a real printer' : false);
  test('history for the filament ledger (read-only)', () async {
    await setupIsolateLogger();
    final session = PrinterSession(PrinterConfig(id: 'live', name: 'K1C', host: host!))..start();
    await session.snapshots.firstWhere((s) => s.link == PrinterLink.ready).timeout(const Duration(seconds: 20));
    final recent = await session.recentJobs();
    final last = FilamentMarker.lastFinishedEnd(recent);
    final jobs = await session.historySince(0);
    expect(FilamentMarker.isValid(last), isTrue, reason: 'never -1, even while printing (ticket v2/17)');
    expect(await session.historySince(last), isA<List>()); // the marker is accepted by Moonraker
    final r = FilamentLedger.apply(null, jobs, sinceEndTime: 0);
    // ignore: avoid_print
    print('last end $last, ${jobs.length} jobs, ledger last ${r.lastEndTime}');
    expect(r.lastEndTime, last);
    await session.dispose();
  }, skip: host == null ? 'set K1C_HOST to run against a real printer' : false);
  test(
    'gcodes folder of the printer, for the :9999 print start (read-only, ticket v2/20)',
    () async {
      await setupIsolateLogger();
      final session = PrinterSession(PrinterConfig(id: 'live', name: 'K1C', host: host!))..start();
      await session.snapshots.firstWhere((s) => s.link == PrinterLink.ready).timeout(const Duration(seconds: 20));
      expect(await session.gcodesRootPath(), '/usr/data/printer_data/gcodes');
      await session.dispose();
    },
    skip: host == null ? 'set K1C_HOST to run against a real printer' : false,
  );
  test(
    "printer's own remaining time over :9999 matches the printing file (read-only)",
    () async {
      await setupIsolateLogger();
      final session = PrinterSession(PrinterConfig(id: 'live', name: 'K1C', host: host!))..start();
      final channel = CrealityChannel(host)..start();
      final ready = await session.snapshots
          .firstWhere((s) => s.link == PrinterLink.ready)
          .timeout(const Duration(seconds: 20));
      final file = ready.printer!.print.filename;
      if (file.isNotEmpty) {
        final c = await channel.status
            .firstWhere((s) => s.printLeftTime != null && s.printFileName != null)
            .timeout(const Duration(seconds: 15));
        // ignore: avoid_print
        print('klipper file $file | printer ${c.printFileName} left ${c.printLeftTime}s');
        expect(c.isAbout(file), isTrue);
        final job = PrintJob.of(ready.printer!, creality: c);
        expect(job.remaining?.inSeconds, c.printLeftTime);
      }
      await channel.dispose();
      await session.dispose();
    },
    skip: host == null ? 'set K1C_HOST to run against a real printer' : false,
  );
  test(
    'reads the LED state from port 9999 (read-only)',
    () async {
      await setupIsolateLogger();
      final channel = CrealityChannel(host!)..start();
      final status = await channel.status.firstWhere((s) => s.lightOn != null).timeout(const Duration(seconds: 15));
      // ignore: avoid_print
      print('lightOn=${status.lightOn} maxBedTemp=${status.maxBedTemp}');
      await channel.dispose();
    },
    skip: host == null ? 'set K1C_HOST to run against a real printer' : false,
  );

  test(
    'camera signalling answers an H264 offer (no video decoding here)',
    () async {
      const sdp =
          'v=0\r\no=- 1 2 IN IP4 127.0.0.1\r\ns=-\r\nt=0 0\r\na=group:BUNDLE 0\r\n'
          'm=video 9 UDP/TLS/RTP/SAVPF 102\r\nc=IN IP4 0.0.0.0\r\na=ice-ufrag:abcd\r\na=ice-pwd:abcdefghijklmnopqrstuvwx\r\n'
          'a=fingerprint:sha-256 7B:8B:F0:65:5F:78:E2:51:3B:AC:6F:F3:3F:46:1B:35:DC:B8:5F:64:1A:24:C2:43:F0:A1:58:D0:A1:2C:19:08\r\n'
          'a=setup:actpass\r\na=mid:0\r\na=sendrecv\r\na=rtcp-mux\r\na=rtpmap:102 H264/90000\r\n'
          'a=fmtp:102 level-asymmetry-allowed=1;packetization-mode=1;profile-level-id=42e01f\r\n';
      final res = await http.post(
        CrealitySignalling.uri(host!),
        headers: {'Content-Type': 'plain/text'},
        body: CrealitySignalling.encodeOffer(sdp),
      );
      final answer = CrealitySignalling.decodeAnswer(res.body);
      expect(answer?['type'], 'answer');
      expect(answer?['sdp'], contains('H264'));
    },
    skip: host == null ? 'set K1C_HOST to run against a real printer' : false,
  );

  test(
    'reads the console store and the command help, and lines the store up again after a reconnect (read-only, v2/27, v2/29)',
    () async {
      await setupIsolateLogger();
      final session = PrinterSession(PrinterConfig(id: 'live', name: 'K1C', host: host!))..start();
      await session.snapshots.firstWhere((s) => s.link == PrinterLink.ready).timeout(const Duration(seconds: 20));
      final first = await session.gcodeStore(200);
      expect(first, isNotEmpty);
      final help = await session.gcodeHelp();
      expect(help.map((h) => h.name), contains('FIRMWARE_RESTART'));

      session.reconnect();
      await session.snapshots.firstWhere((s) => s.link == PrinterLink.ready).timeout(const Duration(seconds: 20));
      final again = await session.gcodeStore(200);
      final log = ConsoleLog()..addAll(first);
      final fresh = ConsoleMerge.afterOverlap(log.knownTail(ConsoleMerge.tail), again);
      // What is added is the newest part of the second read, never something already shown.
      expect(again.sublist(again.length - fresh.length).map((l) => l.text), fresh.map((l) => l.text));
      // ignore: avoid_print
      print(
        'store=${first.length} shown=${log.shown.length} hidden=${log.hiddenCount} help=${help.length} '
        'new after reconnect=${fresh.length} of ${again.length}',
      );
      await session.dispose();
    },
    skip: host == null ? 'set K1C_HOST to run against a real printer' : false,
  );
}
