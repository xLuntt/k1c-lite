# 03 — Camera
Status: done
Blocked by: 02

## Scope
ADR 0003. Vendored `flutter_webrtc` (from fork `packages/flutter_webrtc`) with software-only H.264 decoding; local signalling `/call/webrtc_local`; tiles in Bancada and Printer detail with ▶ / ⏹; one active stream app-wide; leaving tab/fullscreen ends it; fullscreen view.

## Acceptance
On the S24: ▶ in Bancada shows video; ▶ in detail stops Bancada's and starts there; leaving tab stops it; no reboot.

## Implementation plan (written 2026-11-10 to resume cheaply — no exploration needed)

Fork root: `F=<local Mobileraker 2.9.14 source checkout>` (frozen, read-only reference).

1. **Vendor the patched plugin**: `cp -r $F/packages/flutter_webrtc packages/flutter_webrtc` (3.3 MB). In `pubspec.yaml`: `flutter_webrtc: { path: packages/flutter_webrtc }`. Key patch already in it: `android/src/main/java/org/webrtc/video/CustomVideoDecoderFactory.java` (`createSoftwareDecoder`: libwebrtc SW → `PlatformSoftwareVideoDecoderFactory` → falls back to HW `wrappedVideoDecoderFactory`). **ADR 0003 says no HW fallback**: change the last fallback to return null + log (HW H264 reboots the S24). Init (Dart, once): `WebRTC.initialize(options: {'forceSWCodecList': ['H264']})`.
2. **Signalling client** — port only `_connectCreality()` from `$F/packages/mobileraker_pro/lib/webrtc/webrtc.dart` (lines ~224–380: `_createPc`, `_gatheredOffer` waits `onIceGatheringState` complete, `addTransceiver(video, sendrecv)`, STUN `stun:stun.l.google.com:19302`, POST `http://<host>:8000/call/webrtc_local`, body/answer base64(JSON), Content-Type `plain/text`; register ICE handler BEFORE `setLocalDescription`). Ignore camera-streamer/go2rtc/WHEP code. New file `lib/camera/creality_webrtc.dart` (pure-ish: `buildOffer`/`parseAnswer` base64 helpers unit-tested; verified live 2026-11-10: answer is H264 42e01f, pion).
3. **Active stream controller** (rewrite, fork's one hung on tiles): `lib/camera/camera_controller.dart` — Riverpod Notifier holding at most ONE active `tileId`; `play(tileId)` stops the previous (close PC, dispose renderer) then starts; `stop()`; tiles call `stop` in dispose / when their route is not current (use `RouteAware` or `TickerMode`/`VisibilityDetector`-free approach: `ModalRoute.of(context)!.isCurrent` check on build + `didPushNext`). Unit-test the state machine (play A → play B stops A; stop; dispose of active tile stops).
4. **Tile widget** `lib/ui/camera/camera_tile.dart`: 16:9 black, ▶ (green, `assets/creality/ic_camera_not_play.webp` or Icon) when idle; spinner while negotiating (timeout 15 s → error text + retry ▶); `RTCVideoView` when playing; ⏹ top-right; fullscreen button bottom-right (stops tile stream, opens `CameraFullscreenPage` which becomes the active stream; on pop, tile shows ▶ again). LED button bottom-right like the reference (reuse `crealityChannelProvider`).
5. Replace placeholders: `_CameraPlaceholder` in `lib/ui/bancada_page.dart` and the camera box in `_XyzTab` (`lib/ui/control/control_page.dart`).
6. Lifecycle: on app hide → `stop()` active stream (also saves battery); `_ReconnectOnResume` in main.dart already exists.
7. Verify: `flutter analyze`, `flutter test`; live check from WSL is limited (no video decode) — at most POST an offer and assert an `answer` (script used before: Python offer with H264 102 → answer). Build APK `../builds/k1c-lite-03-camera-arm64.apk`; user validates on S24 (acceptance above). Plan B if unstable: go2rtc (ADR 0003).

## Comments

### 2026-11-11 — implemented, awaiting validation on S24
- `packages/flutter_webrtc` vendored from the fork (1.6.3); `CustomVideoDecoderFactory.createSoftwareDecoder` no longer falls back to HW (logs "refusing hardware fallback"). Verified inside the release dex (use Python to search the dex — `grep` on binaries is unreliable in this shell).
- `lib/camera/creality_signalling.dart` (uri/encodeOffer/decodeAnswer), `lib/camera/active_stream.dart` (Notifier: one tile id or null), `lib/camera/creality_webrtc_view.dart` (PC lifecycle, 15 s watchdog, error + "Tentar de novo"), `lib/ui/camera/camera_tile.dart` (▶/⏹, LED, fullscreen landscape page; stops when its route is not current or it is disposed). Tiles: Bancada (`bancada`), XYZ (`xyz`). App hide → `stopAll()` in main.dart.
- Tests: camera_test (7). Live: signalling against the K1C returns an H264 answer via app code. Live session test now skips `M115` while printing (Klipper holds the queue during M109).
- APK `APP_K1C/builds/k1c-lite-03-camera-arm64.apk` (34.8 MB, libwebrtc adds ~12 MB).

- 2026-11-11: validated by the user on the S24 ("Funcionou").
