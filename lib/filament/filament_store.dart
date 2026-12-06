import 'dart:async';
import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moonraker_core/util/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../print/print_job.dart';
import '../printers/printer_config.dart';
import '../printers/printer_providers.dart';
import '../printers/printer_session.dart';
import 'filament.dart';

/// Spools + which one is in use on each printer. Phone only (G11 B).
class FilamentState {
  const FilamentState({this.spools = const [], this.activeByPrinter = const {}, this.syncFailed = const {}});

  final List<Spool> spools;
  final Map<String, String> activeByPrinter;

  /// Printers whose last history sync failed (shown on the Filamento page, ticket v2/17). Not persisted.
  final Set<String> syncFailed;

  Spool? activeFor(PrinterConfig p) => spools.where((s) => s.id == activeByPrinter[p.id]).firstOrNull;
}

class FilamentNotifier extends AsyncNotifier<FilamentState> {
  static const _spoolsKey = 'filament.spools';
  static const _activeKey = 'filament.active';

  @override
  Future<FilamentState> build() async {
    final prefs = await SharedPreferences.getInstance();
    final spools = [
      for (final j in (jsonDecode(prefs.getString(_spoolsKey) ?? '[]') as List).cast<Map<String, dynamic>>())
        Spool.fromJson(j),
    ];
    final active = (jsonDecode(prefs.getString(_activeKey) ?? '{}') as Map).cast<String, String>();
    return FilamentState(spools: spools, activeByPrinter: active);
  }

  Future<void> _save(FilamentState s) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_spoolsKey, jsonEncode([for (final sp in s.spools) sp.toJson()]));
    await prefs.setString(_activeKey, jsonEncode(s.activeByPrinter));
    state = AsyncData(FilamentState(spools: s.spools, activeByPrinter: s.activeByPrinter, syncFailed: _failed));
  }

  Set<String> get _failed => state.value?.syncFailed ?? const {};

  void _setSyncFailed(String printerId, bool failed) {
    final s = state.value;
    if (s == null || s.syncFailed.contains(printerId) == failed) return;
    final set = {...s.syncFailed};
    failed ? set.add(printerId) : set.remove(printerId);
    state = AsyncData(FilamentState(spools: s.spools, activeByPrinter: s.activeByPrinter, syncFailed: set));
  }

  Future<Spool?> activeFor(PrinterConfig printer) async => (await future).activeFor(printer);

  /// Adds or replaces (same id).
  Future<void> upsert(Spool spool) async {
    final s = await future;
    final exists = s.spools.any((x) => x.id == spool.id);
    await _save(
      FilamentState(
        spools: exists ? [for (final x in s.spools) x.id == spool.id ? spool : x] : [...s.spools, spool],
        activeByPrinter: s.activeByPrinter,
      ),
    );
  }

  Future<void> delete(String id) async {
    final s = await future;
    await _save(
      FilamentState(
        spools: [
          for (final x in s.spools)
            if (x.id != id) x,
        ],
        activeByPrinter: {
          for (final e in s.activeByPrinter.entries)
            if (e.value != id) e.key: e.value,
        },
      ),
    );
  }

  Future<void> setActive(PrinterConfig printer, String? spoolId) async {
    final s = await future;
    final active = {...s.activeByPrinter};
    if (spoolId == null) {
      active.remove(printer.id);
    } else {
      active[printer.id] = spoolId;
    }
    await _save(FilamentState(spools: s.spools, activeByPrinter: active));
  }
}

final filamentProvider = AsyncNotifierProvider<FilamentNotifier, FilamentState>(FilamentNotifier.new);

final _syncing = <String>{};

String _markerKey(PrinterConfig c) => 'filament.marker.${c.id}';
String _offsetKey(PrinterConfig c) => 'filament.offset.${c.id}';

/// Deducts the printer's finished jobs (Moonraker history since the last processed one) from its spool in use.
/// Returns false when the history could not be read (the Filamento page shows a warning, ticket v2/17).
Future<bool> syncFilament(PrinterSession session, PrinterConfig config, FilamentNotifier notifier) async {
  if (!_syncing.add(config.id)) return true;
  try {
    final prefs = await SharedPreferences.getInstance();
    final marker = prefs.getDouble(_markerKey(config));
    if (!FilamentMarker.isValid(marker)) {
      // First time for this printer, or the -1 left by a spool switch during a print (ticket v2/17):
      // count from the latest finished job on (no retroactive deduction).
      await prefs.setDouble(_markerKey(config), FilamentMarker.lastFinishedEnd(await session.recentJobs()));
      notifier._setSyncFailed(config.id, false);
      return true;
    }
    final rawOffset = prefs.getString(_offsetKey(config));
    final offset = rawOffset == null ? null : JobOffset.fromJson(jsonDecode(rawOffset) as Map<String, dynamic>);
    final jobs = await session.historySince(marker!);
    final result = FilamentLedger.apply(await notifier.activeFor(config), jobs, sinceEndTime: marker, offset: offset);
    notifier._setSyncFailed(config.id, false);
    if (result.jobs == 0) return true;
    if (result.spool != null) await notifier.upsert(result.spool!);
    await prefs.setDouble(_markerKey(config), result.lastEndTime);
    if (offset != null && jobs.any((j) => j['status'] != 'in_progress' && j['start_time'] == offset.startTime)) {
      await prefs.remove(_offsetKey(config)); // that job is settled
    }
    talker.info('[Filament ${config.host}] ${result.jobs} job(s), −${result.deductedG.toStringAsFixed(1)} g');
    return true;
  } catch (e, s) {
    talker.warning('[Filament ${config.host}] sync failed', e, s);
    notifier._setSyncFailed(config.id, true);
    return false;
  } finally {
    _syncing.remove(config.id);
  }
}

/// Changes the spool in use (or confirms the one in use after weighing it): settles the previous spool first, then
/// the spool counts from now. A job running now goes wholly to the new spool (grill G2 B), except when the spool in
/// use was weighed mid-print: [usedSoFarMm] of that job is already in the weight and is not deducted again.
Future<void> switchActiveSpool(
  PrinterSession session,
  PrinterConfig config,
  FilamentNotifier notifier,
  String? spoolId, {
  double? usedSoFarMm,
}) async {
  await syncFilament(session, config, notifier);
  await notifier.setActive(config, spoolId);
  final prefs = await SharedPreferences.getInstance();
  final recent = await session.recentJobs();
  await prefs.setDouble(_markerKey(config), FilamentMarker.lastFinishedEnd(recent));
  final running = FilamentMarker.runningJobStart(recent);
  if (usedSoFarMm != null && usedSoFarMm > 0 && running != null) {
    await prefs.setString(_offsetKey(config), jsonEncode(JobOffset(startTime: running, usedMm: usedSoFarMm).toJson()));
  } else {
    await prefs.remove(_offsetKey(config));
  }
}

/// Runs [syncFilament] when the printer becomes ready (app opened, reconnect) and whenever a print ends,
/// so jobs run while the app was closed are counted too (G10). Watch it from screens showing a printer.
final filamentSyncProvider = Provider.autoDispose.family<void, PrinterConfig>((ref, config) {
  final session = ref.watch(printerSessionProvider(config));
  final notifier = ref.read(filamentProvider.notifier);
  var wasActive = false;
  var wasReady = false;
  final sub = session.snapshots.listen((s) {
    final ready = s.link == PrinterLink.ready;
    final printer = s.printer;
    final active = printer != null && PrintJob.of(printer).phase.isActive;
    if (ready && (!wasReady || (wasActive && !active))) unawaited(syncFilament(session, config, notifier));
    wasReady = ready;
    wasActive = active;
  });
  ref.onDispose(sub.cancel);
});
