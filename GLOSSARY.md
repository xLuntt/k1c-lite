# K1C Lite

A LAN-only Android app to watch and drive a Creality K1C from the phone, looking like Creality Cloud Lite but
without Creality's cloud.

## Printer and its connections

**Printer**:
One K1C (or compatible) reached by IP on the local network, added by hand. Everything shown about it comes from what it reports.
_Avoid_: device, machine

**Moonraker (nexusp)**:
The printer's Moonraker-compatible API; nexusp is Creality's incomplete implementation of it.

**Port 9999 channel**:
Creality's own websocket on the printer, used for what Moonraker lacks: the light, the printer's print state and remaining time, and the start of a print with Calibragem.

**Terminal**:
The Controle screen with the printer's G-code console (Klipper's responses, kept by Moonraker) and a box to send commands. "Mostrar tudo" reveals the firmware debug and temperature lines hidden by default. Its "Comandos" tab lists every known command, favourites first.
_Avoid_: console page, logs page

**Command outcome**:
What became of a G-code sent from a button or the Terminal: confirmed (the printer's state shows it, e.g. the fan at 50 %, or Klipper answered when there is nothing to watch), failed (Klipper's error, or no connection) or expired (90 s without either: "Sem resposta; a impressora pode ainda estar executando").

**Reference app**:
Creality Cloud Lite, the model for the screens, flows and dark look; the app's images, palette and wording are its own.

## Screens

**Dispositivos**:
The start screen: the list of printers with their status, plus app settings.

**Bancada**:
One printer's workbench: camera, current print, temperatures and filament.
_Avoid_: dashboard, home

**Impressão**:
The screen of the running print: progress, layer, remaining time and the pause / resume / cancel controls.

## Printing

**Calibragem**:
The printer's adaptive bed probing before a print, over the area the part occupies (from 3×3 points for a small part to 7×7 for the whole bed). Called "Calibrar antes de imprimir" in the app.
_Avoid_: auto-leveling, self-test

**Start sequence**:
What the printer does between accepting a print and printing it: nozzle wipe, homing, Calibragem.

**Print phase**:
Where a print stands as shown to the user: Preparando, Imprimindo, Pausada, Cancelando, Concluída, Cancelada, Erro.

**Printer activity**:
What a printer is doing right now, decided in one place from Klipper, its idle state and the port 9999 channel: the link, the print phase (the start sequence counts as Preparando), whether it is busy outside a print (Homing, Calibrando, Ocupada), and what that allows (start a print, extrude, pause, cancel, send without confirming). A print is active while Preparando, Imprimindo, Pausada or Cancelando.
_Avoid_: printer state, status

**Layer**:
A slice of the part as the slicer cut it; layers can have different heights, so the count comes from the file itself.

**Remaining time**:
The time left as the printer's own screen shows it; follows speed changes at once.

**Speed preset**:
One of the four print speeds offered: Alta velocidade (125 %), Padrão (100 %), Estável (50 %), Silencioso (25 %).

**Jog**:
Moving an axis by a fixed step.

## Camera

**Camera tile**:
The video area of a screen; it plays by itself while its screen is visible.

**Active stream**:
The single camera video of the app, shared by the tile and fullscreen; it stays alive for a short while after its screen is left, and stops when the app is minimized.

## Filament

**Spool**:
A physical roll of filament registered on the phone: material, colour, capacity, grams left and, optionally, price.
_Avoid_: roll (in code), carretel and rolo are both fine in Portuguese UI text

**Base filament**:
The material whose data (density) a spool named by the user ("Outro", e.g. "Hyper PETG") uses; the name is only shown.

**Spool in use**:
The spool the next prints are deducted from, one per printer.

**Consumption**:
Filament deducted from the spool in use for each finished print, as the printer recorded it (purge included).

**Price per kg**:
What a spool costs per kilogram, entered per kg or per spool; spent value and print cost derive from it.

## Notifications

**Print notification**:
The ongoing notification of a running print (progress and remaining time) and the alert when it finishes or fails.

## Process

**Ticket**:
One requested change, settled in a short grill, implemented, and done when the user validates it on the S24 ("validado").
_Avoid_: stage, task
