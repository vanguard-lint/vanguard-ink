---
id: tokens
schema: package-contract
watches:
  paths:
    - "template/lib/tokens.typ"
    - "template/assets/logos/**"
  review_after: 90d
---

# tokens — Design Tokens and Products

Holds every colour, font name and product identity.

## Interface

- `brand`, `fonts` and `themes` give the colours of the `dark` and `light` modes [template/lib/tokens.typ:themes].
- `products` lists name, tagline, repository and mark per product [template/lib/tokens.typ:products].
- `resolve-product` takes a key or a dictionary [template/lib/tokens.typ:resolve-product].

## Invariants

- An unknown product key stops the build [template/lib/tokens.typ:resolve-product].
- A custom product inherits the missing fields of `vanguard` [template/lib/tokens.typ:resolve-product].

## Side effects

- Declares the two states that carry the active theme and product [template/lib/tokens.typ:theme-state].

## Verification

`scripts/check.sh` compiles the samples that read these tokens.
