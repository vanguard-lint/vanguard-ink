// Design tokens shared by the slide and report templates.
// Source of truth: the Vanguard websites (red / black / white, one accent),
// the `vanguard check --format pretty` palette and the product READMEs.

#let brand = (
  red: rgb("#e74539"),
  red-bright: rgb("#f2564a"),
  red-deep: rgb("#c53b30"),
  black: rgb("#0a0a0b"),
  night: rgb("#121214"),
  surface: rgb("#141416"),
  ink: rgb("#16181d"),
  paper: rgb("#f6f5f4"),
  white: rgb("#ffffff"),
  grey: rgb("#9aa0a6"),
  graphite: rgb("#5f6368"),
  disc: rgb("#d9d7d8"),
)

#let fonts = (sans: "Overpass", mono: "Overpass Mono")

#let themes = (
  dark: (
    name: "dark",
    bg: brand.night,
    surface: rgb("#1a1a1d"),
    text: rgb("#f5f5f5"),
    muted: brand.grey,
    line: rgb("#ffffff24"),
    line-strong: rgb("#ffffff4d"),
    accent: brand.red-bright,
    accent-soft: rgb("#f2564a24"),
    disc: rgb("#c9c9c9"),
    disc-ink: brand.black,
    rule: rgb("#5b5b60"),
    code-bg: brand.black,
    ok: rgb("#7fd88f"),
    bad: rgb("#e06c75"),
    warn: rgb("#f5a742"),
    unknown: rgb("#9d7cd8"),
  ),
  light: (
    name: "light",
    bg: brand.white,
    surface: brand.paper,
    text: brand.ink,
    muted: brand.graphite,
    line: rgb("#0000001f"),
    line-strong: rgb("#00000047"),
    accent: brand.red,
    accent-soft: rgb("#e745391a"),
    disc: brand.disc,
    disc-ink: brand.ink,
    rule: brand.grey,
    code-bg: brand.surface,
    ok: rgb("#2f7016"),
    bad: rgb("#ad0300"),
    warn: rgb("#7a5b00"),
    unknown: rgb("#6b4fb0"),
  ),
)

// The active theme. Set by the `deck` and `report` show rules.
#let theme-state = state("vanguard-theme", themes.light)

// Products of the ecosystem. Taglines are the ones in each README.
#let _mark(file) = "../assets/logos/" + file
#let products = (
  vanguard: (
    name: "vanguard",
    tagline: "Making agentic systems truly verifiable",
    repo: "github.com/vanguard-lint",
    mark: _mark("vanguard.svg"),
  ),
  spec: (
    name: "vanguard-spec",
    tagline: "Specs go stale. Vanguard makes the staleness visible.",
    repo: "github.com/vanguard-lint/vanguard-spec",
    mark: _mark("vanguard.svg"),
  ),
  lend: (
    name: "vanguard-lend",
    tagline: "Agents need access to APIs. They do not need the keys.",
    repo: "github.com/vanguard-lint/vanguard-lend",
    mark: _mark("vanguard.svg"),
  ),
  ledger: (
    name: "ledger",
    tagline: "Multi-agent work drifts in chat and markdown. Ledger makes shared state deterministic.",
    repo: "github.com/vanguard-lint/ledger",
    mark: _mark("ledger.svg"),
  ),
  copybara: (
    name: "copybara",
    tagline: "Writing migrated code is no longer the bottleneck. Proving behavioral parity is.",
    repo: "github.com/vanguard-lint/copybara",
    mark: _mark("copybara.svg"),
  ),
  workloop: (
    name: "workloop",
    tagline: "Self-hosted software factory",
    repo: "github.com/vanguard-lint/workloop",
    mark: _mark("workloop.svg"),
  ),
  factory: (
    name: "ADLC Factory",
    tagline: "Agent làm phần nặng, con người đứng ở 3 điểm duyệt",
    repo: "github.com/vanguard-lint/vanguard-factory",
    mark: _mark("vanguard.svg"),
  ),
  arisu: (
    name: "arisu",
    tagline: "Read the system. Discover the limits",
    repo: "github.com/vanguard-lint/arisu",
    mark: _mark("vanguard.svg"),
  ),
)

#let product-state = state("vanguard-product", products.vanguard)

// Accepts a key of `products` or a dictionary with the same fields.
// `mark` in a custom dictionary may be content, e.g. `image("my.svg")`.
#let resolve-product(product) = {
  if type(product) == str {
    assert(product in products, message: "unknown product: " + product)
    products.at(product)
  } else {
    products.vanguard + product
  }
}

#let mark-of(product, height: 1em, width: auto) = {
  if type(product.mark) == str {
    image(product.mark, height: height, width: width, fit: "contain")
  } else {
    box(height: height, width: width, product.mark)
  }
}
