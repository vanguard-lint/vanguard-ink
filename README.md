<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="resources/readme-header-dark.svg">
    <img src="resources/readme-header-light.svg" alt="vanguard-ink — one import, one brand" width="480">
  </picture>
</p>

<p align="center">Brands drift by copy and paste. Ink keeps them in one import.</p>

<p align="center">
  <a href="#quickstart"><strong>QUICKSTART</strong></a>
  ·
  <a href=".vanguard/docs/design/ink.md">DESIGN</a>
  ·
  <a href="template/README.md"><strong>TEMPLATE GUIDE</strong></a>
</p>

<br>

vanguard-ink holds [Typst](https://typst.app) templates for slides and reports in the Vanguard style: black, white and one red, set in Overpass, with Vietnamese support.

Use it when a talk or a report should look like the rest of the ecosystem, and you want to write content instead of layout.

## Principles

- **One import** — a document imports `vanguard.typ` and picks a product.
- **One accent** — red carries emphasis; status colours belong to verdicts.
- **Same bytes of font everywhere** — system fonts are ignored.
- **Offline** — no Typst package is downloaded.

## Quickstart

You need Typst 0.15 or later, on PATH or as `bin/typst.exe`.

```sh
git clone https://github.com/vanguard-lint/vanguard-ink
cd vanguard-ink/template
typst compile --ignore-system-fonts --font-path fonts slides.typ
typst compile --ignore-system-fonts --font-path fonts report.typ
```

On Windows, `./build.ps1` builds all samples into `out/`.

## Limits

> [!WARNING]
> This is an early version. A clean compile does not prove the layout: long text can run into the footer. Look at every page before you send it.

The sample content illustrates layout. Check it before you reuse it.

## License

Templates are under the [Apache License 2.0](LICENSE). The fonts in `template/fonts/` keep their own license, the SIL Open Font License; see [the font license](template/fonts/LICENSE.md).
