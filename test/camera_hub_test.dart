import 'package:flutter_test/flutter_test.dart';
import 'package:k1c_lite/camera/camera_hub.dart';

class FakeLink implements CameraLink {
  FakeLink(this.host);

  @override
  final String host;
  bool closed = false;
  @override
  bool failed = false;

  @override
  Future<void> close() async => closed = true;
}

/// Manual clock for the grace timer.
class FakeTimers {
  final pending = <(Duration, void Function())>[];
  CameraHubTimer get factory => (d, f) {
    final entry = (d, f);
    pending.add(entry);
    return () => pending.remove(entry);
  };
  void fireAll() {
    final all = [...pending];
    pending.clear();
    for (final (_, f) in all) {
      f();
    }
  }
}

void main() {
  late List<FakeLink> opened;
  late FakeTimers timers;
  late CameraHub<FakeLink> hub;

  setUp(() {
    opened = [];
    timers = FakeTimers();
    hub = CameraHub<FakeLink>((host) => FakeLink(host)..also(opened.add), timer: timers.factory);
  });

  group('one shared camera connection (ticket v2/13)', () {
    test('mini-player and fullscreen share it: opened once', () {
      final a = hub.acquire('bancada', 'k1c');
      final b = hub.acquire('fullscreen', 'k1c');
      expect(identical(a, b), isTrue);
      expect(opened, hasLength(1));
      expect(hub.holds('bancada'), isTrue);
    });

    test('leaving a page keeps it for the grace period (2 min); coming back reuses it instantly', () {
      expect(hub.grace, const Duration(minutes: 2));
      final a = hub.acquire('bancada', 'k1c');
      hub.release('bancada', linger: true);
      expect(a.closed, isFalse);
      expect(timers.pending.single.$1, const Duration(minutes: 2));
      final again = hub.acquire('bancada', 'k1c');
      expect(identical(a, again), isTrue);
      expect(timers.pending, isEmpty, reason: 'grace timer cancelled');
    });

    test('not back within the grace period → closed', () {
      final a = hub.acquire('bancada', 'k1c');
      hub.release('bancada', linger: true);
      timers.fireAll();
      expect(a.closed, isTrue);
      expect(hub.current, isNull);
    });

    test('released by one holder while another still shows it → stays open, no timer', () {
      final a = hub.acquire('bancada', 'k1c');
      hub.acquire('fullscreen', 'k1c');
      hub.release('bancada', linger: true);
      expect(a.closed, isFalse);
      expect(timers.pending, isEmpty);
    });

    test('⏹ / app minimized: closes at once (ticket v2/10 rule)', () {
      final a = hub.acquire('bancada', 'k1c');
      hub.acquire('fullscreen', 'k1c');
      hub.closeNow();
      expect(a.closed, isTrue);
      expect(hub.holds('bancada'), isFalse);
      expect(hub.holds('fullscreen'), isFalse);
    });

    test('release without linger closes at once when nobody else holds it', () {
      final a = hub.acquire('bancada', 'k1c');
      hub.release('bancada', linger: false);
      expect(a.closed, isTrue);
    });

    test('another printer: the previous connection closes (one stream app-wide)', () {
      final a = hub.acquire('bancada', 'k1c');
      final b = hub.acquire('bancada', 'other');
      expect(a.closed, isTrue);
      expect(b.host, 'other');
    });

    test('a failed connection is replaced on the next acquire', () {
      final a = hub.acquire('bancada', 'k1c')..failed = true;
      final b = hub.acquire('fullscreen', 'k1c');
      expect(a.closed, isTrue);
      expect(identical(a, b), isFalse);
    });

    test('releasing something not held does nothing', () {
      final a = hub.acquire('bancada', 'k1c');
      hub.release('xyz', linger: false);
      expect(a.closed, isFalse);
    });
  });

  group('ICE: LAN first, Google STUN only as fallback (ticket v2/13)', () {
    test('first attempt has no ICE servers, second uses STUN', () {
      expect(CameraIcePlan.attempts.first.iceServers, isEmpty);
      expect(CameraIcePlan.attempts.last.iceServers.single['urls'], startsWith('stun:'));
    });

    test('LAN attempt does not wait for full gathering', () {
      expect(CameraIcePlan.attempts.first.gatherCap, lessThanOrEqualTo(const Duration(milliseconds: 300)));
    });
  });
}

extension<T> on T {
  T also(void Function(T) f) {
    f(this);
    return this;
  }
}
