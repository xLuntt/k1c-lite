import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:k1c_lite/files/gcode_files.dart';
import 'package:k1c_lite/notify/print_poller.dart';
import 'package:k1c_lite/print/print_job.dart';
import 'package:k1c_lite/print/printer_activity.dart';
import 'package:k1c_lite/printers/creality_channel.dart';
import 'package:k1c_lite/printers/printer_config.dart';
import 'package:k1c_lite/printers/printer_status_parser.dart';
import 'package:moonraker_core/data/dto/files/gcode_file.dart';
import 'package:moonraker_core/util/logger.dart';

/// The background service's HTTP adapter (ticket v2/31), fed the K1C's real answers (test/fixtures).
void main() {
  setUpAll(setupIsolateLogger);
  Map<String, dynamic> load(String name) =>
      (jsonDecode(File('test/fixtures/$name').readAsStringSync()) as Map<String, dynamic>)['result']
          as Map<String, dynamic>;

  final objects = (load('k1c_objects_list.json')['objects'] as List).cast<String>();
  // Body2 printing, 1983 s printed, file_position 976850.
  final status = load('k1c_objects_query.json')['status'] as Map<String, dynamic>;
  final body2Meta = (load('k1c_get_directory.json')['files'] as List).cast<Map<String, dynamic>>().firstWhere(
    (f) => f['filename'] == 'Body2_PLA_55m31s.gcode',
  );
  final history = load('k1c_history_list.json'); // latest job: Flexi-Rex, status error
  const config = PrinterConfig(id: 'k1c', name: 'K1C', host: '192.168.0.50');
  final now = DateTime(2026, 11, 29, 14);

  const standby = {'filename': '', 'state': 'standby', 'print_duration': 0, 'filament_used': 0, 'message': ''};
  late List<Uri> requests;
  late Map<String, dynamic> printStats;
  var reachable = true;

  /// Answers like Moonraker: an object query returns only the objects it asks for.
  http.Client moonraker({Map<String, Map<String, dynamic>> metadata = const {}}) => MockClient((req) async {
    requests.add(req.url);
    if (!reachable) throw const SocketException('No route to host');
    Map<String, dynamic> ok(Map<String, dynamic> result) => {'result': result};
    switch (req.url.path) {
      case '/printer/objects/query':
        final asked = req.url.queryParameters.keys;
        final current = {...status, 'print_stats': printStats};
        return http.Response(
          jsonEncode(
            ok({
              'status': {
                for (final k in asked)
                  if (current.containsKey(k)) k: current[k],
              },
            }),
          ),
          200,
        );
      case '/server/files/metadata':
        final meta = metadata[req.url.queryParameters['filename']];
        return meta == null ? http.Response('{"error": "not found"}', 404) : http.Response(jsonEncode(ok(meta)), 200);
      case '/server/history/list':
        return http.Response(jsonEncode(ok(history)), 200);
      default:
        return http.Response('[]', 200, headers: {'content-type': 'image/png'});
    }
  });

  setUp(() {
    requests = [];
    printStats = {...status['print_stats'] as Map<String, dynamic>};
    reachable = true;
  });

  test('active print: phase, file, gcode-byte progress and remaining time from the shared PrintJob', () async {
    final poller = PrintPoller(config, client: moonraker(metadata: {'Body2_PLA_55m31s.gcode': body2Meta}));
    final s = (await poller.poll(wasActive: false, now: now))!;
    expect(s.phase, PrintPhase.printing);
    expect(s.filename, 'Body2_PLA_55m31s.gcode');
    expect(s.progress, closeTo((976850 - 24884) / (1592403 - 24884), 1e-6));
    expect(s.remainingSeconds, isNotNull);
    expect(s.printDuration, closeTo(1983, 1));
    expect(s.filamentUsedMm, closeTo(2968.8, 0.1));
    expect(s.gramsPerMm, closeTo(12.72 / 4264.27, 1e-9));
    expect(s.lastJobStatus, isNull);
  });

  test("same printer state, same numbers as the Impressão screen's websocket Printer", () async {
    final poller = PrintPoller(config, client: moonraker(metadata: {'Body2_PLA_55m31s.gcode': body2Meta}));
    final c = const CrealityStatus().merge('{"state": 1}');
    final s = (await poller.poll(wasActive: false, creality: c, now: now))!;
    final screen = PrintJob.of(
      PrinterStatusParser.fromQuery(
        objects,
        status,
      ).copyWith(currentFile: GCodeFile.fromMetaData('Body2_PLA_55m31s.gcode', GcodeFiles.root, body2Meta)),
      now: now,
      creality: c,
    );
    expect(s.progress, screen.progress);
    expect(s.remainingSeconds, screen.remaining!.inSeconds);
    expect(s.phase, screen.phase);
  });

  test("the printer's own remaining time for this file, also in a subfolder", () async {
    printStats['filename'] = 'pasta/Body2_PLA_55m31s.gcode';
    final poller = PrintPoller(config, client: moonraker(metadata: {'pasta/Body2_PLA_55m31s.gcode': body2Meta}));
    final here = const CrealityStatus().merge(
      '{"printLeftTime": 1500, "printFileName": "/usr/data/printer_data/gcodes/pasta/Body2_PLA_55m31s.gcode"}',
    );
    expect((await poller.poll(wasActive: false, creality: here, now: now))!.remainingSeconds, 1500);
    final other = const CrealityStatus().merge(
      '{"printLeftTime": 1500, "printFileName": "/usr/data/printer_data/gcodes/Other.gcode"}',
    );
    expect((await poller.poll(wasActive: true, creality: other, now: now))!.remainingSeconds, isNot(1500));
  });

  test('asks only the objects it needs, and fetches the metadata once per file', () async {
    final poller = PrintPoller(config, client: moonraker(metadata: {'Body2_PLA_55m31s.gcode': body2Meta}));
    await poller.poll(wasActive: false, now: now);
    await poller.poll(wasActive: true, now: now);
    final query = requests.firstWhere((u) => u.path == '/printer/objects/query');
    expect(query.queryParameters.keys, unorderedEquals(['print_stats', 'virtual_sdcard']));
    expect(requests.where((u) => u.path == '/server/files/metadata'), hasLength(1));
  });

  test('without metadata: still a sample (sdcard progress, real pace)', () async {
    final poller = PrintPoller(config, client: moonraker());
    final s = (await poller.poll(wasActive: false, now: now))!;
    expect(s.progress, closeTo(0.605184, 1e-6));
    expect(s.remainingSeconds, isNotNull);
    expect(s.gramsPerMm, isNull);
  });

  test('an active print stops: the sample is the latest history job (how it ended)', () async {
    printStats = standby;
    final poller = PrintPoller(config, client: moonraker());
    final s = (await poller.poll(wasActive: true, now: now))!;
    expect(s.phase, PrintPhase.idle);
    expect(s.lastJobStatus, 'error');
    expect(s.filename, 'Flexi-Rex_PLA_38m19s.gcode');
    expect(s.printDuration, closeTo(10, 0.1));
    expect(s.filamentUsedMm, 48);
    expect(s.progress, 1);
  });

  for (final status in ['completed', 'cancelled']) {
    test('history job $status: its status reaches the watch', () async {
      printStats = standby;
      final jobs = (history['jobs'] as List).cast<Map<String, dynamic>>();
      final saved = jobs.first['status'];
      jobs.first['status'] = status;
      addTearDown(() => jobs.first['status'] = saved);
      final s = (await PrintPoller(config, client: moonraker()).poll(wasActive: true, now: now))!;
      expect(s.lastJobStatus, status);
      expect(s.filename, 'Flexi-Rex_PLA_38m19s.gcode');
    });
  }

  test('not active before: no history read', () async {
    printStats = standby;
    final poller = PrintPoller(config, client: moonraker());
    final s = (await poller.poll(wasActive: false, now: now))!;
    expect(s.phase, PrintPhase.idle);
    expect(s.lastJobStatus, isNull);
    expect(requests.where((u) => u.path == '/server/history/list'), isEmpty);
  });

  test('Creality start sequence (:9999 state 9, Klipper standby): Preparando', () async {
    printStats = standby;
    final poller = PrintPoller(config, client: moonraker());
    final c = const CrealityStatus().merge('{"state": 9}', at: now);
    expect((await poller.poll(wasActive: false, creality: c, now: now))!.phase, PrintPhase.preparing);
  });

  test('unreachable or an error answer: null (nothing changes)', () async {
    reachable = false;
    expect(await PrintPoller(config, client: moonraker()).poll(wasActive: true, now: now), isNull);
    final broken = PrintPoller(config, client: MockClient((_) async => http.Response('oops', 503)));
    expect(await broken.poll(wasActive: true, now: now), isNull);
  });

  test("thumbnail: the file's largest, next to the file (subfolder kept)", () async {
    printStats['filename'] = 'pasta/Body2_PLA_55m31s.gcode';
    final poller = PrintPoller(config, client: moonraker(metadata: {'pasta/Body2_PLA_55m31s.gcode': body2Meta}));
    await poller.poll(wasActive: false, now: now);
    expect(await poller.thumbnail(), isNotNull);
    expect(requests.last.path, '/server/files/gcodes/pasta/.thumbs/Body2_PLA_55m31s-300x300.png');
  });

  test('no metadata: no thumbnail', () async {
    final poller = PrintPoller(config, client: moonraker());
    await poller.poll(wasActive: false, now: now);
    expect(await poller.thumbnail(), isNull);
  });
}
