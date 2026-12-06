# 0010 — Licensing: PolyForm Noncommercial instead of Strict

Status: accepted (2026-11-22). Supersedes the own-code licence in 0009; the rest of 0009 still holds.

## Context
PolyForm Strict (0009) forbids distribution and derived works. The user wants to allow forks and changes, as long as
forks mention the licence, while still forbidding commercial use.

## Decision
- K1C Lite's own code moves to [PolyForm Noncommercial 1.0.0](../../LICENSE), same Required Notice
  "Copyright (c) 2026 xLuntt". It allows use, changes and redistribution (changed or not) for noncommercial
  purposes; its Notices clause makes every copy carry the licence text or URL and the Required Notice line.
- Not copyleft: code a fork adds may use another licence; the parts taken from K1C Lite stay under this one.

## Consequences
- Compatible with the vendored parts: Mobileraker License v2 already allows noncommercial redistribution with or
  without changes (keeping its notice), and flutter_webrtc is MIT. The app as a whole stays noncommercial.
- `README.md`, `THIRD_PARTY_NOTICES.md` and the in-app licence page (Settings → "Licenças de código aberto") state
  the new terms.
