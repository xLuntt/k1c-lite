# 0009 — Licensing: PolyForm Strict for own code, third parties keep theirs

Status: superseded by 0010 (licence of own code); the rest still holds

## Context
The user wants the repository to be publishable later while allowing only personal use: no commercial use and no
distribution. The app bundles a pruned Mobileraker core (Mobileraker License v2: noncommercial, notice must be kept),
a patched flutter_webrtc (MIT) and Creality artwork (ADR 0004, no licence). Before this decision the repo had no
`LICENSE`, `packages/moonraker_core` shipped without Mobileraker's licence, and one copied file had lost its
copyright header.

## Decision
- K1C Lite's own code: [PolyForm Strict 1.0.0](../../LICENSE), Required Notice "Copyright (c) 2026 xLuntt".
  It allows noncommercial use only and forbids distribution and derived works.
- `packages/moonraker_core` carries Mobileraker's `LICENSE` verbatim and keeps every original copyright header;
  `packages/flutter_webrtc` keeps its MIT `LICENSE` and `NOTICE`. Each package's `LICENSE` also feeds the in-app
  licence page (Settings → "Licenças de código aberto").
- `THIRD_PARTY_NOTICES.md` maps every part of the repo to its licence and lists the changes made to vendored code.

## Consequences
- A copied third-party file keeps its header; new vendored code needs its licence file and a line in
  `THIRD_PARTY_NOTICES.md`.
- PolyForm Strict cannot restrict Mobileraker's or flutter_webrtc's code beyond their own licences: someone may still
  reuse those parts under their original terms.
- The repo can go public only once no Creality material is left, the git history included (ADR 0004; images,
  colours and strings done in v2/22-25, history in v2/26); the licence files themselves no longer block it.
