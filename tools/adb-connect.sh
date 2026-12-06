#!/usr/bin/env bash
# Connects adb to the phone over Wireless debugging. The connect port changes every time it is toggled; find it by
# scanning, so nobody has to read it off the phone. First time on this machine: pair once with
#   adb pair <ip>:<pairing-port> <code>   (pairing port/code from "Pair device with pairing code").
# Usage: K1C_PHONE=192.168.1.60 tools/adb-connect.sh   → prints the serial to use with adb -s
set -euo pipefail
ADB="${ADB:-$HOME/dev/android-sdk/platform-tools/adb}"
PHONE="${K1C_PHONE:?set K1C_PHONE to the phone IP}"
if serial=$("$ADB" devices | awk -v ip="$PHONE" '$1 ~ "^"ip":" && $2=="device"{print $1; exit}') && [ -n "$serial" ]; then
  echo "$serial"; exit 0
fi
"$ADB" disconnect >/dev/null 2>&1 || true
for port in $(python3 - "$PHONE" <<'PY'
import asyncio, sys
ip = sys.argv[1]
async def probe(p, sem, out):
    async with sem:
        try:
            _, w = await asyncio.wait_for(asyncio.open_connection(ip, p), 0.5); w.close(); out.append(p)
        except Exception: pass
async def main():
    sem, out = asyncio.Semaphore(800), []
    await asyncio.gather(*(probe(p, sem, out) for p in range(30000, 50000)))
    print(" ".join(map(str, sorted(out))))
asyncio.run(main())
PY
); do
  if timeout 6 "$ADB" connect "$PHONE:$port" 2>&1 | grep -q "connected to"; then
    sleep 1
    if "$ADB" -s "$PHONE:$port" get-state 2>/dev/null | grep -q device; then echo "$PHONE:$port"; exit 0; fi
    # Connected but "offline"/"unauthorized": the phone no longer trusts this machine's key.
    unpaired=1
    "$ADB" disconnect "$PHONE:$port" >/dev/null 2>&1 || true
  fi
done
if [ "${unpaired:-0}" = 1 ]; then
  echo "adb connects to $PHONE but the phone shows it offline: pairing lost. On the phone: Wireless debugging →" \
    "Pair device with pairing code, then: $ADB pair $PHONE:<pairing port> <code>, and run this again." >&2
  exit 2
fi
echo "no adb port answered on $PHONE (Wireless debugging on?)" >&2; exit 1
