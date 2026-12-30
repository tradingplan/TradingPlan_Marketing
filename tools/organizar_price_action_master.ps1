[CmdletBinding()]
param(
    [string]$ProductsPath = "D:\projects\tradingplan\TradingPlan_Marketing\current\products",
    [switch]$Execute
)

$ErrorActionPreference = "Stop"

# IMPORTANTE: os pacotes extraídos estão dentro de products\price-action-master.
$ProductPath = Join-Path $ProductsPath "price-action-master"
$ArchivePath = Join-Path $ProductPath "archive"

$Packages = @(
    "price-action-master-campaign-editorial-v2",
    "price-action-master-posts-v1",
    "price-action-master-carrosseis-v1",
    "price-action-master-reels-v1",
    "price-action-master-stories-v1",
    "price-action-master-stories-review-v1",
    "price-action-master-stories-corrected-v1",
    "price-action-master-stories-visual-v1",
    "price-action-master-assets-audit-v1",
    "price-action-master-assets-audit-v1.1",
    "price-action-master-consolidation-audit-v1"
)

$FormatMap = [ordered]@{
    "posts"      = @("price-action-master-posts-v1")
    "carrosseis" = @("price-action-master-carrosseis-v1")
    "reels"      = @("price-action-master-reels-v1")
    "stories"    = @(
        "price-action-master-stories-corrected-v1",
        "price-action-master-stories-visual-v1"
    )
}

if (-not (Test-Path -LiteralPath $ProductPath -PathType Container)) {
    throw "Pasta do produto não encontrada: $ProductPath"
}

function Get-UniqueDestination {
    param([string]$DestinationDirectory, [string]$FileName)

    $candidate = Join-Path $DestinationDirectory $FileName
    if (-not (Test-Path -LiteralPath $candidate)) { return $candidate }

    $base = [IO.Path]::GetFileNameWithoutExtension($FileName)
    $ext = [IO.Path]::GetExtension($FileName)
    $n = 2
    do {
        $candidate = Join-Path $DestinationDirectory ("{0}_{1}{2}" -f $base, $n, $ext)
        $n++
    } while (Test-Path -LiteralPath $candidate)
    return $candidate
}

function Copy-UniqueFile {
    param(
        [System.IO.FileInfo]$File,
        [string]$DestinationDirectory,
        [switch]$DeduplicateByHash
    )

    if ($Execute) {
        New-Item -ItemType Directory -Path $DestinationDirectory -Force | Out-Null
    }

    if ($DeduplicateByHash -and (Test-Path -LiteralPath $DestinationDirectory)) {
        $hash = (Get-FileHash -LiteralPath $File.FullName -Algorithm SHA256).Hash
        foreach ($existing in (Get-ChildItem -LiteralPath $DestinationDirectory -File -Recurse -ErrorAction SilentlyContinue)) {
            if ((Get-FileHash -LiteralPath $existing.FullName -Algorithm SHA256).Hash -eq $hash) {
                Write-Host "DUPLICADO (hash; não será copiado): $($File.FullName)" -ForegroundColor DarkGray
                return
            }
        }
    }

    $destination = Get-UniqueDestination -DestinationDirectory $DestinationDirectory -FileName $File.Name
    if ($Execute) {
        Copy-Item -LiteralPath $File.FullName -Destination $destination
        Write-Host "COPIADO: $($File.Name) -> $destination" -ForegroundColor Green
    } else {
        Write-Host "SIMULARIA CÓPIA: $($File.FullName) -> $destination"
    }
}

# Cria as pastas finais, sem criar subpastas adicionais.
$RequiredFolders = @("assets", "posts", "carrosseis", "reels", "stories", "archive")
foreach ($folder in $RequiredFolders) {
    $path = Join-Path $ProductPath $folder
    if ($Execute) { New-Item -ItemType Directory -Path $path -Force | Out-Null }
    else { Write-Host "CRIARIA/USARIA PASTA: $path" }
}

# Copia arquivos editoriais dos pacotes que estão DENTRO da pasta do produto.
foreach ($format in $FormatMap.Keys) {
    $destination = Join-Path $ProductPath $format

    foreach ($packageName in $FormatMap[$format]) {
        $packagePath = Join-Path $ProductPath $packageName
        if (-not (Test-Path -LiteralPath $packagePath -PathType Container)) {
            Write-Host "PACOTE não encontrado (ignorado): $packagePath" -ForegroundColor Yellow
            continue
        }

        $files = Get-ChildItem -LiteralPath $packagePath -File -Recurse |
            Where-Object { $_.FullName -notmatch '[\\/](assets|archive)[\\/]' }

        foreach ($file in $files) {
            Copy-UniqueFile -File $file -DestinationDirectory $destination
        }
    }
}

# Consolida assets de todos os pacotes extraídos do produto em uma única biblioteca.
$assetFiles = @()
foreach ($packageName in $Packages) {
    $packagePath = Join-Path $ProductPath $packageName
    if (Test-Path -LiteralPath $packagePath -PathType Container) {
        $assetDirs = Get-ChildItem -LiteralPath $packagePath -Directory -Recurse |
            Where-Object { $_.Name -ieq "assets" }
        foreach ($assetDir in $assetDirs) {
            $assetFiles += Get-ChildItem -LiteralPath $assetDir.FullName -File -Recurse
        }
    }
}
$assetFiles = $assetFiles | Sort-Object FullName -Unique
foreach ($file in $assetFiles) {
    Copy-UniqueFile -File $file -DestinationDirectory (Join-Path $ProductPath "assets") -DeduplicateByHash
}

# Move os pacotes extraídos para archive após a cópia.
# Os ZIPs em products\_zip não são tocados.
foreach ($packageName in $Packages) {
    $packagePath = Join-Path $ProductPath $packageName
    if (-not (Test-Path -LiteralPath $packagePath -PathType Container)) { continue }

    $archiveDestination = Join-Path $ArchivePath $packageName
    if (Test-Path -LiteralPath $archiveDestination) {
        Write-Host "DESTINO de arquivo já existe; pacote não será movido: $packagePath" -ForegroundColor Yellow
        continue
    }

    if ($Execute) {
        Move-Item -LiteralPath $packagePath -Destination $archiveDestination
        Write-Host "ARQUIVADO: $packageName" -ForegroundColor Green
    } else {
        Write-Host "SIMULARIA ARQUIVAR: $packagePath -> $archiveDestination"
    }
}

Write-Host ""
if ($Execute) {
    Write-Host "Consolidação concluída. Confira assets, posts, carrosseis, reels e stories." -ForegroundColor Green
} else {
    Write-Host "SIMULAÇÃO concluída. Nenhum arquivo foi copiado ou movido." -ForegroundColor Cyan
    Write-Host "Se o plano estiver correto, execute novamente com -Execute." -ForegroundColor Cyan
}
