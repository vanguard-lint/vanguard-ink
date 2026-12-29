// Building blocks usable in both slides and reports.
// Every block reads the active theme, so it follows dark and light mode.

#import "tokens.typ": *

#let themed(fn) = context fn(theme-state.get())

// Mono uppercase label preceded by the short red rule.
#let eyebrow(body) = themed(t => block(spacing: 0.9em, {
  box(baseline: -0.22em, line(length: 1.6em, stroke: 2pt + t.accent))
  h(0.7em)
  text(font: fonts.mono, size: 0.8em, weight: "semibold", tracking: 0.1em, fill: t.muted, upper(body))
}))

#let mono(body) = text(font: fonts.mono, body)

// "A sentence that carries the page": red bar, grey italic.
#let statement(body) = themed(t => block(
  stroke: (left: 4pt + t.accent),
  inset: (left: 1em, y: 0.4em),
  text(style: "italic", fill: t.muted, body),
))

// Hairline card. `kicker` is the red mono label above the title.
#let card(title, body, kicker: none, height: auto) = themed(t => block(
  width: 100%,
  height: height,
  fill: t.surface,
  stroke: 0.7pt + t.line,
  radius: 8pt,
  breakable: false,
  inset: (x: 1.35em, y: 1.2em),
  {
    if kicker != none {
      block(below: 1.1em, text(font: fonts.mono, size: 0.76em, weight: "bold", tracking: 0.12em, fill: t.accent, upper(kicker)))
    }
    block(below: 0.95em, text(weight: "bold", size: 1.02em, title))
    set text(size: 0.92em, fill: t.muted)
    set par(justify: false, leading: 0.75em)
    body
  },
))

#let cards(..items, columns: auto, gutter: 16pt) = {
  let list = items.pos()
  let n = if columns == auto { list.len() } else { columns }
  grid(columns: (1fr,) * n, gutter: gutter, ..list)
}

// Stats band: big figure, small label, red hairline on the left.
// stats(("4", "tầng kiến trúc"), ("7", "trạm vòng đời"))
#let stats(..items) = themed(t => grid(
  columns: (1fr,) * items.pos().len(),
  gutter: 18pt,
  ..items.pos().map(((value, label)) => block(
    width: 100%,
    stroke: (left: 1.2pt + t.accent),
    inset: (left: 0.8em, y: 0.3em),
    {
      block(below: 0.55em, text(size: 2.1em, weight: "bold", value))
      text(size: 0.88em, fill: t.muted, label)
    },
  )),
))

// Principles list, as in the READMEs: **bold lead** — explanation.
// principles(("Never silently fresh", [a lost lock is always red.]))
#let principles(..items) = themed(t => stack(
  spacing: 1.2em,
  ..items.pos().map(((lead, body)) => grid(
    columns: (auto, 1fr),
    gutter: 0.7em,
    text(fill: t.accent, font: fonts.mono, weight: "bold", "▸"),
    [*#lead* #text(fill: t.muted)[— #body]],
  )),
))

// Outlined verdict tag. Colour is on the text only, never a filled background.
#let verdict(kind, label: auto) = themed(t => {
  let colours = (
    fresh: t.ok, ok: t.ok, pass: t.ok,
    stale: t.bad, fail: t.bad, refused: t.bad,
    dirty: t.warn, warn: t.warn,
    unobserved: t.unknown,
  )
  let c = colours.at(lower(kind), default: t.muted)
  box(
    baseline: 0.2em,
    stroke: 0.8pt + c.transparentize(45%),
    radius: 3pt,
    inset: (x: 0.45em, y: 0.25em),
    text(font: fonts.mono, size: 0.82em, weight: "bold", fill: c, upper(if label == auto { kind } else { label })),
  )
})

// Callouts. The brand keeps them to grey (note, info) and red (the rest).
#let callout(body, kind: "note", title: auto) = themed(t => {
  let labels = (note: "Note", info: "Info", tip: "Tip", warning: "Warning", danger: "Limit")
  let grey = kind in ("note", "info")
  let c = if grey { t.muted } else { t.accent }
  block(
    width: 100%,
    breakable: false,
    fill: if grey { t.surface } else { t.accent-soft },
    stroke: (left: 3pt + c),
    inset: (x: 1.3em, y: 1.15em),
    {
      block(below: 0.9em, text(font: fonts.mono, size: 0.8em, weight: "bold", tracking: 0.1em, fill: c,
        upper(if title == auto { labels.at(kind) } else { title })))
      body
    },
  )
})

// Terminal window. Always dark, in both modes.
#let terminal(body, title: "terminal") = block(
  width: 100%,
  fill: brand.surface,
  stroke: 0.7pt + rgb("#ffffff24"),
  radius: 8pt,
  clip: true,
  {
    set text(fill: rgb("#eeeeee"))
    block(width: 100%, inset: (x: 1em, y: 0.6em), below: 0pt, stroke: (bottom: 0.7pt + rgb("#ffffff1f")), {
      for c in (brand.red-bright, rgb("#5b5b60"), rgb("#5b5b60")) {
        box(circle(radius: 3.2pt, fill: c))
        h(4pt)
      }
      h(6pt)
      text(font: fonts.mono, size: 0.78em, fill: brand.grey, title)
    })
    block(width: 100%, inset: 1.3em, {
      set text(font: fonts.mono, size: 0.88em)
      set par(justify: false, leading: 0.95em)
      body
    })
  },
)

// Left-to-right data path, the drawn form of the README ASCII diagrams.
// `steps` are node names; `labels` sit on the arrows; `accent` highlights nodes.
#let flow(steps, labels: (), accent: (), note: none) = themed(t => {
  let cells = ()
  let widths = ()
  for (i, step) in steps.enumerate() {
    if i > 0 {
      let label = labels.at(i - 1, default: none)
      widths.push(1fr)
      cells.push(stack(
        spacing: 4pt,
        align(center, block(height: 2.4em, width: 100%, align(bottom + center,
          if label != none { text(font: fonts.mono, size: 0.72em, fill: t.muted, label) }))),
        box(width: 100%, height: 8pt, {
          place(horizon + left, line(length: 100% - 5pt, stroke: 1pt + t.rule))
          place(horizon + right, polygon(fill: t.rule, (0pt, 0pt), (6pt, 3.5pt), (0pt, 7pt)))
        }),
        v(2.4em),
      ))
    }
    let hot = i in accent
    widths.push(auto)
    cells.push(box(
      stroke: 1pt + if hot { t.accent } else { t.line-strong },
      fill: if hot { t.accent-soft } else { t.surface },
      radius: 6pt,
      inset: (x: 0.85em, y: 0.75em),
      text(font: fonts.mono, size: 0.86em, weight: "semibold", step),
    ))
  }
  block(width: 100%, grid(columns: widths, column-gutter: 6pt, align: horizon, ..cells))
  if note != none {
    align(center, text(font: fonts.mono, size: 0.78em, fill: t.muted, note))
  }
})

// Lifecycle line: numbered discs, grey for agent work, red for human approval.
// lifecycle((("Triage", false), ("Spec", true)))
#let lifecycle(stages, legend: ("agent", "human approval")) = themed(t => {
  let n = stages.len()
  block(width: 100%, {
    if legend != none {
      align(right, text(font: fonts.mono, size: 0.76em, fill: t.muted, {
        box(circle(radius: 3.5pt, fill: t.disc)); h(5pt); legend.at(0); h(14pt)
        box(circle(radius: 3.5pt, fill: t.accent)); h(5pt); legend.at(1)
      }))
    }
    line(length: 100%, stroke: (paint: t.rule, thickness: 0.6pt, dash: "dashed"))
    v(0.4em)
    grid(
      columns: (1fr,) * n,
      align: center,
      row-gutter: 9pt,
      ..stages.map(((name, _)) => text(font: fonts.mono, size: 0.86em, name)),
      grid.cell(colspan: n, box(width: 100%, height: 40pt, {
        place(horizon + left, dx: 50% / n, line(length: 100% - 100% / n, stroke: 1pt + t.rule))
        place(horizon, grid(
          columns: (1fr,) * n,
          align: center,
          ..stages.enumerate().map(((i, (_, human))) => circle(
            radius: 19pt,
            fill: if human { t.accent } else { t.disc },
            align(center + horizon, text(font: fonts.mono, size: 0.74em, weight: "semibold",
              fill: if human { brand.white } else { t.disc-ink },
              if i < 9 { "0" + str(i + 1) } else { str(i + 1) })),
          )),
        ))
      })),
    )
  })
})

// Hairline table with mono uppercase header.
#let vtable(columns: auto, header: (), ..cells) = themed(t => {
  let n = if columns == auto { header.len() } else { columns }
  table(
    columns: n,
    stroke: (_, y) => (bottom: 0.6pt + if y == 0 { t.line-strong } else { t.line }),
    inset: (x: 0.9em, y: 0.85em),
    align: left + horizon,
    table.header(..header.map(h => text(font: fonts.mono, size: 0.8em, weight: "bold", tracking: 0.08em, fill: t.muted, upper(h)))),
    ..cells,
  )
})

// Code styling shared by both templates.
#let code-style(body) = {
  set raw(theme: "../assets/vanguard-code.tmTheme")
  show raw: set text(font: fonts.mono, size: 1.1em)
  show raw.where(block: false): it => themed(t => box(
    fill: t.text.transparentize(93%),
    radius: 3pt,
    inset: (x: 0.3em),
    outset: (y: 0.28em),
    text(fill: t.text, it.text),
  ))
  show raw.where(block: true): it => block(
    width: 100%,
    fill: brand.surface,
    stroke: 0.7pt + rgb("#ffffff24"),
    radius: 8pt,
    inset: 1.3em,
    {
      set text(fill: rgb("#eeeeee"))
      set par(justify: false, leading: 0.85em)
      it
    },
  )
  body
}
