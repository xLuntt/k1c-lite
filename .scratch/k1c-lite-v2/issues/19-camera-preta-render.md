# 19 — Câmera preta após o app congelar / ser recriado (bug, continuação do 18)
Status: done

## Report (2026-11-20)
Still black at times with the v2/18 APK: back to the app after a long time, after opening several apps, "no clear reason".

## Diagnosis (adb wireless logcat on the S24 + instrumented build)
- Feedback loop: libwebrtc's native logs reach logcat (VideoReceiveStream stats every 10 s, FlutterWebRTCPlugin events)
  and talker logs show as I/flutter. Black sessions: 08:57:05 (after One UI Freecess froze the app ~2 min) and 09:01:58
  (process killed after opening several apps, recreated on return).
- In both, ICE/DTLS connected and frames were DECODED (framesDecoded 134 → 272 per 10 s, 1920x1080), so v2/18's watchdog
  saw "playing". But the native renderer was never attached: no "FlutterRTCVideoRenderer.setVideoTrack, set video track to
  <id>" after onAddTrack (every good session has it 2–5 ms later).
- Instrumented build: Dart onTrack fired, stale=false, streams=1, renderer.srcObject(stream 'default') called 1 ms after
  native onAddTrack — yet nothing attached, no exception.
- Cause: attaching by STREAM. Native videoRendererSetSrcObject looks the stream up in remoteStreams, filled by onAddStream,
  which libwebrtc calls AFTER onAddTrack (that already sent 'onTrack' to Dart). When Dart wins the race (cold/just-unfrozen
  process), getStreamForId misses → setStream(null) → setVideoTrack(null) is a silent no-op → frames decode into nothing.
- Not reproducible from the PC: aiortc probe (~/dev/k1c-camera-probe, venv ~/dev/venv-webrtc) negotiates with the printer
  (it answers H264 as PT 96 pm=0 + PT 0 pm=1 regardless of the offer) but ICE can't complete from behind WSL2's NAT.

## Fix
- Attach by TRACK id (renderer.setSrcObject(stream, trackId)): our plugin patch registers the receiver track
  (remoteTracks) before sending 'onTrack', so the lookup cannot race. Fallback to srcObject if it throws.
- Defence: RenderCheck (pure, tested) — decoded frames but no 'didFirstFrameRendered' within 3 s → attach again; still
  nothing → renegotiate (counts toward the 3 automatic restarts).
- Native: videoRendererSetSrcObject now logs a warning when the stream/track lookup misses (was silent).
- No Dart seam reproduces the native race itself (documented); the pure decision logic is tested.

## Comments
- 2026-11-20 APK builds/k1c-lite-v2-19-camera-render-arm64.apk installed on the S24 via adb; awaiting the user's repro.
- 2026-11-20 user: several apps opened, screen off — worked as expected so far. Log (fixed build, process 19350):
  dozens of Freecess freeze/unfreeze cycles incl. a 3-min LEV freeze (09:18:31 → 09:21:29); every return attaches the
  track 1–3 ms after onAddTrack ("set video track to <id>"), e.g. 09:21:30.038 — the same 1 ms timing that failed with
  the stream lookup. No lookup-miss warnings, no re-attach / restart needed.
- 2026-11-20: validated by the user on the S24.
