# Contributing to vanguard-ink

You need [Typst](https://github.com/typst/typst) 0.15 or later, [gitleaks](https://github.com/gitleaks/gitleaks) and [vanguard](https://github.com/vanguard-lint/vanguard-spec).

1. Enable the hooks once per clone:
   ```sh
   git config core.hooksPath .githooks
   ```
2. List the documents that watch the file you will change:
   ```sh
   vanguard check --path template/lib/slides.typ --format json
   ```
3. Update the design or the module contract, then the template.
4. Run the checks, then look at the pages:
   ```sh
   sh scripts/check.sh
   vanguard check
   ```
5. Commit with a message that follows [the commit rule](.vanguard/rules/git-commit-message.md).

A maintainer reviews each changed document, attests it with `vanguard observe <doc-id>` and commits `.vanguard/vanguard.lock`.

Contributions are licensed under the [Apache License 2.0](LICENSE).
