<div align="center">

# <img src="docs/logo.svg" width="40" align="middle" alt=""> K1C Lite

**Watch and control your Creality K1C from your phone — straight over your network, no cloud.**

![Flutter](https://img.shields.io/badge/Flutter-Android-02569B?logo=flutter&logoColor=white)
![Platform](https://img.shields.io/badge/arm64-only-555)
![License](https://img.shields.io/badge/license-PolyForm%20Noncommercial-orange)

</div>

## 🎯 Why

Creality Cloud routes everything through Creality's servers. K1C Lite keeps the same look and feel but talks to the
printer **directly** on the local network:

| Service | Port |
|---|---|
| Moonraker API | `:7125` |
| Creality websocket | `:9999` |
| WebRTC camera | `:8000` |

No account, no cloud, no data leaving your network.

## ✨ Features

| Feature | What you get |
|---|---|
| **Printers** | Add printers by IP and switch between them |
| **Workbench** | Live temperatures and LED toggle |
| **Controls** | Jog, home, temperatures, fans, speed |
| **Files** | File list with thumbnails; start a print (with calibration) |
| **Print screen** | Progress, layer, time left; pause / resume / cancel |
| **Terminal** | Console log and G-code commands with suggestions and favourites |
| **Camera** | Live WebRTC stream |
| **Filament** | Spools with consumption and price tracking |
| **Notifications** | Print status alerts |
| **Themes** | Accent colour choices |

Full map (feature → files → tests): [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md).

## 📱 Screenshots

<details>
<summary><b>Click to show</b></summary>

<br>

<p align="center">
<img src="docs/screenshots/devices.png" width="220" alt="Printers">
<img src="docs/screenshots/workbench.png" width="220" alt="Workbench with live camera">
<img src="docs/screenshots/controls.png" width="220" alt="Controls">
<img src="docs/screenshots/xyz.png" width="220" alt="XYZ jog">
<img src="docs/screenshots/filament.png" width="220" alt="Filament spool">
</p>

</details>

## 🗺️ Roadmap

- [ ] Detect the filament in use automatically from the G-code
- [ ] English (US) UI
- [ ] Print history
- [ ] Timelapses tab
- [ ] Remove objects from the bed mid-print when using *print sequence = by object*

## ⚠️ Limitations

- **LAN only:** phone and printer must be on the same network; the app has no remote access built in.
  > 💡 **Remote access via VPN:** you can still use the app away from home with a VPN that routes your home
  > network (IP forwarding / subnet routing), e.g. a **Tailscale subnet router** or **ZeroTier managed routes**.
  > A device on the printer's LAN (PC, Raspberry Pi, router) advertises the LAN subnet; with the VPN on, the
  > phone reaches the printer's IP as if it were home. Nothing changes in the app.
- **Tested hardware:** Creality K1C (stock firmware) + Samsung S24 Ultra. Other K1-family printers may work, untested.
- **Android only**, arm64 builds; dark theme and pt-BR UI only.

## 🔧 Build

Requires the Flutter SDK (see `pubspec.yaml` for the Dart constraint).

```bash
git config core.hooksPath tools/hooks   # format, analyze and tests on every commit
flutter pub get
flutter test
flutter build apk --release --split-per-abi --target-platform android-arm64
```

Release signing reads `android/key.properties` (not versioned; keystore kept outside the repo). Without it, sign
with your own key or build debug.

## 📚 Docs

| What | Where |
|---|---|
| Working rules for agents and the ticket flow | [`CLAUDE.md`](CLAUDE.md) |
| Architecture and feature map | [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) |
| Printer, camera and Android facts | [`docs/printer-facts.md`](docs/printer-facts.md) |
| Decisions | [`docs/adr/`](docs/adr/) |
| Licences per part of the repo | [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md) |
| Vocabulary | [`GLOSSARY.md`](GLOSSARY.md) |
| Review rules | [`CODING_STANDARDS.md`](CODING_STANDARDS.md) |
| Debugging tools (adb, logcat, monitors) | [`tools/README.md`](tools/README.md) |
| Tickets | `.scratch/<feature>/issues/` |

## 📜 Licence and credits

K1C Lite's own code: [PolyForm Noncommercial 1.0.0](LICENSE) — noncommercial use only; forks, changes and
redistribution are allowed for noncommercial purposes, as long as the licence (text or link) and the line
`Required Notice: Copyright (c) 2026 xLuntt` go with every copy. Copyright (c) 2026 xLuntt.

- Printer client core pruned from [Mobileraker](https://github.com/Clon1998/mobileraker) 2.9.14 by Patrick Schmidt
  (`packages/moonraker_core`, Mobileraker License v2, noncommercial only).
- Patched [flutter_webrtc](https://github.com/flutter-webrtc/flutter-webrtc) 1.6.3 (`packages/flutter_webrtc`, MIT).

What each part is licensed under, and what was changed: [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md).
Not affiliated with or endorsed by Creality; "Creality" and "K1C" are their trademarks.
