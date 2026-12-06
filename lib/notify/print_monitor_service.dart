import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_foreground_task/flutter_foreground_task.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../app/theme.dart' show AccentTheme;
import '../print/printer_activity.dart';
import '../printers/creality_channel.dart';
import '../printers/printer_config.dart';
import 'print_poller.dart';
import 'print_watch.dart';

/// Foreground service of ticket v2/14: while a print runs, polls every printer over the LAN every few seconds
/// (own isolate, survives the app being swiped away), keeps one ongoing notification per printing printer and
/// alerts when a print completes or fails. Stops itself when nothing is printing.
abstract final class PrintMonitorService {
  static const serviceId = 7140;
  static const progressChannel = 'print_progress';
  static const doneChannel = 'print_done';
  static const activeKey = 'active_printers';

  /// App icon shape in green (drawable/ic_stat_k1c.xml); status bar and notification header.
  static const icon = 'ic_stat_k1c';
  static final green = AccentTheme.green.color;

  static void init() => FlutterForegroundTask.init(
    androidNotificationOptions: AndroidNotificationOptions(
      channelId: progressChannel,
      channelName: 'Impressão em andamento',
      channelDescription: 'Progresso das impressões em andamento',
      onlyAlertOnce: true,
    ),
    iosNotificationOptions: const IOSNotificationOptions(showNotification: false, playSound: false),
    foregroundTaskOptions: ForegroundTaskOptions(
      eventAction: ForegroundTaskEventAction.repeat(5000),
      allowWakeLock: true,
      allowWifiLock: true,
    ),
  );

  /// [activeIds]: printers the app just saw printing (a "complete" on the first poll still alerts for them).
  static Future<void> ensureRunning(Iterable<String> activeIds) async {
    final ids = activeIds.toList();
    if (await FlutterForegroundTask.isRunningService) {
      FlutterForegroundTask.sendDataToTask({activeKey: ids});
      return;
    }
    await FlutterForegroundTask.saveData(key: activeKey, value: jsonEncode(ids));
    await FlutterForegroundTask.startService(
      serviceId: serviceId,
      serviceTypes: [ForegroundServiceTypes.connectedDevice],
      notificationTitle: 'K1C Lite',
      notificationText: 'Acompanhando impressão',
      notificationIcon: NotificationIcon(metaDataName: 'com.xlunt.k1clite.NOTIFICATION_ICON', backgroundColor: green),
      callback: printMonitorCallback,
    );
  }

  static Future<void> stop() async {
    if (await FlutterForegroundTask.isRunningService) await FlutterForegroundTask.stopService();
  }
}

@pragma('vm:entry-point')
void printMonitorCallback() => FlutterForegroundTask.setTaskHandler(PrintMonitorHandler());

class _Watched {
  _Watched(this.config, {required bool active})
    : watch = PrintWatch(isActive: active),
      poller = PrintPoller(config),
      channel = CrealityChannel(config.host)..start();

  final PrinterConfig config;
  final PrintWatch watch;
  final PrintPoller poller;
  final CrealityChannel channel;
  CrealityStatus creality = const CrealityStatus();
  StreamSubscription<CrealityStatus>? sub;
  int? ongoingId;
}

class PrintMonitorHandler extends TaskHandler {
  final _notes = FlutterLocalNotificationsPlugin();
  final _watched = <_Watched>[];
  bool _busy = false;

  @override
  Future<void> onStart(DateTime timestamp, TaskStarter starter) async {
    await _notes.initialize(
      settings: const InitializationSettings(android: AndroidInitializationSettings(PrintMonitorService.icon)),
    );
    final raw = await FlutterForegroundTask.getData<String>(key: PrintMonitorService.activeKey);
    final active = raw == null ? <String>{} : (jsonDecode(raw) as List).cast<String>().toSet();
    for (final p in await PrinterConfigStore().load()) {
      final w = _Watched(p, active: active.contains(p.id));
      w.sub = w.channel.status.listen((s) => w.creality = s);
      _watched.add(w);
    }
  }

  @override
  void onReceiveData(Object data) {
    if (data is Map && data[PrintMonitorService.activeKey] is List) {
      final ids = (data[PrintMonitorService.activeKey] as List).cast<String>();
      for (final w in _watched) {
        if (ids.contains(w.config.id) && !w.watch.isActive) w.watch.next(_seedActive);
      }
    }
  }

  static const _seedActive = WatchSample(
    phase: PrintPhase.preparing,
    filename: '',
    printDuration: 0,
    progress: 0,
    filamentUsedMm: 0,
  );

  @override
  void onRepeatEvent(DateTime timestamp) {
    if (_busy) return;
    _busy = true;
    _tick().whenComplete(() => _busy = false);
  }

  Future<void> _tick() async {
    final samples = await Future.wait(
      _watched.map((w) => w.poller.poll(wasActive: w.watch.isActive, creality: w.creality)),
    );
    var slot = 0;
    for (final (i, w) in _watched.indexed) {
      final notice = w.watch.next(samples[i]);
      if (notice == null && w.watch.isActive) slot++; // unreachable: keep its notification and slot
      switch (notice) {
        case OngoingNotice n:
          // The first printing printer takes over the service's own notification (adds the progress bar).
          final id = slot == 0 ? PrintMonitorService.serviceId : PrintMonitorService.serviceId + 1 + slot;
          slot++;
          if (w.ongoingId != null && w.ongoingId != id && w.ongoingId != PrintMonitorService.serviceId) {
            await _notes.cancel(id: w.ongoingId!);
          }
          w.ongoingId = id;
          await _showOngoing(id, w, n);
        case CompletedNotice n:
          await _endOngoing(w);
          await _alert(w, 'Impressão finalizada', n);
        case FailedNotice n:
          await _endOngoing(w);
          await _alert(w, 'Erro na impressão', n);
        case EndNotice _:
          await _endOngoing(w);
        case null:
          break;
      }
    }
    if (_watched.every((w) => !w.watch.isActive)) await FlutterForegroundTask.stopService();
  }

  Future<void> _endOngoing(_Watched w) async {
    final id = w.ongoingId;
    w.ongoingId = null;
    if (id != null && id != PrintMonitorService.serviceId) await _notes.cancel(id: id);
  }

  Future<void> _showOngoing(int id, _Watched w, OngoingNotice n) => _notes.show(
    id: id,
    // No file name yet during Creality's start sequence (Klipper still standby).
    title: n.filename.isEmpty ? w.config.name : '${w.config.name} · ${displayFile(n.filename)}',
    body: n.text,
    payload: w.config.id,
    notificationDetails: NotificationDetails(
      android: AndroidNotificationDetails(
        PrintMonitorService.progressChannel,
        'Impressão em andamento',
        icon: PrintMonitorService.icon,
        color: PrintMonitorService.green,
        importance: Importance.low,
        priority: Priority.low,
        ongoing: true,
        autoCancel: false,
        onlyAlertOnce: true,
        showProgress: true,
        maxProgress: 100,
        progress: n.percent,
        playSound: false,
        enableVibration: false,
        showWhen: false,
      ),
    ),
  );

  Future<void> _alert(_Watched w, String title, PrintNotice n) async {
    final body = switch (n) {
      CompletedNotice c => c.body,
      FailedNotice f => f.body,
      _ => '',
    };
    final thumb = await w.poller.thumbnail();
    final text = '${w.config.name} · ${displayFile(n.filename)}\n$body';
    Future<void> show(Uint8List? picture) => _notes.show(
      id: PrintMonitorService.serviceId + 100 + _watched.indexOf(w),
      title: title,
      body: text,
      payload: w.config.id,
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          PrintMonitorService.doneChannel,
          'Impressão finalizada ou com erro',
          channelDescription: 'Aviso quando uma impressão termina ou falha',
          icon: PrintMonitorService.icon,
          color: PrintMonitorService.green,
          importance: Importance.high,
          priority: Priority.high,
          largeIcon: picture == null ? null : ByteArrayAndroidBitmap(picture),
          styleInformation: picture == null
              ? BigTextStyleInformation(text)
              : BigPictureStyleInformation(
                  ByteArrayAndroidBitmap(picture),
                  summaryText: body,
                  hideExpandedLargeIcon: true,
                ),
        ),
      ),
    );
    try {
      await show(thumb);
    } catch (_) {
      if (thumb != null) await show(null); // a bad thumbnail must not swallow the alert
    }
  }

  @override
  Future<void> onDestroy(DateTime timestamp, bool isTimeout) async {
    for (final w in _watched) {
      await w.sub?.cancel();
      await w.channel.dispose();
      w.poller.close();
      await _endOngoing(w);
    }
  }
}
