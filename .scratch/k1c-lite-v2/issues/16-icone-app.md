# 16 — Ícone do app
Status: done

## Request (2026-11-19)
Replace the app icon with APP_K1C/Design/"Icone app.svg" (green "K" on a dark #1E272C rounded square).

## Decisions
- Legacy launcher PNGs (mdpi…xxxhdpi) rendered from the SVG (ffmpeg/librsvg); adaptive icon (Android 8+):
  background #1E272C, foreground = the SVG's K polygons as a vector drawable.
- Notification icon (ticket 14 asked for the app icon in green) becomes the same K in its own greens.

## Comments
- 2026-11-19 implemented (APK builds/k1c-lite-v2-16-icone-arm64.apk; also carries 14 + 15). mipmap-*/ic_launcher.png
  rendered from the SVG with ffmpeg (librsvg); mipmap-anydpi-v26/ic_launcher.xml + drawable/ic_launcher_foreground.xml
  (viewport 1344, offset 160: the SVG's 896-unit squircle = the 72 dp visible area) + values/ic_launcher_background.xml;
  drawable/ic_stat_k1c.xml = the K centred in a 560 viewport. Preview checked with a circular mask (ffmpeg).
- 2026-11-19 user: icon OK; "Impressão finalizada" arrived with thumbnail (ticket 14 end detection works), but the status-bar
  K was white/grey. Cause: Android tints every VECTOR small icon as a template (only bitmap icons keep their colours —
  the old Flutter PNG showed coloured). Fix: drawable-*dpi/ic_stat_k1c.png (24 dp, transparent, K in its greens, rendered
  with ffmpeg) replaces drawable/ic_stat_k1c.xml. APK rebuilt (same name).
- 2026-11-19: validated by the user on the S24 (APK builds/k1c-lite-v2-16-icone-arm64.apk).
