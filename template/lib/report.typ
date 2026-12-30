// A4 report: black cover, optional contents, numbered sections.

#import "tokens.typ": *
#import "components.typ": *

#let _cover(p, title, subtitle, kicker, meta) = page(
  paper: "a4",
  margin: 0pt,
  fill: brand.black,
  header: none,
  footer: none,
  {
    set text(fill: brand.white)
    set par(justify: false)
    place(left, rect(width: 10pt, height: 100%, fill: brand.red))
    place(top + left, dx: 64pt, dy: 72pt, mark-of(p, height: 76pt))
    place(left + horizon, dx: 64pt, dy: -20pt, block(width: 470pt, {
      if kicker != none {
        block(below: 20pt, {
          box(baseline: -3pt, line(length: 20pt, stroke: 2pt + brand.red))
          h(9pt)
          text(font: fonts.mono, size: 11pt, tracking: 0.12em, fill: brand.grey, upper(kicker))
        })
      }
      block(below: 28pt, {
        set par(leading: 0.42em)
        text(size: 40pt, weight: "bold", tracking: -0.025em, hyphenate: false, title)
      })
      if subtitle != none {
        grid(
          columns: (auto, 1fr),
          column-gutter: 10pt,
          text(fill: brand.red, size: 13pt, "▶"),
          text(font: fonts.mono, size: 14pt, fill: brand.grey, subtitle),
        )
      }
    }))
    place(bottom + left, dx: 64pt, dy: -56pt, block(width: 470pt, {
      line(length: 100%, stroke: 0.6pt + rgb("#ffffff33"))
      v(10pt)
      grid(
        columns: (90pt, 1fr),
        row-gutter: 9pt,
        ..meta.map(((k, v)) => (
          text(font: fonts.mono, size: 10pt, fill: brand.grey, upper(k)),
          text(size: 11pt, v),
        )).flatten(),
      )
    }))
  },
)

#let report(
  product: "vanguard",
  title: "",
  subtitle: none,
  kicker: "Report",
  author: none,
  date: none,
  version: none,
  status: none, // e.g. "Draft"
  toc: true,
  toc-title: "Mục lục",
  lang: "vi",
  body,
) = {
  let p = resolve-product(product)
  let t = themes.light

  set document(title: title, author: if author == none { () } else { author })
  set text(font: fonts.sans, size: 11.5pt, fill: t.text, lang: lang, fallback: false)
  set par(justify: false, leading: 0.85em, spacing: 1.4em)
  theme-state.update(t)
  product-state.update(p)

  let meta = (
    ("Author", author),
    ("Date", date),
    ("Version", version),
    ("Status", status),
    ("Source", p.repo),
  ).filter(((_, v)) => v != none)
  _cover(p, title, subtitle, kicker, meta)

  set page(
    paper: "a4",
    margin: (x: 72pt, top: 90pt, bottom: 82pt),
    header: {
      set text(font: fonts.mono, size: 10pt, fill: t.muted)
      grid(
        columns: (auto, 1fr, auto),
        column-gutter: 6pt,
        align: horizon,
        mark-of(p, height: 12pt),
        p.name,
        title,
      )
      v(-4pt)
      line(length: 100%, stroke: 0.6pt + t.line)
    },
    footer: {
      set text(font: fonts.mono, size: 10.5pt, fill: t.muted)
      grid(
        columns: (1fr, auto),
        if status != none { text(fill: t.accent, upper(status)) },
        context counter(page).display("1"),
      )
    },
  )
  counter(page).update(1)

  set heading(numbering: "1.1")
  show heading: set text(weight: "bold", tracking: -0.015em, hyphenate: false)
  show heading.where(level: 1): it => block(above: 38pt, below: 22pt, sticky: true, {
    if it.numbering != none {
      block(below: 8pt, {
        box(baseline: -3pt, line(length: 20pt, stroke: 2pt + t.accent))
        h(8pt)
        text(font: fonts.mono, size: 10pt, fill: t.accent, weight: "bold",
          context {
            let n = counter(heading).get().first()
            if n < 10 { "0" + str(n) } else { str(n) }
          })
      })
    }
    text(size: 22pt, it.body)
  })
  show heading.where(level: 2): it => block(above: 28pt, below: 15pt, sticky: true, {
    if it.numbering != none {
      text(font: fonts.mono, size: 11pt, fill: t.accent, counter(heading).display())
      h(9pt)
    }
    text(size: 14pt, it.body)
  })
  show heading.where(level: 3): it => block(above: 16pt, below: 9pt, sticky: true,
    text(size: 11.5pt, it.body))

  set list(marker: text(fill: t.accent, font: fonts.mono, "▸"), spacing: 1.05em, indent: 2pt)
  set enum(numbering: n => text(fill: t.accent, font: fonts.mono, weight: "bold", str(n)), spacing: 1.05em)
  set table(stroke: (_, y) => (bottom: 0.6pt + t.line), inset: (x: 0.7em, y: 0.65em))
  show table.cell.where(y: 0): set text(weight: "bold")
  show link: set text(fill: t.accent)
  show quote.where(block: true): it => statement(it.body)
  set figure(gap: 11pt)
  show figure: set block(spacing: 18pt)
  show figure.caption: set text(font: fonts.mono, size: 9.5pt, fill: t.muted)
  show: code-style

  if toc {
    heading(level: 1, numbering: none, outlined: false, toc-title)
    {
      set par(spacing: 0.9em)
      show outline.entry.where(level: 1): set block(above: 15pt)
      show outline.entry.where(level: 1): set text(weight: "bold", size: 11.5pt)
      outline(title: none, depth: 2, indent: 1.4em)
    }
    pagebreak()
  }

  body
}
