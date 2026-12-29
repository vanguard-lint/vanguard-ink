// Mood board and design system on one 1600 pt wide sheet.
// Colours, fonts and marks come from the same tokens as the slides and reports.
#import "vanguard.typ": *

#show: deck.with(title: "Vanguard — mood board & design system", mode: "dark")
#set text(size: 15pt)
#set par(leading: 0.65em, spacing: 0.9em)

#let dark = themes.dark
#let hair = 0.8pt + rgb("#ffffff1f")

#let tile(body, fill: brand.surface, inset: 24pt, stroke: hair) = block(
  width: 100%, height: 100%, fill: fill, stroke: stroke, radius: 10pt, inset: inset, clip: true, body,
)
#let label(body, fill: brand.grey) = block(below: 16pt, {
  box(baseline: -3pt, line(length: 20pt, stroke: 2pt + brand.red))
  h(8pt)
  text(font: fonts.mono, size: 11pt, weight: "semibold", tracking: 0.14em, fill: fill, upper(body))
})
#let small(body, fill: brand.grey) = text(font: fonts.mono, size: 11pt, fill: fill, body)

#let swatch(name, colour, role, on: white, border: none) = block(
  width: 100%, height: 100%, fill: colour, radius: 8pt, inset: 12pt, stroke: border,
  {
    set text(fill: on)
    text(weight: "bold", size: 14pt, name)
    place(bottom + left, {
      set text(font: fonts.mono, size: 10.5pt)
      block(below: 5pt, upper(colour.to-hex()))
      text(fill: on.transparentize(25%), role)
    })
  },
)

// One section of the sheet: a title line, then a grid of a fixed height.
#let board(title, note, body, height: 882pt, gap: 40pt) = block(below: gap, {
  grid(
    columns: (auto, 1fr, auto), column-gutter: 14pt, align: horizon,
    mark-of(products.vanguard, height: 30pt),
    text(font: fonts.mono, size: 20pt, title),
    small(note),
  )
  v(18pt)
  block(width: 100%, height: height, body)
})

#set page(width: 1600pt, height: auto, margin: 40pt, fill: brand.black)

// ───────────────────────── Board 1 · mood ─────────────────────────
#board("vanguard / mood", "black · white · one red")[
  #grid(
    columns: (1.55fr, 1fr, 1fr), rows: (1.35fr, 1fr, 0.85fr), gutter: 16pt,

    // hero
    grid.cell(rowspan: 2, tile(fill: brand.night, inset: 0pt, {
      place(left, rect(width: 10pt, height: 100%, fill: brand.red))
      place(bottom + right, dx: 130pt, dy: 120pt, mark-of(products.vanguard, height: 520pt))
      place(bottom + right, rect(width: 100%, height: 100%, fill: brand.night.transparentize(22%)))
      block(inset: (x: 48pt, y: 44pt), {
        mark-of(products.vanguard, height: 72pt)
        v(34pt)
        block(below: 22pt, {
          set par(leading: 0.34em)
          text(size: 66pt, weight: "bold", tracking: -0.03em, hyphenate: false)[Verifiable, \ not just \ trusted.]
        })
        v(10pt)
        grid(columns: (auto, 1fr), column-gutter: 10pt,
          text(fill: brand.red, "▶"),
          text(font: fonts.mono, size: 15pt, fill: brand.grey)[Making agentic systems truly verifiable])
      })
    })),

    // the accent
    tile(fill: brand.red, stroke: none, {
      set text(fill: brand.white)
      text(font: fonts.mono, size: 11pt, tracking: 0.14em)[THE ACCENT]
      place(left + horizon, text(font: fonts.mono, size: 62pt, weight: "bold")[\#E74539])
      place(bottom + left, text(size: 17pt)[One red. It marks what a person must look at.])
    }),

    // terminal
    tile(inset: 0pt, stroke: none, terminal(title: "vanguard check --format pretty")[
      #text(fill: brand.red-bright, weight: "bold")[vanguard] #text(fill: brand.grey)[— illustration] \
      #v(8pt)
      docs/CONTRACT.md #h(1fr) #text(fill: dark.ok, weight: "bold")[FRESH] \
      docs/ARCH.md #h(1fr) #text(fill: dark.bad, weight: "bold")[STALE] \
      docs/ADR.md #h(1fr) #text(fill: dark.warn, weight: "bold")[DIRTY] \
      docs/NEW.md #h(1fr) #text(fill: dark.unknown, weight: "bold")[UNOBSERVED] \
      #v(104pt)
      #text(fill: brand.grey)[\$] vanguard observe ARCH #box(width: 8pt, height: 14pt, baseline: 2pt, fill: brand.red-bright)
    ]),

    // type mood
    tile(fill: brand.paper, stroke: none, {
      set text(fill: brand.ink)
      label("Voice of type", fill: brand.graphite)
      text(size: 120pt, weight: "bold", tracking: -0.04em)[Aa]
      h(20pt)
      text(font: fonts.mono, size: 100pt)[0\#]
      place(bottom + left, text(font: fonts.mono, size: 13pt, fill: brand.graphite)[Overpass for people. Overpass Mono for facts.])
    }),

    // attestation
    tile({
      label("Human gate")
      v(4pt)
      lifecycle((("Spec", true), ("Build", false), ("Review", true), ("Ship", true)), legend: none)
      place(bottom + left, small[grey = agent · red = a person decides])
    }),

    // words
    tile({
      label("Keywords")
      set text(font: fonts.mono, size: 21pt)
      set par(leading: 0.9em)
      [deterministic #text(fill: brand.red)[·] attested #text(fill: brand.red)[·] fail-closed #text(fill: brand.red)[·] terminal-native #text(fill: brand.red)[·] hairline #text(fill: brand.red)[·] quiet #text(fill: brand.red)[·] honest about limits]
    }),

    // data path
    tile({
      label("Data path")
      v(8pt)
      flow(("agent", "gate", "API"), labels: ("no key", "key"), accent: (1,))
      place(bottom + left, small[Draw what moves. No decoration.])
    }),

    // family
    tile({
      label("Family")
      grid(
        columns: (1fr,) * 4, align: center + bottom, row-gutter: 10pt,
        ..("vanguard", "ledger", "copybara", "workloop").map(k => mark-of(products.at(k), height: 58pt, width: 70pt)),
        ..("vanguard", "ledger", "copybara", "workloop").map(k => small(products.at(k).name)),
      )
    }),
  )
]

// ───────────────────────── Board 2 · system ─────────────────────────
#board("vanguard / design system", "source: lib/tokens.typ · lib/components.typ", gap: 0pt)[
  #grid(
    columns: (1fr,), rows: (150pt, 1fr, 1fr), row-gutter: 16pt,

    // colour
    tile(inset: 16pt, grid(
      columns: (1fr,) * 11, rows: 100%, gutter: 10pt,
      swatch("Red", brand.red, "accent"),
      swatch("Red bright", brand.red-bright, "on dark"),
      swatch("Red deep", brand.red-deep, "pressed"),
      swatch("Black", brand.black, "cover", border: hair),
      swatch("Night", brand.night, "dark page", border: hair),
      swatch("Ink", brand.ink, "text", border: hair),
      swatch("Paper", brand.paper, "surface", on: brand.ink),
      swatch("Fresh", dark.ok, "verdict", on: brand.ink),
      swatch("Stale", dark.bad, "verdict", on: brand.ink),
      swatch("Dirty", dark.warn, "verdict", on: brand.ink),
      swatch("Unobserved", dark.unknown, "verdict", on: brand.ink),
    )),

    grid(
      columns: (1.25fr, 1fr, 1fr), rows: 100%, gutter: 16pt,

      tile({
        label("Typography")
        let row(spec, sample) = (small(spec), sample)
        grid(
          columns: (110pt, 1fr), row-gutter: 16pt, align: horizon,
          ..row("Display 50", text(size: 40pt, weight: "bold", tracking: -0.025em)[Cover title]),
          ..row("Title 33", text(size: 29pt, weight: "bold", tracking: -0.02em)[Tiêu đề slide]),
          ..row("Body 20", text(size: 18pt)[Được kiểm chứng, không chỉ được tin.]),
          ..row("Muted", text(size: 16pt, fill: brand.grey)[Supporting sentence in grey.]),
          ..row("Label", text(font: fonts.mono, size: 12pt, weight: "semibold", tracking: 0.14em, fill: brand.grey)[EYEBROW LABEL]),
          ..row("Mono", text(font: fonts.mono, size: 16pt)[vanguard observe DOC-ID]),
        )
      }),

      tile({
        label("Surfaces and lines")
        cards(columns: 1, card("Hairline card", kicker: "Kicker")[8pt radius, 0.7pt line, no shadow.])
        v(6pt)
        callout(kind: "tip")[Red edge: act on it.]
        callout(kind: "note")[Grey edge: context.]
      }),

      tile({
        label("Marks and accents")
        eyebrow("Section eyebrow")
        statement[One sentence that carries the page.]
        v(14pt)
        [#verdict("fresh") #h(4pt) #verdict("stale") #h(4pt) #verdict("dirty") #h(4pt) #verdict("unobserved")]
        v(18pt)
        stats(("8pt", "radius"), ("0.7pt", "hairline"), ("1", "accent"))
      }),
    ),

    grid(
      columns: (1.25fr, 1fr, 1fr), rows: 100%, gutter: 16pt,

      tile({
        label("Diagrams")
        flow(("change", "check", "verdict", "observe"), accent: (1,))
        v(20pt)
        lifecycle((("Triage", false), ("Spec", true), ("Build", false), ("Review", true), ("Verify", false), ("Ship", true)))
      }),

      tile({
        label("Logo")
        grid(
          columns: (1fr, 1fr, 1fr), rows: 104pt, gutter: 10pt,
          ..(brand.night, brand.white, brand.red).map(bg => block(
            width: 100%, height: 100%, fill: bg, radius: 8pt, stroke: hair,
            align(center + horizon, if bg == brand.red {
              text(size: 13pt, fill: white, font: fonts.mono)[no red \ on red]
            } else { mark-of(products.vanguard, height: 56pt) }),
          )),
        )
        v(14pt)
        set text(size: 14pt)
        principles(
          ("Red mark", [on black, night, white or paper.]),
          ("Clear space", [a quarter of the mark's height.]),
          ("Never", [recolour, outline, stretch or add a shadow.]),
        )
      }),

      tile({
        label("Voice")
        set text(size: 14.5pt)
        principles(
          ("Problem, then answer", [“Specs go stale. Vanguard makes it visible.”]),
          ("Short and declarative", [one idea per sentence.]),
          ("State the limit", [say what is not verified.]),
        )
        v(8pt)
        vtable(
          header: ("Write", "Not"),
          [computed from git], [AI-powered insights],
          [refused, nothing sent], [oops, something broke],
          [early version, unreviewed], [enterprise-ready],
        )
      }),
    ),
  )
]
