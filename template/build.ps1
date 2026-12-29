# Builds the sample deck (dark and light), report and mood board into out/.
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
New-Item -ItemType Directory -Force out | Out-Null
$fontArgs = '--ignore-system-fonts', '--font-path', 'fonts'
# Prefer the compiler kept with the project, then whatever is on PATH.
$local = Join-Path $PSScriptRoot '..\bin\typst.exe'
$typst = if (Test-Path $local) { $local } else { 'typst' }
& $typst compile @fontArgs slides.typ out/slides.pdf
if ($LASTEXITCODE) { exit $LASTEXITCODE }
& $typst compile @fontArgs --input mode=light slides.typ out/slides-light.pdf
if ($LASTEXITCODE) { exit $LASTEXITCODE }
& $typst compile @fontArgs report.typ out/report.pdf
if ($LASTEXITCODE) { exit $LASTEXITCODE }
& $typst compile @fontArgs moodboard.typ out/moodboard.pdf
exit $LASTEXITCODE
