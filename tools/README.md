# tools/ — debugging kit (printer + phone)

Every script here is **read-only towards the printer**: it listens or queries, never commands. The printer may be
printing; commands to it need the user's explicit go-ahead.

Environment: `K1C_HOST` = printer IP, `K1C_PHONE` = phone IP.

| Script | What it answers |
|---|---|
| `adb-connect.sh` | Prints the adb serial of the phone (scans for the Wireless-debugging port, which changes on every toggle; exit 2 = pairing lost, re-pair). First time on a machine: `adb pair <ip>:<pairing port> <code>` from the phone's "Pair device with pairing code". |
| `logcat-app.sh` | What the app is doing on the phone: talker logs (`I/flutter`), libwebrtc native logs (`peer_connection.cc`, `VideoReceiveStreamInterface` stats every 10 s: frames decoded), `FlutterWebRTCPlugin` (`setVideoTrack` = video attached to the screen), One UI freezes (`FZ`/`UFZ`). |
| `phone-ui.sh` | The app's current screen as labelled widgets with tap coordinates (`SERIAL=… tools/phone-ui.sh`); drive it with `adb -s $SERIAL shell input tap X Y`. |
| `watch-printer.py [secs]` | Differential capture: every :9999 field that changes + Klipper toolhead / bed mesh / idle state every 2 s. Reconnects to :9999 every 120 s (the printer stops pushing to a silent client). |
| `ws-call.py <method> [json]` | One Moonraker JSON-RPC call over the websocket, the app's transport. Only methods on its exact read-only list run. |
| `k1c_ws.py` | Shared stdlib websocket client (handshake, frames) used by the scripts above. |
| `count-probes.py` | Bed-probe runs from Klipper's console (`probe at X,Y`): points and area per calibration. |

`adb` lives at `~/dev/android-sdk/platform-tools/adb`. Install a build on the phone with
`adb -s $SERIAL install -r ../builds/<apk>` (same signing key, the user's data stays).

## Waiting without blocking the session

- Long captures: run them in the background and read the output when notified.
- Waiting for a condition: one background command, `end=$((SECONDS+300)); until <check> || [ $SECONDS -ge $end ]; do sleep 3; done`.
  Chains of `sleep N; …` are blocked by auto mode.
- Flutter tests that may hang: `flutter test <file> --timeout 60s` (the default is 10 min per test).
- `pgrep -f` / `pkill -f` with a pattern also match the shell running them; stop background tasks through the
  session's task controls instead.
