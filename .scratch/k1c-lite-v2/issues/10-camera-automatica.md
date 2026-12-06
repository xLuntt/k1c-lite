# 10 — Câmera carrega automaticamente
Status: done
Blocked by: 08

## Request (user, 2026-11-12)
The camera starts by itself when a screen with a camera tile is shown (Bancada, XYZ tab, Impressão) — no ▶ needed —
and stops when leaving that screen or opening a sub-page.

## Decisions
- Bottom sheets (Temp, Velocidade, Ventiladores…) do NOT stop it: video keeps running behind them. Only pages/tabs stop it.
- Coming back to the screen (pop of the covering page, tab switch back) starts it again automatically.
- Still one active stream app-wide (v1 ticket 03 / ADR 0003, software H.264); app hidden → stop, shown → restart on the
  visible screen. ⏹ stays: a manual stop keeps it off on that screen until the user presses ▶ or re-enters the screen.
- Queue: before 09.

## Notes
- Today CameraTile already stops when `ModalRoute.isCurrent` is false; bottom sheets are routes too → must distinguish
  PopupRoute (sheet/dialog) from PageRoute when deciding to stop.

## Comments
- 2026-11-12 user: minimizing must stop it too and reopening must load it again (confirms the app-hidden rule).
- 2026-11-12 implemented (APK builds/k1c-lite-v2-10-camera-auto-arm64.apk).
  - CameraAutoplay.shouldStart/shouldStop (lib/camera/active_stream.dart, tests in camera_test.dart) + appForegroundProvider
    (main.dart lifecycle: onHide false + stopAll, onShow true → visible tile restarts; fullscreen page resumes too).
  - CameraTile: "covered by page" = its route's secondaryAnimation > 0 (only PageRoutes drive it, so bottom sheets/dialogs
    keep the video). Uncovered again → manual-stop flag reset → autoplay. ⏹ sets the flag; ▶ clears it. Hand-off flag
    while opening fullscreen avoids a restart in the frame before the page covers the tile.
- 2026-11-12: validated by the user on the S24.
