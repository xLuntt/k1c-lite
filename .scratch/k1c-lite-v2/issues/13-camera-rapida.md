# 13 — Câmera abre mais rápido
Status: done
Blocked by: 10

## Decisions (grill 2026-11-13)
- No timing overlay/measurement (user: apply directly).
- (1) No Google STUN: LAN only, host candidates suffice; if the printer refuses / no connection without STUN, retry once with STUN.
- (2) Don't wait up to 6 s for full ICE gathering: send the offer at the first host candidate (or after ~300 ms cap).
- (3) Initialize WebRTC when the app opens (not on the first camera open).
- (4) One shared connection between the mini-player and fullscreen (no renegotiation when going fullscreen and back).
- (5) Grace period of 2 min when another page covers the camera page: back within 2 min → video instantly; else close.
  Minimizing the app still stops at once (ticket 10 rule). Manual stop still stops at once.

## Comments
- 2026-11-13 implemented (APK builds/k1c-lite-v2-13-camera-rapida-arm64.apk), awaiting validation on the S24.
- lib/camera/camera_hub.dart: CameraHub (holders, 2 min grace, closeNow, host switch / failed → new) and CameraIcePlan
  (LAN: no ICE servers, 300 ms gather cap, 6 s for video; fallback: Google STUN, full gathering, 15 s). test/camera_hub_test.dart.
- lib/camera/creality_webrtc_view.dart: CameraConnection (ChangeNotifier, shared renderer, attempts per plan),
  cameraHubProvider (Riverpod), CrealityWebRtcView now only draws a connection; ensureWebRtcConfigured() called in main.
- camera_tile: tiles/fullscreen hold the shared connection; covered/dispose → release with linger; ⏹ and app hidden →
  closeNow. ActiveStreamNotifier removed (one stream app-wide is now the hub).
- Not verifiable here (no WebRTC client on the PC); the user validates on the S24.
- 2026-11-13: validated by the user on the S24.
