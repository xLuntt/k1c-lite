# 0004 — Reference app assets: personal use only

Status: accepted (2026-11-10)

## Decision
Creality Cloud Lite 3.2.0 is the pinned reference (XAPK SHA-256 in GLOSSARY.md). Its images (dark variants), dark-theme colours and pt_BR strings are copied into the app. Visual fidelity target is "looks alike", not pixel-exact. Dark theme only; pt_BR only. RE artifacts (jadx, apktool, blutter, extracted assets) stay out of git.

## Consequences
The app bundled Creality artwork and must not be distributed publicly. Moving to a newer reference version is an
explicit task.

Update 2026-11-22 (v2/22, v2/23): every Creality image was replaced (the author's own photos and drawings, MDI icons,
a wheel drawn in code) and `assets/creality/` deleted.

Update 2026-11-22 (v2/24, v2/25): the palette is a common dark scheme (near-black greys, one accent) in the style
of the reference app, not material copied from it; every hex was nudged so none is an exact copy. Short pt-BR labels
are generic phrases; the few long, characteristic sentences were rewritten in the app's own words. Only the git
history that still holds the old images is left before publishing (v2/26).

Update 2026-11-22 (v2/26): git history squashed and force-pushed; no commit holds Creality images any more, so this
ADR no longer blocks publishing.
