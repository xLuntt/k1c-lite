# 24 — Paleta descrita como própria
Status: done

## Request (2026-11-22)
Do not replace the colours. Reword comments and docs: the palette is a common dark scheme inspired by the reference
app, not "Creality material". Optional extra margin: nudge the hex values a few points so none is an exact copy.

## Decisions
- Every hex taken from the reference (theme palette, green accent, the few literal colours in `lib/`) nudged by +1 per
  channel (e.g. green `#46E96E` → `#47EA6F`); teal and money (Tailwind values) and the launcher colours (user's own)
  unchanged. The wheel's outer disc now uses `K1cColors.cardHigh`.
- Docs: `theme.dart` comment, ADR 0004 (update), ADR 0009, README, GLOSSARY ("Reference app"), THIRD_PARTY_NOTICES.

## Comments
- 2026-11-22 done together with v2/25 (one APK).
- 2026-11-22 code review fixes: the divider colour `#2E3138` (from the reference palette) was missed; nudged to
  `#2F3239` and named `K1cColors.divider`. Wheel painter now uses palette colours only (`surface`, `textSecondary`);
  the notification green reuses `AccentTheme.green`; `#EFF0F3` named `K1cColors.photoBackdrop`.
- 2026-11-22: validated by the user on the S24.
