---
id: slides
schema: package-contract
watches:
  paths:
    - "template/lib/slides.typ"
  review_after: 90d
---

# slides — 16:9 Deck

One `deck` rule and one function per page layout.

## Interface

- `deck` sets product, mode, title, author, date and language [template/lib/slides.typ:deck].
- Layouts: `cover`, `section`, `slide`, `quote-slide`, `closing`, `two-up` [template/lib/slides.typ:slide].

## Invariants

- The page is 960 by 540 points [template/lib/slides.typ:slide-size].
- The mode is dark unless `mode` or `--input mode=` says otherwise [template/lib/slides.typ:deck].

## Side effects

- Updates the theme and product states [template/lib/slides.typ:deck].

## Verification

`scripts/check.sh` compiles the deck in both modes.
