# 18 — Câmera fica preta ao voltar (bug)
Status: done
Blocked by: 13

## Report (2026-11-19)
After the app was closed for a long time, or > 2 min away from the camera screen, coming back shows a black video
(⏹ visible, no spinner, no message); ⏹ then ▶ fixes it.

## Analysis
- Both cases open a NEW connection (grace expired / closed on hide); reusing a lingering one (< 2 min) works.
- CameraConnection marked "playing" on onTrack, which fires when the answer is applied, not when frames arrive → a
  connection that negotiates but receives no media looks "playing" forever (black, no spinner/error).
- Likely trigger: the printer's WebRTC server still tied to the previous session for a while, so the first new session
  gets no RTP; a later manual ⏹/▶ works. Not provable from the PC (no WebRTC client here).

## Fix
- Playing = decoded frames flowing (inbound-rtp framesDecoded via getStats); attempt success = first decoded frame.
- Stall watchdog while playing: no new frame for a few seconds → renegotiate automatically; after repeated failures →
  error with "Tentar de novo". Pure FrameWatch logic tested.

## Comments
- 2026-11-19 implemented (APK builds/k1c-lite-v2-18-camera-preta-arm64.apk), awaiting validation on the S24.
  FrameWatch (lib/camera/camera_hub.dart, test/frame_watch_test.dart). CameraConnection: attempt succeeds on the first
  decoded frame (polls getStats every 0.5 s; falls back to onTrack if framesDecoded is missing); while playing a 2 s stats
  timer renegotiates after 6 s without new frames or on connection lost, up to 3 automatic restarts (reset when frames
  flow), then error + "Tentar de novo" (retry() resets the counter).
- 2026-11-19: validated by the user on the S24.
