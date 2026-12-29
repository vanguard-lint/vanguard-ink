---
id: ink
schema: none
watches:
  paths:
    - "template/vanguard.typ"
    - "template/lib/**"
    - "template/assets/**"
    - "template/fonts/**"
    - "template/moodboard.typ"
  review_after: 90d
bindings:
  - build-samples
---

# vanguard-ink design

vanguard-ink holds the Typst templates for slides and reports of the Vanguard ecosystem. This document is normative: a template that disagrees with it is a defect.

## Goal

A writer imports one file and gets the Vanguard look. The writer never picks a colour or a font.

## Parts

| Part | Role |
|---|---|
| `template/vanguard.typ` | the only file a document imports |
| `template/lib/tokens.typ` | colours, fonts, themes, products |
| `template/lib/components.typ` | blocks shared by both formats |
| `template/lib/slides.typ` | the 16:9 deck |
| `template/lib/report.typ` | the A4 report |
| `template/moodboard.typ` | the mood board and design system, one sheet, 1600 points wide |
| `template/assets/` | product marks and the code theme |
| `template/fonts/` | the only fonts a build may use |

`slides` and `report` import `components` and `tokens`. `components` imports `tokens`. `tokens` imports nothing.

## Brand

- Black, white and grey carry the page. Red `#e74539` is the only accent; dark slides use `#f2564a`.
- Status colours appear only in verdicts and terminal output, as in `vanguard check --format pretty`.
- Overpass sets text. Overpass Mono sets names, labels, commands and figures.
- Cover, section and closing pages are black in every mode.

## Build

- No Typst package is imported, so a build works offline.
- A build ignores system fonts and reads `template/fonts/` only.
- Fonts must cover Vietnamese. Glyph fallback is off.
- The compiler is Typst 0.15 or later. `bin/` may hold a local copy and is never committed.

## Verification

`scripts/check.sh` compiles the dark deck, the light deck, the report and the mood board. A clean compile does not prove layout: whoever changes a size or a spacing looks at every page of the samples before review.

## Limits

- Text that is too long for its box is not detected.
- The status colours repeat the CLI palette by value; nothing keeps the two in step.
