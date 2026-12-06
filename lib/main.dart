import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:moonraker_core/util/logger.dart';

import 'app/accent_store.dart';
import 'app/licences.dart';
import 'app/theme.dart';
import 'camera/active_stream.dart';
import 'camera/creality_webrtc_view.dart';
import 'notify/print_notifications.dart';
import 'printers/printer_providers.dart';
import 'ui/devices_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupIsolateLogger();
  registerAssetLicences();
  await loadAccent();
  await initPrintNotifications();
  ensureWebRtcConfigured(); // ready before the first camera (ticket v2/13)
  runApp(const ProviderScope(child: K1cLiteApp()));
}

class K1cLiteApp extends ConsumerWidget {
  const K1cLiteApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(accentProvider); // rebuild the Material theme when the accent changes
    return MaterialApp(
      title: 'K1C Lite',
      debugShowCheckedModeBanner: false,
      theme: buildK1cTheme(),
      themeMode: ThemeMode.dark,
      locale: const Locale('pt', 'BR'),
      navigatorKey: rootNavigatorKey,
      home: const PrintNotificationsBridge(child: _ReconnectOnResume(child: DevicesPage())),
    );
  }
}

/// Android kills the websockets of a backgrounded app without telling us: after a real
/// absence (screen locked, other apps) reconnect everything when the app comes back.
/// Also stops the camera stream when the app is hidden.
class _ReconnectOnResume extends ConsumerStatefulWidget {
  const _ReconnectOnResume({required this.child});

  final Widget child;

  @override
  ConsumerState<_ReconnectOnResume> createState() => _ReconnectOnResumeState();
}

class _ReconnectOnResumeState extends ConsumerState<_ReconnectOnResume> {
  static const _minAbsence = Duration(seconds: 10);
  late final AppLifecycleListener _listener;
  DateTime? _hiddenAt;

  @override
  void initState() {
    super.initState();
    _listener = AppLifecycleListener(
      onHide: () {
        _hiddenAt = DateTime.now();
        // No camera streaming in the background (battery, and the socket dies anyway).
        ref.read(appForegroundProvider.notifier).set(false);
        ref.read(cameraHubProvider.notifier).closeNow();
      },
      onShow: () {
        // The visible camera tile starts again by itself (ticket v2/10).
        ref.read(appForegroundProvider.notifier).set(true);
        final hiddenAt = _hiddenAt;
        _hiddenAt = null;
        if (hiddenAt != null && DateTime.now().difference(hiddenAt) >= _minAbsence) reconnectAllPrinters();
      },
    );
  }

  @override
  void dispose() {
    _listener.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
