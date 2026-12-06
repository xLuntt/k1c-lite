# Spec: K1C Lite v1

LAN-only Android app for the user's Creality K1C that looks like Creality Cloud Lite 3.2.0 (dark, pt_BR) and talks to the printer directly. Decisions: `docs/adr/0001`–`0004`; vocabulary: `GLOSSARY.md`.

## Process
Implemented stage by stage. A stage is done only when the user validates it on the S24 Ultra; the next stage starts after that. New features beyond this spec only on the user's request.

## Stages
1. Project + connection + Bancada (`issues/01`)
2. Controle (`issues/02`)
3. Camera (`issues/03`)
4. Arquivos (`issues/04`)
5. Impressão (`issues/05`)
6. Configurações (`issues/06`)

## Out of scope
Login/account, community, models, cloud G-code, slicer profiles, push/messages, firmware, groups/multi-device, Mobileraker extras (console, macros, Spoolman, job queue, config editor), light theme, languages other than pt_BR, iOS.

## Reference material (not in git)
Scratchpad RE output: jadx, apktool, blutter (`asm/` per Dart file, e.g. `module_device/.../device_detail_fdm_page.dart`), extracted flutter assets (`packages/module_resource/asset/images`, incl. `dark/`).
