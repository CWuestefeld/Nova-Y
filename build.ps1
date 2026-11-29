$ErrorActionPreference = 'Stop'

$toolbox = "$env:LOCALAPPDATA\Playnite\Toolbox.exe"
if (-not (Test-Path $toolbox)) {
    throw "Playnite Toolbox.exe not found at $toolbox"
}

New-Item -ItemType Directory -Force -Path .\build | Out-Null
Remove-Item .\build\*.pthm -ErrorAction SilentlyContinue

& $toolbox pack .\source .\build
if ($LASTEXITCODE -ne 0) {
    throw "Toolbox.exe pack failed with exit code $LASTEXITCODE"
}

Get-ChildItem .\build\*.pthm | ForEach-Object {
    Write-Host "Built package: $($_.FullName)" -ForegroundColor Green
}