import 'package:flutter/material.dart';
import 'package:flutter_foreground_task/flutter_foreground_task.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moonraker_core/util/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../printers/printer_config.dart';
import '../printers/printer_providers.dart';
import '../ui/print/print_page.dart';
import 'print_monitor_service.dart';

/// Root navigator, so a notification tap can open the print screen (ticket v2/14).
final rootNavigatorKey = GlobalKey<NavigatorState>();

const _enabledKey = 'notifications_enabled';

/// Configurações → "Notificações" (on by default).
class NotificationsEnabledNotifier extends Notifier<bool> {
  static bool initial = true;

  @override
  bool build() => initial;

  Future<void> set(bool on) async {
    state = on;
    await (await SharedPreferences.getInstance()).setBool(_enabledKey, on);
    if (!on) await PrintMonitorService.stop();
  }
}

final notificationsEnabledProvider = NotifierProvider<NotificationsEnabledNotifier, bool>(
  NotificationsEnabledNotifier.new,
);

final _notes = FlutterLocalNotificationsPlugin();

/// Printer id of a notification tapped while the app was closed; opened once the printers are loaded.
String? _pendingOpen;

/// Before runApp: setting, service options, tap handling.
Future<void> initPrintNotifications() async {
  NotificationsEnabledNotifier.initial = (await SharedPreferences.getInstance()).getBool(_enabledKey) ?? true;
  FlutterForegroundTask.initCommunicationPort();
  PrintMonitorService.init();
  try {
    await _notes.initialize(
      settings: const InitializationSettings(android: AndroidInitializationSettings(PrintMonitorService.icon)),
      onDidReceiveNotificationResponse: (r) => _pendingOpen = r.payload,
    );
    final launch = await _notes.getNotificationAppLaunchDetails();
    if (launch?.didNotificationLaunchApp == true) _pendingOpen = launch!.notificationResponse?.payload;
  } catch (e, s) {
    talker.error('[Notifications] init failed', e, s);
  }
}

/// Starts the monitor service when the app sees a print on any printer (G: start A), and opens the print
/// screen of a tapped notification.
class PrintNotificationsBridge extends ConsumerStatefulWidget {
  const PrintNotificationsBridge({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<PrintNotificationsBridge> createState() => _PrintNotificationsBridgeState();
}

class _PrintNotificationsBridgeState extends ConsumerState<PrintNotificationsBridge> with WidgetsBindingObserver {
  Set<String> _lastActive = const {};
  bool _asked = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) setState(() {}); // a tap while in background: open it now
  }

  Future<void> _start(Set<String> active) async {
    try {
      if (!_asked) {
        _asked = true;
        if (await FlutterForegroundTask.checkNotificationPermission() != NotificationPermission.granted) {
          await FlutterForegroundTask.requestNotificationPermission();
        }
      }
      await PrintMonitorService.ensureRunning(active);
    } catch (e, s) {
      talker.error('[Notifications] service start failed', e, s);
    }
  }

  void _openPending(List<PrinterConfig> printers) {
    final id = _pendingOpen;
    if (id == null) return;
    final config = printers.where((p) => p.id == id).firstOrNull;
    final nav = rootNavigatorKey.currentState;
    if (config == null || nav == null) return;
    _pendingOpen = null;
    nav.popUntil((r) => r.isFirst);
    nav.push(MaterialPageRoute(builder: (_) => PrintPage(config: config)));
  }

  @override
  Widget build(BuildContext context) {
    final printers = ref.watch(printersProvider).value ?? const <PrinterConfig>[];
    final enabled = ref.watch(notificationsEnabledProvider);
    final active = <String>{
      for (final p in printers)
        if (ref.watch(printerActivityProvider(p)).active) p.id,
    };
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _openPending(printers);
      final grew = active.difference(_lastActive).isNotEmpty;
      _lastActive = active;
      if (enabled && grew) _start(active);
    });
    return widget.child;
  }
}
