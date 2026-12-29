
# ============================================================
# TRADINGPLAN MARKETING
# AUDITORIA DE INTEGRIDADE V3
#
# Objetivo:
# - Percorrer o acervo sem alterar arquivos.
# - Suportar caminhos longos do Windows.
# - Calcular SHA-256.
# - Registrar falhas de enumeração, abertura e leitura.
# - Gravar relatórios em reports/.
#
# Recomendado: PowerShell 7+
# ============================================================

$ErrorActionPreference = "Stop"

$Root = "D:\projects\tradingplan\TradingPlan_Marketing"
$Reports = Join-Path $Root "reports"

if (-not (Test-Path -LiteralPath $Root -PathType Container)) {
    throw "Diretório raiz não encontrado: $Root"
}

if ($PSVersionTable.PSVersion.Major -lt 7) {
    throw "Execute este script no PowerShell 7 ou superior (pwsh)."
}

if (-not (Test-Path -LiteralPath $Reports)) {
    New-Item -ItemType Directory -Path $Reports | Out-Null
}

$Timestamp = Get-Date -Format "yyyyMMdd_HHmmss"

$InventoryPath = Join-Path $Reports "INVENTARIO_V3_$Timestamp.csv"
$ErrorsPath = Join-Path $Reports "ERROS_V3_$Timestamp.csv"
$SummaryPath = Join-Path $Reports "RESUMO_V3_$Timestamp.txt"

$Inventory = [System.Collections.Generic.List[object]]::new()
$Errors = [System.Collections.Generic.List[object]]::new()

# Converte caminho absoluto para formato estendido do Windows.
function Convert-ToExtendedPath {
    param([string]$Path)

    if ($Path.StartsWith("\\?\")) {
        return $Path
    }

    if ($Path.StartsWith("\\")) {
        return "\\?\UNC\" + $Path.Substring(2)
    }

    return "\\?\" + $Path
}

# Remove o prefixo estendido para apresentação nos relatórios.
function Convert-FromExtendedPath {
    param([string]$Path)

    if ($Path.StartsWith("\\?\UNC\")) {
        return "\\" + $Path.Substring(8)
    }

    if ($Path.StartsWith("\\?\")) {
        return $Path.Substring(4)
    }

    return $Path
}

# Pilha de diretórios para percorrer a estrutura.
$PendingDirectories = [System.Collections.Generic.Stack[string]]::new()
$PendingDirectories.Push((Convert-ToExtendedPath $Root))

$DirectoriesVisited = 0
$FilesDiscovered = 0

Write-Host "Iniciando auditoria V3..." -ForegroundColor Cyan
Write-Host "Raiz: $Root"
Write-Host "PowerShell: $($PSVersionTable.PSVersion)"
Write-Host ""

while ($PendingDirectories.Count -gt 0) {

    $CurrentDirectory = $PendingDirectories.Pop()
    $DirectoriesVisited++

    try {
        $Entries = [System.IO.Directory]::GetFileSystemEntries(
            $CurrentDirectory
        )
    }
    catch {
        $Errors.Add([PSCustomObject]@{
            Tipo = "ENUMERACAO_DIRETORIO"
            Caminho = Convert-FromExtendedPath $CurrentDirectory
            Comprimento = $CurrentDirectory.Length
            Erro = $_.Exception.Message
        })
        continue
    }

    foreach ($Entry in $Entries) {

        try {
            $Attributes = [System.IO.File]::GetAttributes($Entry)

            if (($Attributes -band [System.IO.FileAttributes]::Directory) -ne 0) {

                $DirectoryName = [System.IO.Path]::GetFileName($Entry)

                # Não auditar novamente a pasta de relatórios.
                if (
                    (Convert-FromExtendedPath $Entry) -eq $Reports -or
                    $DirectoryName -eq "node_modules" -or
                    $DirectoryName -eq ".git"
                ) {
                    continue
                }

                $PendingDirectories.Push($Entry)
                continue
            }

            $FilesDiscovered++

            $DisplayPath = Convert-FromExtendedPath $Entry
            $RelativePath = $DisplayPath.Substring($Root.Length).TrimStart('\')

            $FileInfo = [System.IO.FileInfo]::new($Entry)
            $FileSize = $FileInfo.Length

            $Hash = $null
            $Status = "OK"
            $Failure = ""

            try {
                $Stream = [System.IO.File]::Open(
                    $Entry,
                    [System.IO.FileMode]::Open,
                    [System.IO.FileAccess]::Read,
                    [System.IO.FileShare]::ReadWrite
                )

                try {
                    $SHA256 = [System.Security.Cryptography.SHA256]::Create()

                    try {
                        $HashBytes = $SHA256.ComputeHash($Stream)
                        $Hash = [Convert]::ToHexString($HashBytes)
                    }
                    finally {
                        $SHA256.Dispose()
                    }
                }
                finally {
                    $Stream.Dispose()
                }
            }
            catch {
                $Status = "ERRO_HASH"
                $Failure = $_.Exception.Message

                $Errors.Add([PSCustomObject]@{
                    Tipo = "LEITURA_HASH"
                    Caminho = $DisplayPath
                    Comprimento = $DisplayPath.Length
                    Erro = $Failure
                })
            }

            $Inventory.Add([PSCustomObject]@{
                CaminhoRelativo = $RelativePath
                Extensao = [System.IO.Path]::GetExtension($DisplayPath)
                TamanhoBytes = $FileSize
                ComprimentoCaminho = $DisplayPath.Length
                SHA256 = $Hash
                Status = $Status
                Erro = $Failure
            })

            if (($FilesDiscovered % 100) -eq 0) {
                Write-Host "Arquivos encontrados: $FilesDiscovered"
            }
        }
        catch {
            $Errors.Add([PSCustomObject]@{
                Tipo = "ACESSO_ARQUIVO"
                Caminho = Convert-FromExtendedPath $Entry
                Comprimento = $Entry.Length
                Erro = $_.Exception.Message
            })
        }
    }
}

# Exportação dos relatórios.
$Inventory |
    Export-Csv -LiteralPath $InventoryPath `
        -NoTypeInformation -Delimiter ';' -Encoding utf8

$Errors |
    Export-Csv -LiteralPath $ErrorsPath `
        -NoTypeInformation -Delimiter ';' -Encoding utf8

$Successful = @($Inventory | Where-Object { $_.Status -eq "OK" })
$Failed = @($Inventory | Where-Object { $_.Status -ne "OK" })

$TotalBytes = ($Inventory | Measure-Object -Property TamanhoBytes -Sum).Sum

$Summary = @"
TRADINGPLAN MARKETING - AUDITORIA V3
Data: $(Get-Date -Format "yyyy-MM-dd HH:mm:ss")

POWER SHELL:
$($PSVersionTable.PSVersion)

DIRETORIOS PERCORRIDOS: $DirectoriesVisited
ARQUIVOS ENCONTRADOS: $FilesDiscovered
ARQUIVOS INVENTARIADOS: $($Inventory.Count)
ARQUIVOS COM HASH OK: $($Successful.Count)
ARQUIVOS COM FALHA NO HASH: $($Failed.Count)
ERROS DE ENUMERACAO/ACESSO: $($Errors.Count)
TOTAL DE BYTES: $TotalBytes

RELATORIOS:
$InventoryPath
$ErrorsPath
$SummaryPath

Nenhum arquivo original foi movido, renomeado ou excluido.
"@

Set-Content -LiteralPath $SummaryPath -Value $Summary -Encoding utf8

Write-Host ""
Write-Host "AUDITORIA CONCLUIDA" -ForegroundColor Green
Write-Host $Summary
