# Formatting overlay for the prepared Lapce source (no-op when base patch is already rustfmt-clean).
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$source = Join-Path $root 'editor/lapce'
$patch = Join-Path $root 'editor/patches/codestrike-format.patch'
if (-not (Test-Path -LiteralPath $patch -PathType Leaf) -or (Get-Item -LiteralPath $patch).Length -eq 0) {
    Write-Output 'Lapce base patch is already rustfmt-clean; no formatting overlay needed.'
    exit 0
}
& git -C $source apply --check -- $patch
if ($LASTEXITCODE -ne 0) {
    & git -C $source apply --reverse --check -- $patch
    if ($LASTEXITCODE -ne 0) { throw 'Formatting overlay does not match the prepared Lapce source.' }
    Write-Output 'Lapce formatting overlay already present.'
    exit 0
}
& git -C $source apply -- $patch
if ($LASTEXITCODE -ne 0) { throw 'Lapce formatting overlay failed.' }
