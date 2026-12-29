---
id: components
schema: package-contract
watches:
  paths:
    - "template/lib/components.typ"
    - "template/assets/vanguard-code.tmTheme"
  review_after: 90d
---

# components — Shared Blocks

Blocks that work in a slide and in a report.

## Interface

- Text blocks: `eyebrow`, `statement`, `principles`, `callout` [template/lib/components.typ:callout].
- Boxes and figures: `card`, `cards`, `stats`, `vtable`, `verdict` [template/lib/components.typ:card].
- Diagrams and output: `flow`, `lifecycle`, `terminal` [template/lib/components.typ:flow].
- `code-style` styles inline and block code [template/lib/components.typ:code-style].

## Invariants

- A block follows the active theme [template/lib/components.typ:themed].
- Cards and callouts never split over two pages [template/lib/components.typ:card, template/lib/components.typ:callout].
- Terminal and code blocks stay dark in both modes [template/lib/components.typ:terminal].

## Side effects

- None: every block only returns content [template/lib/components.typ:themed].

## Verification

The samples use the blocks; a person checks the pages.
