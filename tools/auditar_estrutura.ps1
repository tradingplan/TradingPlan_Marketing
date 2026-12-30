
# ============================================================
# TRADINGPLAN MARKETING
# Auditoria estrutural v2 - somente leitura
# Registra arquivos inacessíveis sem interromper a auditoria.
# ============================================================

$ErrorActionPreference = "Continue"

$Root = Split-Path -Parent $PSScriptRoot
$Reports = Join-Path $Root "reports"
$Timestamp = Get-Date -Format "yyyyMMdd_HHmmss"

New-Item -ItemType Directory -Path $Reports -Force | Out-Null

$InventoryFile = Join-Path $Reports "INVENTARIO_$Timestamp.csv"
$ErrorsFile = Join-Path $Reports "ERROS_AUDITORIA_$Timestamp.csv"
$SummaryFile = Join-Path $Reports "RESUMO_$Timestamp.txt"

$Inventory = [System.Collections.Generic.List[object]]::new()
$Errors = [System.Collections.Generic.List[object]]::new()

Write-Host "Iniciando auditoria..." -ForegroundColor Cyan

# Enumerar arquivos individualmente
Get-ChildItem -LiteralPath $Root -Recurse -File -Force `
    -ErrorAction SilentlyContinue |
    ForEach-Object {

        $File = $_

        try {
            # Confirmar que o arquivo ainda existe
            if (-not (Test-Path -LiteralPath $File.FullName -PathType Leaf)) {
                throw "Arquivo não encontrado no momento da leitura."
            }

            $Hash = Get-FileHash `
                -LiteralPath $File.FullName `
                -Algorithm SHA256 `
                -ErrorAction Stop

            $Inventory.Add([PSCustomObject]@{
                RelativePath = $File.FullName.Substring($Root.Length).TrimStart('\')
                Name         = $File.Name
                Extension    = $File.Extension
                SizeBytes    = $File.Length
                Modified     = $File.LastWriteTime.ToString("yyyy-MM-dd HH:mm:ss")
                SHA256       = $Hash.Hash
                Status       = "OK"
            })
        }
        catch {
            $Errors.Add([PSCustomObject]@{
                Path  = $File.FullName
                Error = $_.Exception.Message
            })

            Write-Host "FALHA: $($File.FullName)" -ForegroundColor Yellow
        }
    }

# Salvar inventário
$Inventory |
    Sort-Object RelativePath |
    Export-Csv -LiteralPath $InventoryFile -NoTypeInformation -Encoding UTF8

# Salvar erros
$Errors |
    Export-Csv -LiteralPath $ErrorsFile -NoTypeInformation -Encoding UTF8

# Gerar resumo
$TotalBytes = ($Inventory | Measure-Object SizeBytes -Sum).Sum

$Summary = @(
    "TRADINGPLAN MARKETING - AUDITORIA V2"
    "Data: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
    ""
    "Arquivos inventariados: $($Inventory.Count)"
    "Arquivos com erro: $($Errors.Count)"
    "Total de bytes inventariados: $TotalBytes"
    ""
    "ARQUIVOS POR EXTENSAO:"
)

$Summary += $Inventory |
    Group-Object Extension |
    Sort-Object Count -Descending |
    ForEach-Object { "$($_.Name): $($_.Count)" }

$Summary += ""
$Summary += "ARQUIVOS POR DIRETORIO PRINCIPAL:"

$Summary += $Inventory |
    ForEach-Object {
        ($_.RelativePath -split '\\')[0]
    } |
    Group-Object |
    Sort-Object Name |
    ForEach-Object { "$($_.Name): $($_.Count)" }

$Summary | Set-Content -LiteralPath $SummaryFile -Encoding UTF8

Write-Host ""
Write-Host "AUDITORIA CONCLUIDA" -ForegroundColor Green
Write-Host "Arquivos OK: $($Inventory.Count)" -ForegroundColor Green
Write-Host "Arquivos com erro: $($Errors.Count)" -ForegroundColor Yellow
Write-Host ""
Write-Host "Inventario: $InventoryFile"
Write-Host "Erros: $ErrorsFile"
Write-Host "Resumo: $SummaryFile"
Write-Host ""
Write-Host "Nenhum arquivo foi movido, alterado ou excluido."
