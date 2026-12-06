import 'dart:async';

import 'creality_signalling.dart';

/// Schedules [f] after [d]; returns a cancel function. Injectable for tests.
typedef CameraHubTimer = void Function() Function(Duration d, void Function() f);

/// What the hub needs from a live camera connection.
abstract interface class CameraLink {
  String get host;

  /// Negotiation or connection failed: the next acquire opens a new one.
  bool get failed;

  Future<void> close();
}

/// The one camera connection of the app (ticket v2/13). Screens that show the video "hold" it; the mini-player
/// and fullscreen share it, so going fullscreen and back does not renegotiate. When the last holder lets go
/// with `linger`, it stays open for [grace] (back within it → video instantly); ⏹ / app minimized close at once.
class CameraHub<L extends CameraLink> {
  CameraHub(this._open, {this.grace = const Duration(minutes: 2), CameraHubTimer? timer})
    : _timer = timer ?? _realTimer;

  final L Function(String host) _open;
  final Duration grace;
  final CameraHubTimer _timer;
  final _holders = <String>{};
  L? _link;
  void Function()? _cancelGrace;

  L? get current => _link;

  bool holds(String holder) => _holders.contains(holder);

  L acquire(String holder, String host) {
    _stopGrace();
    final link = _link;
    if (link != null && (link.host != host || link.failed)) {
      if (link.host != host) _holders.clear();
      _closeLink();
    }
    _holders.add(holder);
    return _link ??= _open(host);
  }

  void release(String holder, {required bool linger}) {
    if (!_holders.remove(holder) || _holders.isNotEmpty) return;
    if (linger) {
      _stopGrace();
      _cancelGrace = _timer(grace, () {
        _cancelGrace = null;
        if (_holders.isEmpty) _closeLink();
      });
    } else {
      _closeLink();
    }
  }

  void closeNow() {
    _stopGrace();
    _holders.clear();
    _closeLink();
  }

  void _stopGrace() {
    _cancelGrace?.call();
    _cancelGrace = null;
  }

  void _closeLink() {
    final link = _link;
    _link = null;
    link?.close();
  }
}

void Function() _realTimer(Duration d, void Function() f) {
  final t = Timer(d, f);
  return t.cancel;
}

/// Negotiation attempts: LAN host candidates only (no internet round trip, offer sent almost at once),
/// then the printer page's own setup (Google STUN, full gathering) as a fallback.
class CameraIcePlan {
  const CameraIcePlan({required this.iceServers, required this.gatherCap, required this.attemptTimeout});

  final List<Map<String, String>> iceServers;

  /// Longest wait for ICE gathering before sending the offer (sooner when gathering completes).
  final Duration gatherCap;

  /// No video within this → next attempt (or error on the last one).
  final Duration attemptTimeout;

  static const attempts = [
    CameraIcePlan(iceServers: [], gatherCap: Duration(milliseconds: 300), attemptTimeout: Duration(seconds: 6)),
    CameraIcePlan(
      iceServers: [
        {'urls': CrealitySignalling.stunServer},
      ],
      gatherCap: Duration(seconds: 6),
      attemptTimeout: Duration(seconds: 15),
    ),
  ];
}

enum FrameFlow { waiting, flowing, stalled, unknown }

/// Watches the decoded-frame counter of the video (inbound-rtp framesDecoded) — ticket v2/18: a connection can be
/// negotiated without any media arriving (black video), or stop receiving later (frozen). Pure.
class FrameWatch {
  FrameWatch({this.stallAfter = const Duration(seconds: 6)});

  final Duration stallAfter;
  int? _frames;
  bool _seen = false;
  DateTime _since = DateTime(0);

  /// New peer connection: counter starts over, waiting for the first frame.
  void reset(DateTime now) {
    _frames = null;
    _seen = false;
    _since = now;
  }

  FrameFlow update(int? frames, DateTime now) {
    if (frames == null) return FrameFlow.unknown;
    final progressed = frames > 0 && (_frames == null || frames > _frames!);
    _frames = frames;
    if (progressed) {
      _seen = true;
      _since = now;
      return FrameFlow.flowing;
    }
    if (now.difference(_since) >= stallAfter) return FrameFlow.stalled;
    return _seen ? FrameFlow.flowing : FrameFlow.waiting;
  }
}

enum RenderAction { none, reattach, restart }

/// Ticket v2/19: frames can be decoded while the renderer never draws one (the track was not attached to it — a
/// race in the plugin right after the app is unfrozen or its process recreated). The renderer reports its first
/// drawn frame; without it, attach again, then renegotiate. Pure.
abstract final class RenderCheck {
  static const firstFrameWithin = Duration(seconds: 3);

  static RenderAction decide({
    required bool framesFlowing,
    required bool rendered,
    required Duration sinceAttach,
    required bool reattached,
  }) {
    if (rendered || !framesFlowing || sinceAttach < firstFrameWithin) return RenderAction.none;
    return reattached ? RenderAction.restart : RenderAction.reattach;
  }
}
