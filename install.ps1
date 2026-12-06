# Copies this repo's agents and skills into the user-level Claude config (~/.claude)
# so they are available in every project. Re-run after making changes.

$source = Join-Path $PSScriptRoot '.claude'
$target = Join-Path $HOME '.claude'

foreach ($kind in 'agents', 'skills') {
    $from = Join-Path $source $kind
    $to = Join-Path $target $kind
    if (-not (Test-Path $from)) { continue }
    New-Item -ItemType Directory -Force $to | Out-Null
    Get-ChildItem $from -Exclude '.gitkeep' | ForEach-Object {
        Copy-Item $_.FullName $to -Recurse -Force
        Write-Host "Installed $kind/$($_.Name)"
    }
}
