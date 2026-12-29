# AGENTS.md

vanguard-ink holds the Typst templates for slides and reports of the Vanguard ecosystem. This file is for people and agents who change this repository.

Normative design: `.vanguard/docs/design/ink.md`. Part contracts: `.vanguard/docs/modules/`.

## Commands

- Build the samples into `template/out/`: `./template/build.ps1`
- Compile check: `sh scripts/check.sh`
- Documentation freshness: `vanguard check --format json`
- Documents that watch a path: `vanguard check --path template/lib/slides.typ --format json`
- Git hooks, once per clone: `git config core.hooksPath .githooks`

## Invariants

- A document imports `vanguard.typ` and nothing else from `lib/`.
- No Typst package and no system font.
- Colours and font names live in `lib/tokens.typ` and the code theme.
- Red is the only accent. Status colours belong to verdicts and terminal output.

## Working rules

- Spec first: change the design or the module contract, then the template.
- After a change of size or spacing, look at every page of the samples.
- Before you call a task done, run the compile check and `vanguard check`, and report the exit codes.
- Never edit `.vanguard/vanguard.lock` by hand. Run `vanguard observe <doc-id>` only after a human approves that exact run.

## Boundaries

- Ask first: a new font, a new product mark, a Typst package or a change to the brand rules.
- Never commit a secret, a compiler binary or a built PDF.
