// 16:9 slide deck. Apply `deck` once, then call one layout function per slide.

#import "tokens.typ": *
#import "components.typ": *

#let slide-size = (width: 960pt, height: 540pt)
#let _margin = 60pt
#let _meta = state("vanguard-deck-meta", (:))

#let deck(
  product: "vanguard",
  mode: auto, // "dark" | "light"; auto reads `--input mode=...`, else dark
  title: "",
  author: none,
  date: none,
  lang: "vi",
  body,
) = {
  let mode = if mode == auto { sys.inputs.at("mode", default: "dark") } else { mode }
  let t = themes.at(mode)
  set document(title: title, author: if author == none { () } else { author })
  set page(..slide-size, margin: _margin, fill: t.bg)
  set text(font: fonts.sans, size: 20pt, fill: t.text, lang: lang, fallback: false)
  set par(leading: 0.8em, spacing: 1.3em)
  set list(marker: text(fill: t.accent, font: fonts.mono, "▸"), spacing: 1.15em)
  set enum(numbering: n => text(fill: t.accent, font: fonts.mono, weight: "bold", str(n)), spacing: 1.15em)
  set table(stroke: 0.6pt + t.line)
  show strong: set text(weight: "bold")
  show link: set text(fill: t.accent)
  show: code-style
  theme-state.update(t)
  product-state.update(resolve-product(product))
  _meta.update((title: title, author: author, date: date))
  body
}

#let _footer = context {
  let t = theme-state.get()
  let p = product-state.get()
  set text(font: fonts.mono, size: 14pt, fill: t.muted)
  grid(
    columns: (auto, 1fr, auto),
    align: horizon,
    column-gutter: 8pt,
    mark-of(p, height: 18pt),
    p.name,
    counter(page).display("1 / 1", both: true),
  )
}

// Standard content slide: eyebrow, title, then free content.
#let slide(title, body, eyebrow-text: none, align-body: top) = {
  page(footer: _footer, margin: (x: _margin, top: 48pt, bottom: 66pt), {
    if eyebrow-text != none { eyebrow(eyebrow-text) }
    block(below: 38pt, heading(level: 2, outlined: true,
      text(size: 33pt, weight: "bold", tracking: -0.02em, title)))
    block(width: 100%, height: 1fr, align(align-body, body))
  })
}

// Opening slide, after the social card: black, red bar, mark, mono subtitle.
#let cover(title: auto, subtitle: auto, kicker: none) = context {
  let p = product-state.get()
  let meta = _meta.get()
  page(margin: 0pt, fill: brand.black, {
    set text(fill: brand.white)
    place(left, rect(width: 12pt, height: 100%, fill: brand.red))
    place(horizon + left, dx: 80pt, block(width: 820pt, grid(
      columns: (170pt, 1fr),
      column-gutter: 48pt,
      align: horizon,
      mark-of(p, height: 180pt, width: 170pt),
      {
        if kicker != none {
          block(below: 16pt, text(font: fonts.mono, size: 15pt, tracking: 0.12em, fill: brand.grey, upper(kicker)))
        }
        block(below: 24pt, {
          set par(leading: 0.4em)
          text(size: 50pt, weight: "bold", tracking: -0.025em, hyphenate: false,
            if title == auto { p.name } else { title })
        })
        grid(
          columns: (auto, 1fr),
          column-gutter: 12pt,
          text(fill: brand.red, size: 20pt, "▶"),
          text(font: fonts.mono, size: 20pt, fill: brand.grey,
            if subtitle == auto { p.tagline } else { subtitle }),
        )
      },
    )))
    let line = (meta.at("author", default: none), meta.at("date", default: none)).filter(x => x != none)
    place(bottom + left, dx: 80pt, dy: -32pt,
      text(font: fonts.mono, size: 14pt, fill: brand.grey, line.join("  ·  ")))
    place(bottom + right, dx: -40pt, dy: -32pt,
      text(font: fonts.mono, size: 14pt, fill: brand.grey, p.repo))
  })
}

// Section divider with a large red number.
#let section(number, title, note: none) = context {
  page(fill: brand.black, footer: none, {
    set text(fill: brand.white)
    place(horizon + left, block(width: 100%, {
      block(below: 18pt, text(font: fonts.mono, size: 64pt, weight: "bold", fill: brand.red,
        if type(number) == int and number < 10 { "0" + str(number) } else { str(number) }))
      block(below: 18pt, heading(level: 1,
        text(font: fonts.mono, size: 40pt, weight: "regular", title)))
      if note != none { text(size: 21pt, fill: brand.grey, note) }
    }))
  })
}

// One large sentence on its own slide.
#let quote-slide(body, kicker: none) = context {
  page(footer: _footer, {
    place(horizon + left, block(width: 90%, {
      if kicker != none { eyebrow(kicker) }
      v(8pt)
      set text(size: 32pt)
      set par(leading: 0.55em)
      statement(body)
    }))
  })
}

// Closing slide: centred mark, name, tagline and links separated by dots.
#let closing(links: (), message: auto) = context {
  let p = product-state.get()
  page(margin: 0pt, fill: brand.black, align(center + horizon, {
    set text(fill: brand.white)
    block(below: 22pt, mark-of(p, height: 108pt))
    block(below: 16pt, text(font: fonts.mono, size: 34pt, p.name))
    block(below: 34pt, width: 660pt, text(size: 21pt, fill: brand.grey,
      if message == auto { p.tagline } else { message }))
    let items = if links == () { (p.repo,) } else { links }
    text(font: fonts.mono, size: 15pt, items.join(text(fill: brand.red, "  ·  ")))
  }))
}

// Two columns helper.
#let two-up(left, right, ratio: (1fr, 1fr), gutter: 40pt) = grid(
  columns: ratio,
  column-gutter: gutter,
  left, right,
)
