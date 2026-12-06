#!/usr/bin/env bash
# App + WebRTC logs from the phone. Talker logs arrive as I/flutter; libwebrtc's native logs (peer_connection.cc,
# VideoReceiveStream stats every 10 s, FlutterWebRTCPlugin) and One UI's Freecess freeze/unfreeze (FZ/UFZ) too.
# Usage: tools/logcat-app.sh [extra grep -E pattern]      (records until Ctrl-C; pipe to a file)
set -euo pipefail
ADB="${ADB:-$HOME/dev/android-sdk/platform-tools/adb}"
SERIAL="$(K1C_PHONE="${K1C_PHONE:?set K1C_PHONE}" "$(dirname "$0")/adb-connect.sh")"
PATTERN='I/flutter|FlutterWebRTCPlugin|peer_connection\.cc|VideoReceiveStreamInterface|FZ : com\.xlunt|UFZ : com\.xlunt|Start proc.*k1clite|AndroidRuntime'
"$ADB" -s "$SERIAL" logcat -v time -T 1 | grep --line-buffered -E "$PATTERN${1:+|$1}" | sed -u -E 's/\x1b\[[0-9;]*m//g'
