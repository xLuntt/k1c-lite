# 11 — Camada pela porta 9999 quando o arquivo não tem dados de camada
Status: wontfix
Blocked by: 09

## Request (user, 2026-11-13)
Files without layer metadata (e.g. temperature_tower_PETG_57m21s.gcode: layer_height / first_layer_height / layer_count /
estimated_time all null, only object_height 50) show "Camada --/--". Use the printer's :9999 `layer` / `TotalLayer` for them.

## Facts (observed read-only, 2026-11-11)
- :9999 pushes `layer` and `TotalLayer` (Flexi-Rex: 8/65, same as Creality's app); `layer` jumps with Z-hops (4 → 6 → 4).
- Today's PrintJob layer order: print_stats.info → Z + slicer layer heights (LayerZFilter); this adds a last fallback.

## Plan
- CrealityStatus: parse `layer`, `TotalLayer` (lib/printers/creality_channel.dart, test in creality_channel_test.dart).
- PrintJob.of gets optional crealityLayer/crealityTotal, used only when the metadata path yields null; ignore 0 / negative;
  smooth jumps (e.g. accept a lower value immediately, a jump > 1 only after it persists ~5 s, like LayerZFilter).
- printJobProvider passes crealityStatusProvider values. Tests in print_job_test.dart. Check live (read-only) on such a file.

## Comments
- 2026-11-13 read-only: for temperature_tower_PETG_57m21s.gcode :9999 also reports layer 0 / TotalLayer 0 → this fallback would
  NOT help that file. Re-evaluate with the user before implementing (maybe derive layer from Z + object_height only when
  layer_height is unknown is impossible; could show Z height instead of layer).
- 2026-11-13: cancelled by the user.
