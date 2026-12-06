import 'package:flutter_riverpod/flutter_riverpod.dart';

/// False while the app is hidden (screen off, other app): no tile may start a stream then.
class AppForegroundNotifier extends Notifier<bool> {
  @override
  bool build() => true;

  void set(bool foreground) => state = foreground;
}

final appForegroundProvider = NotifierProvider<AppForegroundNotifier, bool>(AppForegroundNotifier.new);

/// Autoplay rules of a camera tile (ticket v2/10).
abstract final class CameraAutoplay {
  /// [isActive]: this screen holds the shared camera connection (ticket v2/13).
  /// Start this tile's stream: its screen is visible (no page on top — bottom sheets don't count),
  /// the app is in the foreground, the user did not press ⏹ here, and it is not already the active one.
  static bool shouldStart({
    required bool coveredByPage,
    required bool foreground,
    required bool manuallyStopped,
    required bool isActive,
  }) => !coveredByPage && foreground && !manuallyStopped && !isActive;

  /// Stop it when another page covers its screen or the app goes to the background.
  static bool shouldStop({required bool coveredByPage, required bool foreground, required bool isActive}) =>
      isActive && (coveredByPage || !foreground);
}
