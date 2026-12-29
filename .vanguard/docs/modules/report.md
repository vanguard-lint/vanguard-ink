---
id: report
schema: package-contract
watches:
  paths:
    - "template/lib/report.typ"
  review_after: 90d
---

# report — A4 Report

A black cover, an optional table of contents and numbered sections.

## Interface

- `report` takes product, title, subtitle, author, date, version, status and `toc` [template/lib/report.typ:report].

## Invariants

- The report is always light; only the cover is black [template/lib/report.typ:report].
- A cover field without a value is left out [template/lib/report.typ:report].
- A status shows on the cover and in every footer [template/lib/report.typ:report].

## Side effects

- Updates the theme and product states and resets the page counter [template/lib/report.typ:report].

## Verification

`scripts/check.sh` compiles the report.
