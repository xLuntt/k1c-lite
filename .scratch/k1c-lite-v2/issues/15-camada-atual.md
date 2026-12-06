# 15 — Camada atual/total errada na tela de impressão (bug)
Status: done

## Report (2026-11-19)
temperature_tower_PETG_59m29s: "Camada 2/15" (real total 250). File detail shows "Altura do modelo 3.0 mm".

## Findings (read-only: metadata + gcode download)
- Moonraker metadata object_height = 3 for the tower (wrong; gcode says max_z_height 50.00, 250 layers).
- Body2: 388 `;Z:` layers over 50 mm (variable/adaptive layer height) — layer_count 388 was RIGHT; the v1 choice
  "total from object height" (250) was wrong.
## Decisions
- Total = slicer layer_count (print_stats.info still wins when Klipper provides it); height-based only as a fallback.
- Current = number of `;Z:` layer markers (OrcaSlicer/Prusa/Creality Print) at or below the filtered nozzle Z, from the
  gcode itself (streamed once per file over the LAN, read-only); fallback Z/layer-height clamped to the total.

## Comments
- 2026-11-19 implemented (APK builds/k1c-lite-v2-15-camada-arm64.apk, also carries the v2/14 notification fix).
  lib/print/layer_table.dart (+ test/layer_table_test.dart, fixtures body2_layers.txt / tower_layers.txt from the real
  gcodes), PrintJob.of(layers:) total = info ?? layer_count ?? table ?? height; layerTableProvider streams the gcode
  (utf8 allowMalformed, only `;Z:` lines kept). Known: file detail "Altura do modelo" still shows Moonraker's object_height.
- 2026-11-19: validated by the user on the S24 (APK builds/k1c-lite-v2-16-icone-arm64.apk).
