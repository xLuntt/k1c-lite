import 'package:flutter_test/flutter_test.dart';
import 'package:k1c_lite/camera/camera_hub.dart';

void main() {
  final t0 = DateTime(2026, 11, 19, 12);
  DateTime at(int s) => t0.add(Duration(seconds: s));

  group('FrameWatch: playing means decoded frames are flowing (ticket v2/18)', () {
    test('negotiated but no frame yet → waiting; first decoded frame → flowing', () {
      final w = FrameWatch(stallAfter: const Duration(seconds: 6))..reset(at(0));
      expect(w.update(0, at(2)), FrameFlow.waiting);
      expect(w.update(5, at(4)), FrameFlow.flowing);
    });

    test('frames stop increasing for stallAfter → stalled (black/frozen video)', () {
      final w = FrameWatch(stallAfter: const Duration(seconds: 6))..reset(at(0));
      w.update(10, at(1));
      expect(w.update(10, at(5)), FrameFlow.flowing);
      expect(w.update(10, at(8)), FrameFlow.stalled);
    });

    test('never any frame for stallAfter after reset → stalled too', () {
      final w = FrameWatch(stallAfter: const Duration(seconds: 6))..reset(at(0));
      expect(w.update(0, at(5)), FrameFlow.waiting);
      expect(w.update(0, at(7)), FrameFlow.stalled);
    });

    test('stats without framesDecoded (null) never stall (unknown, keep the old behaviour)', () {
      final w = FrameWatch(stallAfter: const Duration(seconds: 6))..reset(at(0));
      expect(w.update(null, at(60)), FrameFlow.unknown);
    });

    test('reset after a reconnect: counter starts over', () {
      final w = FrameWatch(stallAfter: const Duration(seconds: 6))..reset(at(0));
      w.update(100, at(1));
      w.reset(at(10));
      expect(w.update(3, at(11)), FrameFlow.flowing); // a new peer counts from 0
    });
  });

  group('RenderCheck: frames decoded but never drawn (ticket v2/19)', () {
    const wait = Duration(seconds: 3);
    RenderAction d({bool flowing = true, bool rendered = false, int secs = 0, bool reattached = false}) =>
        RenderCheck.decide(
          framesFlowing: flowing,
          rendered: rendered,
          sinceAttach: Duration(seconds: secs),
          reattached: reattached,
        );

    test('drawn → nothing to do', () => expect(d(rendered: true, secs: 30), RenderAction.none));
    test('give the first frame a moment', () => expect(d(secs: 2), RenderAction.none));
    test(
      'decoding but nothing drawn after 3 s → attach the track again',
      () => expect(d(secs: 3), RenderAction.reattach),
    );
    test(
      'still nothing after re-attaching → renegotiate',
      () => expect(d(secs: 3, reattached: true), RenderAction.restart),
    );
    test(
      'no decoded frames: FrameWatch handles it, not this',
      () => expect(d(flowing: false, secs: 30), RenderAction.none),
    );
    test('threshold', () => expect(RenderCheck.firstFrameWithin, wait));
  });
}
