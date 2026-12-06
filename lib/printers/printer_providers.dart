import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:moonraker_core/data/dto/files/gcode_file.dart';
import 'package:uuid/uuid.dart';

import '../files/gcode_files.dart';
import '../print/layer_table.dart';
import '../print/print_job.dart';
import '../print/printer_activity.dart';
import 'command_runner.dart';
import 'creality_channel.dart';
import 'device_info.dart';
import 'printer_config.dart';
import 'printer_session.dart';

final printerConfigStoreProvider = Provider((_) => PrinterConfigStore());

class PrintersNotifier extends AsyncNotifier<List<PrinterConfig>> {
  PrinterConfigStore get _store => ref.read(printerConfigStoreProvider);

  @override
  Future<List<PrinterConfig>> build() => _store.load();

  Future<PrinterConfig> add({required String name, required String host, int port = 7125}) async {
    final printer = PrinterConfig(id: const Uuid().v4(), name: name, host: host, port: port);
    final list = [...await future, printer];
    await _store.save(list);
    state = AsyncData(list);
    await ref.read(selectedPrinterIdProvider.notifier).select(printer.id);
    return printer;
  }

  Future<void> updatePrinter(PrinterConfig printer) async {
    final list = [for (final p in await future) p.id == printer.id ? printer : p];
    await _store.save(list);
    state = AsyncData(list);
  }

  Future<void> remove(String id) async {
    final list = [
      for (final p in await future)
        if (p.id != id) p,
    ];
    await _store.save(list);
    state = AsyncData(list);
  }
}

final printersProvider = AsyncNotifierProvider<PrintersNotifier, List<PrinterConfig>>(PrintersNotifier.new);

class SelectedPrinterIdNotifier extends AsyncNotifier<String?> {
  @override
  Future<String?> build() => ref.read(printerConfigStoreProvider).loadSelected();

  Future<void> select(String id) async {
    state = AsyncData(id);
    await ref.read(printerConfigStoreProvider).saveSelected(id);
  }
}

final selectedPrinterIdProvider = AsyncNotifierProvider<SelectedPrinterIdNotifier, String?>(
  SelectedPrinterIdNotifier.new,
);

/// The printer shown on the Bancada: the selected one, or the first one.
final selectedPrinterProvider = Provider<PrinterConfig?>((ref) {
  final printers = ref.watch(printersProvider).value ?? const [];
  if (printers.isEmpty) return null;
  final id = ref.watch(selectedPrinterIdProvider).value;
  return printers.where((p) => p.id == id).firstOrNull ?? printers.first;
});

/// One live session per printer; re-created when host/port change, closed when unused.
final printerSessionProvider = Provider.autoDispose.family<PrinterSession, PrinterConfig>((ref, config) {
  final session = PrinterSession(config)..start();
  _liveSessions.add(session);
  ref.onDispose(() {
    _liveSessions.remove(session);
    session.dispose();
  });
  return session;
});

final printerSnapshotProvider = StreamProvider.autoDispose.family<PrinterSnapshot, PrinterConfig>((ref, config) {
  return ref.watch(printerSessionProvider(config)).snapshots;
});

/// The printer's gcode files; refetched when Moonraker reports a file-list change.
final gcodeFilesProvider = FutureProvider.autoDispose.family<List<GCodeFile>, PrinterConfig>((ref, config) async {
  final session = ref.watch(printerSessionProvider(config));
  final sub = session.fileListChanged.listen((_) => ref.invalidateSelf());
  ref.onDispose(sub.cancel);
  // Files need the websocket up; wait for it instead of failing while connecting.
  await session.untilReachable(timeout: const Duration(seconds: 20));
  return session.listGcodes();
});

final printerInfoProvider = FutureProvider.autoDispose.family<DeviceInfoRaw, PrinterConfig>((ref, config) async {
  final session = ref.watch(printerSessionProvider(config));
  await session.untilReachable(timeout: const Duration(seconds: 15));
  return session.info();
});

/// Creality's :9999 websocket per printer: status, LED and print start (ADR 0002, 0005).
final crealityChannelProvider = Provider.autoDispose.family<CrealityChannel, PrinterConfig>((ref, config) {
  final channel = CrealityChannel(config.host)..start();
  _liveChannels.add(channel);
  ref.onDispose(() {
    _liveChannels.remove(channel);
    channel.dispose();
  });
  return channel;
});

final crealityStatusProvider = StreamProvider.autoDispose.family<CrealityStatus, PrinterConfig>((ref, config) {
  return ref.watch(crealityChannelProvider(config)).status;
});

final _liveSessions = <PrinterSession>{};
final _liveChannels = <CrealityChannel>{};

/// Rebuilds every open printer connection (refresh button, app back from background).
void reconnectAllPrinters() {
  for (final s in _liveSessions) {
    s.reconnect();
  }
  for (final c in _liveChannels) {
    c.reconnect();
  }
}

/// Per-printer Z filter for the layer counter; reset when the printing file changes.
class _LayerZState {
  String file = '';
  LayerZFilter? filter;
}

final _layerZStateProvider = Provider.autoDispose.family<_LayerZState, PrinterConfig>((ref, config) => _LayerZState());

/// Layer tops of a printing file, read once from the gcode's `;Z:` markers (ticket v2/15). Streamed line by line over
/// the LAN (read-only), kept while the file is the one printing. Null when the file has no markers or can't be read.
final layerTableProvider = FutureProvider.family<LayerTable?, (PrinterConfig, String)>((ref, key) async {
  final (config, filename) = key;
  if (filename.isEmpty) return null;
  final client = http.Client();
  try {
    final uri = Uri(
      scheme: 'http',
      host: config.host,
      port: config.port,
      pathSegments: ['server', 'files', GcodeFiles.root, ...filename.split('/')],
    );
    final res = await client.send(http.Request('GET', uri)).timeout(const Duration(seconds: 10));
    if (res.statusCode != 200) return null;
    final lines = res.stream
        .transform(const Utf8Decoder(allowMalformed: true))
        .transform(const LineSplitter())
        .where((l) => l.startsWith(';Z:'));
    return LayerTable.tryFromLines(await lines.toList());
  } catch (_) {
    return null;
  } finally {
    client.close();
  }
});

/// The running/last job as shown on the Impressão page and the Bancada.
final printJobProvider = Provider.autoDispose.family<PrintJob?, PrinterConfig>((ref, config) {
  final printer = ref.watch(printerSnapshotProvider(config)).value?.printer;
  if (printer == null) return null;
  final state = ref.watch(_layerZStateProvider(config));
  final file = printer.print.filename;
  final lh = printer.currentFile?.name == file ? printer.currentFile?.layerHeight : null;
  if (state.file != file || state.filter?.layerHeight != lh) {
    state.file = file;
    state.filter = lh == null || lh <= 0 ? null : LayerZFilter(lh);
  }
  final pos = printer.gCodeMove.gcodePosition;
  final z = pos.length > 2 ? pos[2] : null;
  final layerZ = (z == null || state.filter == null) ? null : state.filter!.update(z, DateTime.now());
  final layers = file.isEmpty ? null : ref.watch(layerTableProvider((config, file))).value;
  return PrintJob.of(
    printer,
    layerZ: layerZ,
    creality: ref.watch(crealityStatusProvider(config)).value,
    layers: layers,
    phase: ref.watch(printerActivityProvider(config)).phase,
  );
});

/// What the printer is doing and what that allows (ticket v2/30): every screen asks this.
final printerActivityProvider = Provider.autoDispose.family<PrinterActivity, PrinterConfig>((ref, config) {
  final snapshot = ref.watch(printerSnapshotProvider(config)).value ?? const PrinterSnapshot(PrinterLink.connecting);
  return PrinterActivity.of(snapshot, ref.watch(crealityStatusProvider(config)).value);
});

/// Runs a G-code [script] on [config]'s printer from a user action and waits for its outcome (ticket v2/33).
///
/// Subscribes through the [container], not a page's WidgetRef: the session and the (autoDispose) :9999 channel stay
/// alive for the whole wait even if the user leaves the page, and the wait reads their streams directly, which are
/// not paused like the subscriptions of covered pages (Riverpod 3 TickerMode).
Future<CommandOutcome> runPrinterCommand(
  ProviderContainer container,
  PrinterConfig config,
  String script, {
  ConfirmedWhen? confirmedWhen,
}) async {
  final session = container.listen(printerSessionProvider(config), (_, _) {});
  final channel = container.listen(crealityChannelProvider(config), (_, _) {});
  try {
    return await CommandRunner.run(
      script,
      send: session.read().gcode,
      states: PrinterNow.of(session.read().snapshots, channel.read().status),
      confirmedWhen: confirmedWhen,
    );
  } finally {
    session.close();
    channel.close();
  }
}
