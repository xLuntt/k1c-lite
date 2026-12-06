# 28 — Terminal: aba com a lista de comandos
Status: done
Blocked by: 27

## What
A list of the G-code commands for easy access, as a tab inside the Terminal.

## Decisions (grill 2026-11-29)
- Q1 A: the Terminal gets tabs at the top, "Console" | "Comandos" (not a separate Controle tile).
- Q2 A: "Comandos" lists every known command (the printer's `printer.gcode.help` + Klipper's standard set, the same
  `ConsoleState.hints` the suggestions use), with a search field; a star marks favourites, which stay pinned at the
  top.
- Q3 A: tapping a command switches to "Console" with the command in the box (plus a space, same as a suggestion) and
  the keyboard open. Nothing is sent without the user pressing Enviar (the while-printing confirmation stays).
- Q4 A: its own ticket on top of 27 (27 is validated as it is).

## Scope
- Row: name (monospace, bold) + description (one line), star button at the end. Favourites section first ("Favoritos",
  in the order they were starred), then "Todos" sorted by name (favourites not repeated there).
- Search: case-insensitive, over name and description; it filters both sections. Empty result → "Nenhum comando".
- Favourites per printer on the phone (SharedPreferences `terminal.favorites.<printer id>`). A favourite the printer
  no longer reports stays listed (no description) so it can be unstarred.
- Console state (log, scroll, "Mostrar tudo") is kept when switching tabs. The "Mostrar tudo" switch only shows on
  the Console tab.
- Pure logic (tested): filtering by search, favourites first/no duplicates, toggling a favourite.

## Out of scope
- Favourites with parameters (e.g. `SET_FAN_SPEED FAN=side_fan SPEED=0.5`), editing descriptions, sending from the list.

## Comments
- 2026-11-29 implemented (APK builds/k1c-lite-v2-28-terminal-lista-comandos-arm64.apk), not installed (the user
  installs it).
- Logic: `CommandCatalog.sections` / `toggleFavorite` in `lib/printers/console.dart`; test/command_catalog_test.dart.
- State: `ConsoleState.favorites` + `ConsoleNotifier.toggleFavorite` (SharedPreferences `terminal.favorites.<id>`).
- Screen: TabBar "Console" | "Comandos" under the Terminal app bar; an IndexedStack keeps the Console (log, scroll,
  frozen view, typed text) alive while on Comandos. Tapping a row switches to Console and fills the box after the
  frame (focus on a hidden field would not open the keyboard). "Mostrar tudo" only on the Console tab.

- 2026-11-29: validated by the user on the S24.
