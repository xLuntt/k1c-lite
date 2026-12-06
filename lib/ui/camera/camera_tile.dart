import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';

import '../../app/theme.dart';
import '../../camera/active_stream.dart';
import '../../camera/creality_webrtc_view.dart';
import '../../printers/printer_config.dart';
import '../../printers/printer_providers.dart';

/// Camera area of the Bancada / XYZ tab / print page. Plays by itself on a visible screen; it shows the app's single
/// shared camera connection (ticket v2/13): fullscreen reuses it, and leaving the page keeps it for 2 min.
class CameraTile extends ConsumerStatefulWidget {
  const CameraTile({super.key, required this.config, required this.tileId});

  final PrinterConfig config;

  /// Unique per place (e.g. 'bancada', 'xyz').
  final String tileId;

  @override
  ConsumerState<CameraTile> createState() => _CameraTileState();
}

class _CameraTileState extends ConsumerState<CameraTile> {
  late CameraHubNotifier _hub;
  Animation<double>? _secondary;

  /// ⏹ pressed on this screen: stays off until ▶ or until the screen is shown again (ticket v2/10).
  bool _manuallyStopped = false;
  bool _wasCovered = false;

  String get _id => '${widget.tileId}:${widget.config.id}';

  /// Another PAGE on top of this one. A page route's secondaryAnimation only follows page routes,
  /// so bottom sheets and dialogs (popup routes) do not count — the video keeps running behind them.
  bool get _coveredByPage => (_secondary?.value ?? 0) > 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _hub = ref.read(cameraHubProvider.notifier);
    final secondary = ModalRoute.of(context)?.secondaryAnimation;
    if (!identical(secondary, _secondary)) {
      _secondary?.removeListener(_onCoverChanged);
      _secondary = secondary?..addListener(_onCoverChanged);
    }
  }

  void _onCoverChanged() {
    final covered = _coveredByPage;
    if (covered == _wasCovered) return;
    if (!covered) _manuallyStopped = false; // back on this screen: autoplay again
    _wasCovered = covered;
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _secondary?.removeListener(_onCoverChanged);
    // Leaving the tab/page lets go of the stream; it lingers 2 min (can't touch providers during dispose).
    final hub = _hub, id = _id;
    Future.microtask(() => hub.release(id, linger: true));
    super.dispose();
  }

  /// Same connection, other view: no renegotiation.
  void _openFullscreen() => Navigator.of(
    context,
  ).push(MaterialPageRoute(fullscreenDialog: true, builder: (_) => CameraFullscreenPage(config: widget.config)));

  void _stopByUser() {
    setState(() => _manuallyStopped = true);
    _hub.closeNow();
  }

  void _playByUser() {
    setState(() => _manuallyStopped = false);
    _hub.acquire(_id, widget.config.host);
  }

  @override
  Widget build(BuildContext context) {
    final link = ref.watch(cameraHubProvider);
    final foreground = ref.watch(appForegroundProvider);
    final covered = _coveredByPage;
    final isActive = link != null && _hub.holds(_id);
    if (CameraAutoplay.shouldStop(coveredByPage: covered, foreground: foreground, isActive: isActive)) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _hub.release(_id, linger: foreground));
    } else if (CameraAutoplay.shouldStart(
      coveredByPage: covered,
      foreground: foreground,
      manuallyStopped: _manuallyStopped,
      isActive: isActive,
    )) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && !_manuallyStopped && !_coveredByPage && ref.read(appForegroundProvider)) {
          _hub.acquire(_id, widget.config.host);
        }
      });
    }
    // A lingering connection of this printer shows at once, before the post-frame acquire.
    final wants = !covered && foreground && !_manuallyStopped;
    final playing = wants && link != null && link.host == widget.config.host;

    return AspectRatio(
      aspectRatio: 16 / 9,
      child: ColoredBox(
        color: Colors.black,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (playing)
              CrealityWebRtcView(connection: link)
            else
              Center(
                child: IconButton(
                  tooltip: 'Reproduzir',
                  iconSize: 64,
                  onPressed: _playByUser,
                  icon: Icon(Icons.play_circle_fill, color: K1cColors.primary),
                ),
              ),
            if (playing)
              Positioned(
                top: 8,
                right: 8,
                child: _RoundButton(icon: Icons.stop, tooltip: 'Parar', onTap: _stopByUser),
              ),
            Positioned(
              right: 8,
              bottom: 8,
              child: Row(
                children: [
                  _LedButton(config: widget.config),
                  const SizedBox(width: 10),
                  _RoundButton(icon: Icons.fullscreen, tooltip: 'Tela cheia', onTap: _openFullscreen),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({required this.icon, required this.tooltip, required this.onTap, this.color = Colors.white});

  final IconData icon;
  final String tooltip;
  final VoidCallback? onTap;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black54,
      shape: const CircleBorder(),
      child: IconButton(
        tooltip: tooltip,
        onPressed: onTap,
        icon: Icon(icon, color: color),
      ),
    );
  }
}

class _LedButton extends ConsumerWidget {
  const _LedButton({required this.config});

  final PrinterConfig config;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final on = ref.watch(crealityStatusProvider(config)).value?.lightOn;
    return _RoundButton(
      icon: on == true ? Icons.lightbulb : Icons.lightbulb_outline,
      color: on == true ? K1cColors.primary : Colors.white,
      tooltip: 'Luz LED',
      onTap: on == null ? null : () => ref.read(crealityChannelProvider(config)).setLight(!on),
    );
  }
}

/// Fullscreen, landscape camera. It is the active stream while open.
class CameraFullscreenPage extends ConsumerStatefulWidget {
  const CameraFullscreenPage({super.key, required this.config});

  final PrinterConfig config;

  @override
  ConsumerState<CameraFullscreenPage> createState() => _CameraFullscreenPageState();
}

class _CameraFullscreenPageState extends ConsumerState<CameraFullscreenPage> {
  late final CameraHubNotifier _hub = ref.read(cameraHubProvider.notifier);

  String get _id => 'fullscreen:${widget.config.id}';

  @override
  void initState() {
    super.initState();
    Future.microtask(_play);
    SystemChrome.setPreferredOrientations([DeviceOrientation.landscapeLeft, DeviceOrientation.landscapeRight]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  @override
  void dispose() {
    final hub = _hub, id = _id;
    Future.microtask(() => hub.release(id, linger: true));
    SystemChrome.setPreferredOrientations(DeviceOrientation.values);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  void _play() {
    if (mounted) _hub.acquire(_id, widget.config.host);
  }

  @override
  Widget build(BuildContext context) {
    final link = ref.watch(cameraHubProvider);
    final playing = link != null && link.host == widget.config.host && ref.watch(appForegroundProvider);
    // Back from the background: resume by itself (ticket v2/10).
    ref.listen(appForegroundProvider, (was, now) {
      if (now && was == false) _play();
    });
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          if (playing)
            CrealityWebRtcView(connection: link, fit: RTCVideoViewObjectFit.RTCVideoViewObjectFitContain)
          else
            Center(
              child: IconButton(
                iconSize: 64,
                onPressed: _play,
                icon: Icon(Icons.play_circle_fill, color: K1cColors.primary),
              ),
            ),
          Positioned(
            top: 16,
            left: 16,
            child: _RoundButton(icon: Icons.close, tooltip: 'Fechar', onTap: () => Navigator.of(context).pop()),
          ),
          Positioned(right: 16, bottom: 16, child: _LedButton(config: widget.config)),
        ],
      ),
    );
  }
}
