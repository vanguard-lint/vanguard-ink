# vanguard-ink · template

Typst templates for slides and reports in the Vanguard style. No Typst packages
are needed, so a build works offline.

## Build

The compiler (Typst 0.15.1, Windows x64) is kept in `../bin/`. On another system,
install Typst 0.15 or later; `build.ps1` falls back to `typst` on PATH.

```powershell
./build.ps1
```

To build one file:

```powershell
../bin/typst.exe compile --ignore-system-fonts --font-path fonts slides.typ
```

`--ignore-system-fonts` keeps the output identical on every machine.

## Layout

| Path | Content |
|---|---|
| `vanguard.typ` | The only file a document imports |
| `slides.typ`, `report.typ` | Samples to copy |
| `moodboard.typ` | Mood board and design system on one sheet |
| `lib/` | Tokens, components, slide layouts, report layout |
| `assets/` | Product marks and the code highlighting theme |
| `fonts/` | Overpass and Overpass Mono (SIL Open Font License) |

A new document placed next to the samples imports `vanguard.typ`. A document in
another folder needs `--root` set to a folder that holds both.

## Slides

```typst
#import "vanguard.typ": *
#show: deck.with(product: "lend", title: "...", author: "...", date: "...")

#cover()
#section(1, "Cách hoạt động")
#slide("Tiêu đề", eyebrow-text: "Nhãn")[Nội dung]
#closing()
```

Layouts: `cover`, `section`, `slide`, `quote-slide`, `closing`, `two-up`.
The deck is dark by default; use `mode: "light"` or `--input mode=light`.
Cover, section and closing slides stay black in both modes.

## Report

```typst
#import "vanguard.typ": *
#show: report.with(product: "spec", title: "...", subtitle: "...", status: "Draft")

= Tóm tắt
```

## Products

`product:` takes `vanguard`, `spec`, `lend`, `ledger`, `copybara`, `workloop`,
`factory` or `arisu`. It sets the name, tagline, repository and mark. A new
product can be passed as a dictionary:

```typst
product: (name: "my-tool", tagline: "...", repo: "...", mark: image("my.svg"))
```

## Components

`eyebrow`, `statement`, `card`, `cards`, `stats`, `principles`, `verdict`,
`callout`, `terminal`, `flow`, `lifecycle`, `vtable`, `mono`.

## Style rules

- Black, white and grey carry the page. Red `#e74539` is the only accent.
- Status colours appear only in verdicts, as in `vanguard check --format pretty`.
- Overpass for text; Overpass Mono for names, labels, commands and figures.
- Short declarative sentences: state the problem, then what the tool does.
- A document says what it has not verified.
