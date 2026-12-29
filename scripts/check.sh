#!/bin/sh
# Compiles every sample into a temporary folder. Used by the pre-commit hook,
# CI and the `build-samples` binding.
set -eu
root=$(cd "$(dirname "$0")/.." && pwd)
typst=typst
[ -x "$root/bin/typst.exe" ] && typst="$root/bin/typst.exe"
command -v "$typst" >/dev/null 2>&1 || {
  echo "check: typst is not installed (put it in bin/ or on PATH)" >&2
  exit 1
}
cd "$root/template"
out=.check-out
mkdir -p "$out"
trap 'rm -rf "$out"' EXIT
build() {
  "$typst" compile --ignore-system-fonts --font-path fonts "$@"
}
build slides.typ "$out/slides.pdf"
build --input mode=light slides.typ "$out/slides-light.pdf"
build report.typ "$out/report.pdf"
build moodboard.typ "$out/moodboard.pdf"
