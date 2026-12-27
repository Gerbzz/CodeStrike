# Apply the reviewed geometric identity after the preserved donor/format/language overlays.
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$source = Join-Path $root 'editor/lapce'
$patch = Join-Path $root 'editor/patches/codestrike-geometric-overlay.patch'
$assets = @{
    'CodeStrike-geometric.png' = 'b4276b392cddc1c1724e6e018e233931be914fbf0becf82d9ed4a535325db860'
    'CodeStrike-geometric.svg' = '27e871c8413625fcbe85897c3a2708b8f0c1ba8b35ec0b24c9e149b48109a384'
    'CodeStrike-geometric-mono.svg' = '7d71e82a717abcb52514cf8bb2bcb913af076af46d40ebe21d373620143fc8c5'
    'CodeStrike-geometric.ico' = '277d9f382ef4dffb73062a9794eb888348da61534497e5d73ed04ae68f108e81'
    'CodeStrike-geometric-32.rgba' = 'efb5a2e7e8a2928446119ee19de4f22f4590c00943ce96d437d6f11dd3a89f8f'
}
foreach ($name in $assets.Keys) {
    $path = Join-Path $root "assets/branding/$name"
    if ((Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash.ToLowerInvariant() -ne $assets[$name]) {
        throw "Reviewed geometric asset differs: $name"
    }
}
& git -C $source apply --check -- $patch
if ($LASTEXITCODE -ne 0) {
    & git -C $source apply --reverse --check -- $patch
    if ($LASTEXITCODE -ne 0) { throw 'Geometric overlay does not match prepared Lapce source.' }
    Write-Output 'Lapce geometric overlay already present.'
    exit 0
}
& git -C $source apply -- $patch
if ($LASTEXITCODE -ne 0) { throw 'Lapce geometric overlay failed.' }
