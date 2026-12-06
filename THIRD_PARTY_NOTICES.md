# Licences and third-party notices

## K1C Lite's own code

Everything in this repository that is not listed below — `lib/`, `test/`, `tools/`, `android/` (app module),
`docs/`, and the project files at the root — is **Copyright (c) 2026 xLuntt** and licensed under the
[PolyForm Noncommercial License 1.0.0](LICENSE): use for noncommercial purposes only (personal, hobby, study).
Forks, changes and redistribution (changed or not) are allowed for noncommercial purposes; whoever passes on a copy
must pass on the licence (its text or URL) and the line `Required Notice: Copyright (c) 2026 xLuntt`. New code a
fork adds may use any licence, but the parts taken from here stay under this one. Commercial use: ask the author.

The parts below keep their own licences. Their terms apply to those parts, not PolyForm Noncommercial.

## `packages/moonraker_core` — Mobileraker License v2 (noncommercial)

Pruned copy of the `common/` package of [Mobileraker](https://github.com/Clon1998/mobileraker) 2.9.14,
Copyright (c) 2023-2026 Patrick Schmidt. Full licence: [`packages/moonraker_core/LICENSE`](packages/moonraker_core/LICENSE).

- Commercial use is prohibited without written permission from Patrick Schmidt (dev@mobileraker.com).
- Redistribution, with or without changes, is allowed only for noncommercial purposes and must keep the copyright
  notice and the licence.

Changes made here: everything outside the Moonraker JSON-RPC client, DTOs and services was removed (Firebase, ads,
purchases, notifications, Obico/OctoEverywhere, UI; see `docs/adr/0001-clean-flutter-app-on-mobileraker-core.md`),
plus the barrel file `lib/moonraker_core.dart`. The original copyright headers are kept in every copied file.

Because the app is built on this package, **the app as a whole, compiled or not, can never be used commercially**,
whatever licence applies to K1C Lite's own code.

## Camera signalling in `lib/camera/` — Mobileraker License v1 (noncommercial)

`lib/camera/creality_signalling.dart` and `lib/camera/creality_webrtc_view.dart` adapt the Creality local WebRTC
signalling (`_connectCreality()`: offer, ICE gathering, POST to `:8000/call/webrtc_local`) from Mobileraker Pro
([mobileraker_pro_pub](https://github.com/Clon1998/mobileraker_pro_pub), as bundled with Mobileraker 2.9.14),
Copyright (c) Patrick Schmidt. Licence: [`assets/licenses/MOBILERAKER-PRO-LICENSE.md`](assets/licenses/MOBILERAKER-PRO-LICENSE.md),
also shown in the app's licence page. Same terms as above: noncommercial use only, notice kept. Rewritten for this
app (one shared connection, software-only H.264, watchdog); the camera-streamer/go2rtc/WHEP paths were not taken.

## `packages/flutter_webrtc` — MIT

[flutter-webrtc](https://github.com/flutter-webrtc/flutter-webrtc) 1.6.3, Copyright (c) 2018 湖北捷智云技术有限公司.
Licence: [`packages/flutter_webrtc/LICENSE`](packages/flutter_webrtc/LICENSE); bundled third-party code (Apache-2.0
Shiguredo encoder wrapper, react-native-webrtc, svpng) listed in
[`packages/flutter_webrtc/NOTICE`](packages/flutter_webrtc/NOTICE) and `third_party/`.

Taken from the copy vendored in Mobileraker 2.9.14, which already carried the software-decoder factory
(`CustomVideoDecoderFactory`). Changes made here (marked `K1C` in the code): H.264 decoded only by Android software decoders
(`android/src/main/java/org/webrtc/video/CustomVideoDecoderFactory.java`, ADR 0003) and a renderer-lookup fix
(`android/src/main/java/com/cloudwebrtc/webrtc/MethodCallHandlerImpl.java`, ticket v2/19).

## `assets/fonts/materialdesignicons-webfont.ttf` — Apache 2.0

[Material Design Icons](https://pictogrammers.com/library/mdi/) webfont from `@mdi/font` 7.4.47, by the
Pictogrammers icon group, unchanged. Licence (Pictogrammers Free License: icons and fonts Apache 2.0):
[`assets/fonts/MDI-LICENSE.md`](assets/fonts/MDI-LICENSE.md); also shown in the app's licence page. Icons used are
listed in `lib/ui/k1c_icons.dart` (ticket v2/23).

## Images made by the author

`assets/design/` (fan reference photos, K1C picture, fan icon), `assets/rolo/` (spool drawings), the launcher icon
and the notification icon `ic_stat_k1c.png` were made by the author and fall under K1C Lite's own licence above.

## Pub dependencies

Packages fetched by `flutter pub get` (Riverpod, http, shared_preferences, flutter_local_notifications, …) keep their
own licences. The app lists all of them, with the two packages above, under Settings → "Licenças de código aberto".

## Creality

K1C Lite imitates the screens and dark look of Creality Cloud Lite but bundles none of its material (ADR 0004): the
images were replaced in v2/22-23, the palette is a common dark scheme with its own hex values (v2/24), and the
wording is the app's own (v2/25). The git history was squashed (v2/26), so no commit holds the copied images
either. "Creality", "K1C" and "Creality Cloud" are Creality's trademarks, named only to say which printer the app
talks to; K1C Lite is not affiliated with or endorsed by Creality.
