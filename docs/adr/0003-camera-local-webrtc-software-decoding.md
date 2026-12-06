# 0003 — Camera: local WebRTC with software H.264 decoding

Status: accepted (2026-11-10); playback rules superseded by ADR 0008

## Context
The K1C has no MJPEG stream: every path on :8000 returns a WebRTC HTML client. The stream is H.264 Constrained Baseline only. Hardware H.264 decoding reboots the user's S24 Ultra (Chrome reproduces it; Firefox doesn't). libwebrtc's own software factory has no H.264 decoder. The fork's build `k1c-raker-4-camplay` showed video in the settings preview (so software decoding works) but tiles loaded forever (bug in its active-stream logic).

## Decision
- Signalling: `POST http://<ip>:8000/call/webrtc_local`, base64(JSON offer) → base64(JSON answer), sent after ICE gathering completes, `sendrecv` video transceiver, `stun:stun.l.google.com:19302`, ICE handler registered before `setLocalDescription`.
- Vendored `flutter_webrtc` from the fork with `CustomVideoDecoderFactory` forced to `PlatformSoftwareVideoDecoderFactory` only (no hardware fallback).
- No camera configuration: URL derived from the printer IP.
- Tiles start on ▶; one active stream app-wide; leaving the tab, ⏹, another ▶ or fullscreen ends it. The active-stream controller is rewritten from scratch.

## Consequences
Plan B if unstable: go2rtc on the user's server (verify Creality format support first).
