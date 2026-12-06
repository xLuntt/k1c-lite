# 21 — Filamento "Outro" com nome próprio
Status: done
Blocked by: 06

## Decisions (grill 2026-11-21)
- Q1 A: in Adicionar/Editar filamento, tapping the "Outro" type chip opens a dialog (not an inline field).
- Q3 (user's own answer): the dialog asks for a BASE filament (PLA, PLA+, Hyper PLA, PETG, ABS, ASA, TPU, PA, PC) and a
  name (e.g. "Hyper PETG"). The spool uses the base's data (density for mm → g); the name is only how it is shown.
- Q2: the name replaces the type label everywhere (spool title in the list/bancada, "Tipo" row on Filamento, the
  insufficient-filament warning). Empty name → plain base type.
- Once named, the "Outro" chip shows the name; tapping it again reopens the dialog to edit. Picking a regular chip
  drops the custom name.
- Old spools stored as type "other" keep loading (density 1.24, shown as "Outro").
- Out of scope: remembering custom names as new chips for later spools.

## Comments
- 2026-11-21 implemented (APK builds/k1c-lite-v2-21-filamento-outro-nome-arm64.apk), awaiting validation on the S24
  (phone was offline on adb, not installed).
- Model: `Spool.customName` (JSON key "customName", optional, old spools load fine) + `Spool.label`;
  `FilamentType.bases` = every type but "other". Title/"Tipo"/insufficient warning use `label`.
  test/filament_custom_name_test.dart.
- UI: SpoolEditPage chips = bases + an "Outro" chip (pencil icon) that opens `_CustomTypeDialog` (base chips + "Nome do
  filamento", OK needs a name, max 30 chars); once named the chip shows the name and "Usa os dados de <base>" below.
- 2026-11-21: validated by the user on the S24.
