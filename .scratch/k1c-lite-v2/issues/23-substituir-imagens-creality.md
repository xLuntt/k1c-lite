# 23 — Substituir as imagens restantes da Creality
Status: done
Blocked by: 22

## Request (2026-11-22)
Finish removing Creality artwork from the app, so the repo can be published (ADR 0004, ADR 0009). Follows v2/22,
which replaced the fan photos and the K1C picture. The user makes the new images in `../Design`; this ticket wires
them in and removes the rest. To be worked in another conversation: start with a short grill.

## Inventory (2026-11-22)
`assets/creality/` has 121 files (3.1 MB) copied from Creality Cloud Lite 3.2.0. Only 3 are used by the app:

| Asset | Used in | What it shows |
|---|---|---|
| `m_devices_bg_box_list_empty.webp` | `lib/ui/devices_page.dart:253`, `lib/ui/bancada_page.dart:123` | Empty-state illustration (no printer / nothing on the bench) |
| `bg_list_empty_print.webp` | `lib/ui/files/files_page.dart:243` | Empty file list illustration |
| `icon_file_gcode.webp` | `lib/ui/files/gcode_thumbnail.dart:22` | Placeholder when a G-code file has no thumbnail |

The other 118 files (including `assets/creality/Icones/`) are referenced nowhere in `lib/` and can be deleted.

To confirm with the user (origin unknown; were they made by the user or taken from Creality's app?):
- `assets/design/`: `icon_bed.webp`, `icon_chamber.webp`, `icon_nozzle.webp`, `icon_fan.webp`, `temp_wheel.webp`
  (from `../Design`: "Icone …" files and `Roda de temperatura.webp`).
- `assets/rolo/`: spool drawings `n1..n8-corpo.webp`, `n1..n7-fio.webp`.
- Not Creality: launcher icon (v2/16, from `../Design/Icone app.svg`) and notification icon `ic_stat_k1c.png`.

## Decisions (grill 2026-11-22)
- Origin, confirmed by the user: `icon_nozzle`, `icon_bed`, `icon_chamber` and `temp_wheel` were copied from
  Creality's app → replace. `icon_fan.webp` and `assets/rolo/` were made by the user → keep, listed as own material.
- Icons come from Pictogrammers MDI through the package `material_design_icons_flutter` (install approved by the
  user). Tinted as today (`K1cColors.textSecondary` where the old image was tinted); same size as the old image.
  - Nozzle `printer-3d-nozzle-heat`, bed `radiator`, chamber `home-thermometer-outline` (`TempIcons` changes from
    asset paths to `IconData`; callers in Dispositivos, Bancada, Controle, Impressão follow).
  - Empty states: Dispositivos/Bancada `printer-3d-off`, Arquivos `folder-open-outline`; G-code with no thumbnail
    `file-code-outline`. Texts unchanged.
- Temperature wheel: drawn in code (CustomPainter: ring with ticks and a gradient in the app's colours), spinning
  exactly as today while heating; look validated by the user on the S24.
- Delete all of `assets/creality/` (the 118 unused files too) and its `pubspec.yaml` entry; delete the replaced
  files in `assets/design/` (`icon_nozzle`, `icon_bed`, `icon_chamber`, `temp_wheel`).
- `THIRD_PARTY_NOTICES.md`: add MDI icons (Pictogrammers Free License / Apache 2.0) and the package licence; list
  `icon_fan` and the spool drawings as the user's own.
- Out of scope: squashing the git history (separate ticket, when publishing); Creality colours and strings.

## Done when
- No file from Creality Cloud Lite is left in `assets/` and `pubspec.yaml` no longer lists `assets/creality/`.
- `THIRD_PARTY_NOTICES.md` ("Creality material") and ADR 0004 are updated to say what is left (colours and strings
  are a separate ticket).
- analyze clean, tests pass, APK validated on the S24.

## Comments
- 2026-11-22 the package `material_design_icons_flutter` 7.0.7296 (latest) does not compile on the current Flutter
  (`IconData` is now `final`; the package extends it). With the user's OK it was dropped: the official webfont
  `@mdi/font` 7.4.47 is vendored in `assets/fonts/` (family `MDI`, licence `MDI-LICENSE.md`, also registered in the
  app's licence page) and `lib/ui/k1c_icons.dart` declares the 6 icons as `const IconData` (code points checked
  against the font's `_variables.scss`; `test/k1c_icons_test.dart` reads the font's cmap). Release build tree-shakes
  the font from 1.3 MB to 1.6 KB.
- Wheel: `_WheelPainter` in `temperature_sheet.dart` (outer disc + 120 ticks, accent track with a dark-at-the-bottom
  sweep, dark centre); takes the accent colour directly, so `accentHueFilter()` was removed. Orbiting ring unchanged.
- Deleted `assets/creality/` (121 files) and `assets/design/icon_{nozzle,bed,chamber}.webp`, `temp_wheel.webp`.
  `THIRD_PARTY_NOTICES.md` (MDI, own images, what is left of Creality), ADR 0004 and `docs/ARCHITECTURE.md` updated.
- analyze clean, 214 tests pass. APK `builds/k1c-lite-v2-23-sem-imagens-creality-arm64.apk`, installed on the S24.
  Check: Dispositivos/Bancada temperatures (bico, mesa, câmara icons); Controle → Mesa/Bocal tiles; Temp sheet (new
  wheel, heater selector icons, ring orbiting while heating; Tema teal too); Impressão parameters; Arquivos file with
  no thumbnail; empty states (Dispositivos with no printer, Arquivos empty); Configurações → Licenças lists MDI.
- 2026-11-22: validated by the user on the S24.
- 2026-11-22 code review fixes: the empty states became 120 px MDI icons tinted `textSecondary` (the old
  illustrations were untinted, 160/140 px), approved by the user on the S24; now one `EmptyState` widget
  (`lib/ui/empty_state.dart`). `TempIcons` replaced by `Heater.icon` + `K1cIcons`; the licence page reads
  `assets/fonts/MDI-LICENSE.md` (`lib/app/licences.dart`) instead of a copy in code; stale comments fixed.
