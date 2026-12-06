// Creality WebRTC signalling adapted from `_connectCreality()` in Mobileraker Pro
// (https://github.com/Clon1998/mobileraker_pro_pub), Copyright (c) Patrick Schmidt, Mobileraker License v1:
// noncommercial use only. Licence text: assets/licenses/MOBILERAKER-PRO-LICENSE.md; see THIRD_PARTY_NOTICES.md.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:http/http.dart' as http;
import 'package:moonraker_core/util/logger.dart';

import '../app/theme.dart';
import 'camera_hub.dart';
import 'creality_signalling.dart';

Future<void>? _webRtcConfigured;

/// Forces H264 onto Android software decoders (patched plugin, ADR 0003). Once per process; called at app start
/// so the first camera does not pay for it (ticket v2/13).
Future<void> ensureWebRtcConfigured() => _webRtcConfigured ??= WebRTC.initialize(
  options: {
    'forceSWCodecList': ['H264'],
  },
);

enum CameraState { connecting, playing, error }

/// One negotiated video stream from the printer (port 8000) with its renderer; shown by any number of views.
class CameraConnection extends ChangeNotifier implements CameraLink {
  CameraConnection(this.host) {
    start();
  }

  @override
  final String host;
  final renderer = RTCVideoRenderer();
  RTCPeerConnection? _pc;
  CameraState state = CameraState.connecting;
  String? error;
  bool _closed = false;
  bool _rendererReady = false;
  int _run = 0;

  /// Decoded-frame watchdog (ticket v2/18): "playing" only while frames flow; a stall renegotiates by itself.
  final _frames = FrameWatch();
  Timer? _statsTimer;
  int _autoRestarts = 0;

  /// Render check (ticket v2/19): the track attached to the renderer and its first DRAWN frame.
  MediaStream? _stream;
  String? _trackId;
  DateTime _attachedAt = DateTime(0);
  bool _rendered = false;
  bool _reattached = false;
  static const _maxAutoRestarts = 3;

  bool get rendererReady => _rendererReady;

  @override
  bool get failed => state == CameraState.error;

  /// "Tentar de novo": a fresh round of automatic reconnects.
  void retry() {
    _autoRestarts = 0;
    start();
  }

  /// (Re)negotiates: LAN only first, then the printer page's STUN setup as a fallback.
  Future<void> start() async {
    final run = ++_run;
    bool stale() => _closed || run != _run;
    _set(CameraState.connecting);
    try {
      await ensureWebRtcConfigured();
      if (!_rendererReady) {
        await renderer.initialize();
        renderer.onFirstFrameRendered = () => _rendered = true;
        _rendererReady = true;
      }
      for (final (i, plan) in CameraIcePlan.attempts.indexed) {
        if (stale()) return;
        final last = i == CameraIcePlan.attempts.length - 1;
        final ok = await _attempt(plan, stale);
        if (stale()) return;
        if (ok) return;
        talker.info('[Camera $host] attempt ${i + 1} without video${last ? '' : ', retrying with STUN'}');
        if (last) _fail('Sem vídeo da câmera');
      }
    } catch (e, s) {
      talker.error('[Camera $host] start failed', e, s);
      if (!stale()) _fail('Erro na câmera: $e');
    }
  }

  /// True once video arrives within the plan's timeout.
  Future<bool> _attempt(CameraIcePlan plan, bool Function() stale) async {
    await _closePc();
    final video = Completer<bool>();
    void settle(bool v) {
      if (!video.isCompleted) video.complete(v);
    }

    final pc = await createPeerConnection({'iceServers': plan.iceServers, 'sdpSemantics': 'unified-plan'});
    if (stale()) {
      await pc.close();
      return false;
    }
    _pc = pc;
    var track = false;
    pc.onTrack = (event) {
      if (stale() || event.track.kind != 'video' || event.streams.isEmpty) return;
      _stream = event.streams.first;
      _trackId = event.track.id;
      _reattached = false;
      _attach();
      track = true;
    };
    pc.onConnectionState = (s) {
      if (stale() || !identical(_pc, pc)) return;
      if (s == RTCPeerConnectionState.RTCPeerConnectionStateFailed ||
          s == RTCPeerConnectionState.RTCPeerConnectionStateDisconnected) {
        if (video.isCompleted) {
          _restartOrFail('Conexão de vídeo perdida');
        } else {
          settle(false);
        }
      }
    };

    // Same as the printer's own page: sendrecv video; the offer carries the gathered candidates.
    await pc.addTransceiver(
      kind: RTCRtpMediaType.RTCRtpMediaTypeVideo,
      init: RTCRtpTransceiverInit(direction: TransceiverDirection.SendRecv),
    );
    final gathered = Completer<void>();
    final firstCandidate = Completer<void>();
    pc.onIceGatheringState = (s) {
      if (s == RTCIceGatheringState.RTCIceGatheringStateComplete && !gathered.isCompleted) gathered.complete();
    };
    pc.onIceCandidate = (c) {
      final empty = c.candidate == null || c.candidate!.isEmpty;
      if (empty && !gathered.isCompleted) gathered.complete();
      if (!empty && !firstCandidate.isCompleted) firstCandidate.complete();
    };
    final offer = await pc.createOffer({'offerToReceiveVideo': true, 'offerToReceiveAudio': false});
    await pc.setLocalDescription(offer);
    await Future.any([gathered.future, Future<void>.delayed(plan.gatherCap)]);
    if (!gathered.isCompleted && !firstCandidate.isCompleted) {
      // Nothing gathered yet: wait a bit more for at least one candidate.
      await Future.any([gathered.future, firstCandidate.future]).timeout(const Duration(seconds: 3), onTimeout: () {});
    }
    if (stale()) return false;

    final local = await pc.getLocalDescription() ?? offer;
    final res = await http
        .post(
          CrealitySignalling.uri(host),
          headers: {'Content-Type': 'plain/text'},
          body: CrealitySignalling.encodeOffer(local.sdp!),
        )
        .timeout(const Duration(seconds: 8));
    if (stale()) return false;
    final answer = CrealitySignalling.decodeAnswer(res.body);
    if (answer == null) return false;
    await pc.setRemoteDescription(RTCSessionDescription(answer['sdp'] as String, 'answer'));

    // Success = the first DECODED frame (onTrack only means the answer was applied; a session can negotiate and
    // still receive nothing — black video, ticket v2/18). Stats without framesDecoded: fall back to onTrack.
    _frames.reset(DateTime.now());
    final deadline = DateTime.now().add(plan.attemptTimeout);
    while (!stale() && !video.isCompleted && DateTime.now().isBefore(deadline)) {
      await Future<void>.delayed(const Duration(milliseconds: 500));
      if (stale() || !identical(_pc, pc)) return false;
      final frames = await _framesDecoded(pc);
      if ((frames == null && track) || (frames != null && frames > 0)) {
        _frames.update(frames, DateTime.now());
        _set(CameraState.playing);
        _watchFrames(pc, stale);
        settle(true);
      }
    }
    return video.isCompleted ? video.future : false;
  }

  /// Attaches the received track to the renderer BY TRACK ID (ticket v2/19). Attaching by stream (srcObject) races
  /// the plugin: the 'onTrack' event reaches Dart before the native side registers the remote stream, so right
  /// after the app is unfrozen / its process recreated the lookup can miss and is silently ignored — frames keep
  /// decoding into nothing (black). The track itself is registered before the event is sent.
  void _attach() {
    final stream = _stream, trackId = _trackId;
    if (stream == null || trackId == null || _closed) return;
    _rendered = false;
    _attachedAt = DateTime.now();
    renderer.setSrcObject(stream: stream, trackId: trackId).catchError((Object e) {
      talker.warning('[Camera $host] attach by track failed, falling back to the stream: $e');
      if (!_closed) renderer.srcObject = stream;
    });
  }

  /// inbound-rtp video framesDecoded, null when the stats don't have it.
  static Future<int?> _framesDecoded(RTCPeerConnection pc) async {
    try {
      for (final r in await pc.getStats()) {
        if (r.type != 'inbound-rtp') continue;
        final kind = r.values['kind'] ?? r.values['mediaType'];
        if (kind != null && kind != 'video') continue;
        final f = r.values['framesDecoded'];
        if (f is num) return f.toInt();
      }
    } catch (_) {}
    return null;
  }

  /// While playing: frames that stop increasing (black/frozen) renegotiate the stream by themselves.
  void _watchFrames(RTCPeerConnection pc, bool Function() stale) {
    _statsTimer?.cancel();
    _statsTimer = Timer.periodic(const Duration(seconds: 2), (t) async {
      if (stale() || !identical(_pc, pc)) {
        t.cancel();
        return;
      }
      final flow = _frames.update(await _framesDecoded(pc), DateTime.now());
      if (stale() || !identical(_pc, pc)) return;
      if (flow == FrameFlow.stalled) {
        t.cancel();
        _restartOrFail('Sem vídeo da câmera');
        return;
      }
      switch (RenderCheck.decide(
        framesFlowing: flow == FrameFlow.flowing,
        rendered: _rendered,
        sinceAttach: DateTime.now().difference(_attachedAt),
        reattached: _reattached,
      )) {
        case RenderAction.none:
          if (flow == FrameFlow.flowing && _rendered) _autoRestarts = 0;
        case RenderAction.reattach:
          talker.info('[Camera $host] frames decoded but not drawn → attaching the track again');
          _reattached = true;
          _attach();
        case RenderAction.restart:
          t.cancel();
          _restartOrFail('Vídeo sem imagem');
      }
    });
  }

  void _restartOrFail(String message) {
    if (_closed) return;
    if (_autoRestarts >= _maxAutoRestarts) {
      _fail(message);
      return;
    }
    _autoRestarts++;
    talker.info('[Camera $host] $message → reconnecting ($_autoRestarts/$_maxAutoRestarts)');
    start();
  }

  void _fail(String message) {
    if (_closed) return;
    _closePc();
    error = message;
    _set(CameraState.error);
  }

  void _set(CameraState s) {
    if (_closed) return;
    state = s;
    notifyListeners();
  }

  Future<void> _closePc() async {
    _statsTimer?.cancel();
    _stream = null;
    _trackId = null;
    final pc = _pc;
    _pc = null;
    if (_rendererReady) renderer.srcObject = null;
    await pc?.close();
  }

  @override
  Future<void> close() async {
    if (_closed) return;
    _closed = true;
    await _closePc();
    // Views drop this connection on their next frame; release the texture after that.
    await Future<void>.delayed(const Duration(milliseconds: 500));
    if (_rendererReady) await renderer.dispose();
    dispose();
  }
}

/// The app's single camera connection (ticket v2/13); state = the open connection, if any.
class CameraHubNotifier extends Notifier<CameraConnection?> {
  late final CameraHub<CameraConnection> _hub = CameraHub(
    CameraConnection.new,
    timer: (d, f) {
      final t = Timer(d, () {
        f();
        state = _hub.current;
      });
      return t.cancel;
    },
  );

  @override
  CameraConnection? build() => null;

  bool holds(String holder) => _hub.holds(holder);

  void acquire(String holder, String host) => state = _hub.acquire(holder, host);

  void release(String holder, {required bool linger}) {
    _hub.release(holder, linger: linger);
    state = _hub.current;
  }

  void closeNow() {
    _hub.closeNow();
    state = null;
  }
}

final cameraHubProvider = NotifierProvider<CameraHubNotifier, CameraConnection?>(CameraHubNotifier.new);

/// Draws a [CameraConnection]: video, spinner while connecting, error with retry.
class CrealityWebRtcView extends StatelessWidget {
  const CrealityWebRtcView({
    super.key,
    required this.connection,
    this.fit = RTCVideoViewObjectFit.RTCVideoViewObjectFitCover,
  });

  final CameraConnection connection;
  final RTCVideoViewObjectFit fit;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: connection,
    builder: (context, _) => Stack(
      fit: StackFit.expand,
      children: [
        if (connection.rendererReady) RTCVideoView(connection.renderer, objectFit: fit),
        if (connection.state == CameraState.connecting)
          Center(child: CircularProgressIndicator(color: K1cColors.primary)),
        if (connection.state == CameraState.error)
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    connection.error ?? 'Erro',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: K1cColors.textSecondary),
                  ),
                ),
                const SizedBox(height: 8),
                TextButton.icon(
                  onPressed: connection.retry,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Tentar de novo'),
                ),
              ],
            ),
          ),
      ],
    ),
  );
}
