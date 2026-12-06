# K1C Lite

Android app (Flutter) to watch and control a Creality K1C on the local network, looking like Creality Cloud Lite but
without Creality's cloud: it talks to the printer directly (Moonraker on :7125, Creality's :9999 websocket, WebRTC
camera on :8000).

> **Private repository for now**, under the PolyForm Noncommercial licence (see `THIRD_PARTY_NOTICES.md`). No
> Creality material is left, git history included: the copied images were replaced and the history squashed in
> ticket v2/26 (`docs/adr/0004-reference-assets-personal-use-only.md`).

## What it does

Printers (add/switch by IP), workbench with live temperatures and LED, controls (jog, home, temperatures, fans, speed),
file list with thumbnails and print start (with calibration), print screen (progress, layer, remaining time,
pause/resume/cancel), live camera, filament spools with consumption and price, print notifications, accent themes.
Full map (feature → files → tests): `docs/ARCHITECTURE.md`.

## Limitations

- LAN only: phone and printer on the same network, no remote access.
- Tested on a Creality K1C with stock firmware and a Samsung S24 Ultra; other K1-family printers may work, untested.
- Android only, arm64 builds; dark theme and pt-BR UI only.

## Build

Requires the Flutter SDK (see `pubspec.yaml` for the Dart constraint).

```bash
git config core.hooksPath tools/hooks   # format, analyze and tests on every commit
flutter pub get
flutter test
flutter build apk --release --split-per-abi --target-platform android-arm64
```

Release signing reads `android/key.properties` (not versioned; keystore kept outside the repo). Without it, sign
with your own key or build debug.

## Docs

| What | Where |
|---|---|
| Working rules for agents and the ticket flow | `CLAUDE.md` |
| Architecture and feature map | `docs/ARCHITECTURE.md` |
| Printer, camera and Android facts | `docs/printer-facts.md` |
| Decisions | `docs/adr/` |
| Licences per part of the repo | `THIRD_PARTY_NOTICES.md` |
| Vocabulary | `GLOSSARY.md` |
| Review rules | `CODING_STANDARDS.md` |
| Debugging tools (adb, logcat, monitors) | `tools/README.md` |
| Tickets | `.scratch/<feature>/issues/` |

## Licence and credits

K1C Lite's own code: [PolyForm Noncommercial 1.0.0](LICENSE) — noncommercial use only; forks, changes and
redistribution are allowed for noncommercial purposes, as long as the licence (text or link) and the line
`Required Notice: Copyright (c) 2026 xLuntt` go with every copy. Copyright (c) 2026 xLuntt.

- Printer client core pruned from [Mobileraker](https://github.com/Clon1998/mobileraker) 2.9.14 by Patrick Schmidt
  (`packages/moonraker_core`, Mobileraker License v2, noncommercial only).
- Patched [flutter_webrtc](https://github.com/flutter-webrtc/flutter-webrtc) 1.6.3 (`packages/flutter_webrtc`, MIT).

What each part is licensed under, and what was changed: [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md).
Not affiliated with or endorsed by Creality; "Creality" and "K1C" are their trademarks.
