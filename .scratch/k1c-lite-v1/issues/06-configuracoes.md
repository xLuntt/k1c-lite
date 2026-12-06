# 06 — Configurações
Status: done
Blocked by: 05

## Scope
Edit/remove printer (name, IP), app info. Anything else only on user request.

## Comments
- 2026-11-12 implemented (APK builds/k1c-lite-06-configuracoes-arm64.apk, app v1.0.0).
  Configurações: Impressoras group (live status dot, add) → PrinterSettingsPage (name/IP, edit via AddPrinterPage,
  printer info, remove with confirmation); Sobre (version, LAN-only note, license page).
- nexusp info (read-only): printer.info hostname K1C-0000, software_version "?" (hidden), cpu_info "2 core ?" (hidden);
  server.info nexusp_version v0.1.1, api_version_string 1.4.0, no moonraker_version. :9999 has no useful firmware version.
- 2026-11-12: approved by the user on the S24 ("Aprovado"). v1 complete.
