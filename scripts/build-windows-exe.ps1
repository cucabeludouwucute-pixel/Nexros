$ErrorActionPreference = 'Stop'
Set-Location (Join-Path $PSScriptRoot '..')

foreach ($tool in @('node', 'npm', 'cargo')) {
    if (-not (Get-Command $tool -ErrorAction SilentlyContinue)) {
        throw "Ferramenta necessária não encontrada: $tool"
    }
}

if (-not (Get-Command makensis -ErrorAction SilentlyContinue)) {
    Write-Host 'NSIS não encontrado. A instalar com Chocolatey...'
    if (-not (Get-Command choco -ErrorAction SilentlyContinue)) {
        throw 'Instala NSIS ou Chocolatey antes de continuar.'
    }
    choco install nsis -y --no-progress
}

npm install --no-audit --no-fund
npm run tauri:icon
npm run tauri:build -- --bundles nsis

$artifactDir = 'src-tauri/target/release/bundle/nsis'
$artifacts = Get-ChildItem -Path $artifactDir -Filter '*.exe' -File
if (-not $artifacts) {
    throw "Build terminou sem criar EXE em $artifactDir"
}
$artifacts | ForEach-Object { Write-Host "EXE criado: $($_.FullName)" }
