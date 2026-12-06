# 0002 — LAN transport: Moonraker, plus port 9999 only for the LED

Status: accepted (2026-11-10); :9999 scope widened by ADR 0005 (print start)

## Context
The reference app sends every command through Creality's cloud (REST `iotrouter/rpc` + MQTT); its LAN websocket (:9999) is read-only in the app. The printer runs `nexusp` (Moonraker-compatible, :7125). The Klipper config has no LED pin; the light only exists in the :9999 protocol (`lightSw`).

## Decision
- Moonraker (:7125) for status, G-code and files. Reference-app commands are translated to G-code: jog `G0` absolute from real position (steps 1/10/50 mm, clamped), home `G28 X Y` / `G28 Z`, `M104`, `M140`, `M220`, `SET_FAN_SPEED` for `model_fan` / `side_fan` / `chassis_fan`, `PAUSE` / `RESUME` / `CANCEL_PRINT`.
- Port 9999 only for the LED. First write is tested with the printer idle and the user's authorisation.
- No cloud at all; remote access is the user's VPN (e.g. Tailscale), not the app.
- While printing: jog, home and starting another file are disabled; cancel asks for confirmation.

## Consequences
:9999 is undocumented and proprietary; keep its surface minimal and covered by parser tests.
