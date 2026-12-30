
# ============================================================
# TradingPlan Marketing - Organização do arquivo histórico
# Cria a estrutura archive/extractions/v1-v7
# Não exclui, sobrescreve ou move arquivos.
# ============================================================

$ErrorActionPreference = "Stop"

# Caminho da pasta archive
$Archive = Join-Path (Split-Path -Parent $PSScriptRoot) "archive"

if (-not (Test-Path $Archive)) {
    New-Item -ItemType Directory -Path $Archive -Force | Out-Null
}

# Estrutura principal
$Folders = @(
    "releases",
    "legacy",
    "extractions"
)

foreach ($Folder in $Folders) {
    $Path = Join-Path $Archive $Folder
    New-Item -ItemType Directory -Path $Path -Force | Out-Null
}

# Versões das extrações
$Versions = @(
    "v1",
    "v2",
    "v3",
    "v4",
    "v5",
    "v6",
    "v7"
)

foreach ($Version in $Versions) {
    $VersionPath = Join-Path $Archive "extractions\$Version"
    New-Item -ItemType Directory -Path $VersionPath -Force | Out-Null
}

Write-Host ""
Write-Host "Estrutura criada com sucesso!" -ForegroundColor Green
Write-Host ""

# Exibir estrutura criada
Get-ChildItem -Path $Archive -Directory -Recurse |
    ForEach-Object {
        $_.FullName.Replace($Archive, "archive")
    } |
    Sort-Object |
    Write-Host

Write-Host ""
Write-Host "Nenhum arquivo foi movido ou excluído." -ForegroundColor Yellow
