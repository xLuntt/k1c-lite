# 0006 — Print notifications from a foreground service that polls the printer

Status: accepted (2026-11-15, ticket v2/14)

The app is LAN-only (no push, no cloud), and Android cuts a backgrounded app's connections, so a print's progress and
end must be watched by something that survives the app being closed. A foreground service (type `connectedDevice`;
`dataSync` is limited to 6 h a day on Android 15) starts when the app sees a print and stops when nothing is printing;
it polls Moonraker every 5 s in its own isolate. The end of a print is read from Moonraker's history, because the
printer never reports "complete" (it restarts Klipper and returns to standby).

## Considered options
- Only while the app is open: misses the end of almost every print.
- Periodic background check (WorkManager): alerts up to 15 min late.
- Always-on service: catches prints started from elsewhere with the app closed, at a constant battery cost.
