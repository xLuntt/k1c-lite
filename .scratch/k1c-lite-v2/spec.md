# Spec: K1C Lite v2 (user feature requests after v1)

Requests collected 2026-11-12, refined in a grill (answers G1–G21 recorded in each ticket). Same process as v1:
one ticket at a time, next only after the user validates on the S24; APK per round in `APP_K1C/builds`.

Design inputs (outside git, personal use — ADR 0004; copy what is used into `assets/design/`):
- `APP_K1C/Design/`: `Modelo Tela Resumo.png`, `Impressora atual.png` (red box = keep, yellow = remove), `K1C MODELO.png`,
  `Slider, modelo.png`, `Roda de temperatura.webp`, `Comportamento tela de temperatura.mp4`, icons
  (`Icone Bico Extrusão .webp`, `Icone Cama aquecida.webp`, `Icone Camara extrrusão.webp`, `Icone fan.webp`),
  fan references (`Referencia bico ventilador auxiliar|camara|extrusão.webp`).
- `APP_K1C/rolo/`: spool `n1..n8-corpo.webp` (n1 full … n8 empty) + `n1..n7-fio.webp` (grey filament layer, tint with spool colour).

## Order (G21 A)
1. Velocidade (bug) — `issues/01`
2. Tela inicial Dispositivos — `issues/02`
3. Informações do dispositivo — `issues/03`
4. Ventiladores — `issues/04`
5. Temperatura (roda) — `issues/05`
6. Filamento — `issues/06`
7. Altura Z automática — `issues/07`
8. Configurações na tela inicial + temas (verde, teal #14B8A6) — `issues/08`
9. Câmera automática — `issues/10`
10. Tempo restante (misto fatiador → ritmo real) — `issues/09`
11. Camada pela 9999 sem metadados — `issues/11`
