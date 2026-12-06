# 04 — Arquivos tab
Status: done
Blocked by: 03

## Scope
Reference: `device_local_file_list_page`. List gcodes via Moonraker (thumbnails: metadata or :9999 `/downloads/thumbnail/` — verify), sort, print (`printer.print.start` — verify nexusp support), delete, rename. Starting a print disabled while printing.

## Acceptance
List matches printer; print/delete/rename work on the K1C.

## Comments
- 2026-11-11 implemented (APK builds/k1c-lite-04-arquivos-arm64.apk). Verified on nexusp read-only:
  `server.files.get_directory {path: gcodes, extended: true}` over ws returns every file WITH slicer metadata
  + thumbnails (one call, fixture test/fixtures/k1c_get_directory.json); thumbnails via HTTP
  `:7125/server/files/gcodes/.thumbs/<name>-300x300.png`. Flat dir (only `.thumbs`).
  Not probed (would mutate): `printer.print.start {filename}`, `server.files.delete_file {path: gcodes/x}`,
  `server.files.move {source, dest}` — standard Moonraker; user validates on the device.
- Code: lib/files/gcode_files.dart (pure: parse, FileSort, renameError, canStartPrint, formatters; tests in
  test/gcode_files_test.dart), PrinterSession.listGcodes/startPrint/deleteGcode/renameGcode + fileListChanged
  (notify_filelist_changed), gcodeFilesProvider, lib/ui/files/{files_page,file_detail_page,file_actions,gcode_thumbnail}.dart.
- UX: Bancada "Arquivos locais" → list (sort menu, pull-to-refresh, ⋮/long-press: Imprimir/Renomear/Excluir) → detail
  (thumbnail, metadata, Imprimir). All with confirmation; print disabled while printing/paused; deleting the file being
  printed is blocked; after print start → back to Bancada.
- 2026-11-11: validated by the user on the S24 ("Funcionou").
