# Converte um PDF em Markdown usando pdf2md (npm @opendocsg/pdf2md).
# Uso: converter.ps1 -Pdf "C:\caminho\arquivo.pdf" [-Saida "C:\pasta\saida"]
# Imprime apenas o caminho do .md gerado e o tamanho, para nao gastar tokens.
param(
    [Parameter(Mandatory = $true)][string]$Pdf,
    [string]$Saida = (Join-Path (Join-Path $HOME "Downloads") "pdf2md-saida")
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path -LiteralPath $Pdf)) { Write-Error "PDF nao encontrado: $Pdf"; exit 1 }
if ([IO.Path]::GetExtension($Pdf).ToLower() -ne ".pdf") { Write-Error "O arquivo nao e .pdf: $Pdf"; exit 1 }

if (-not (Get-Command pdf2md -ErrorAction SilentlyContinue)) {
    if (-not (Get-Command npm -ErrorAction SilentlyContinue)) {
        Write-Error "npm nao encontrado. Instale o Node.js (https://nodejs.org) e tente de novo."
        exit 1
    }
    Write-Output "pdf2md nao encontrado, instalando via npm..."
    npm install -g "@opendocsg/pdf2md" | Out-Null
}

$entrada = Join-Path ([IO.Path]::GetTempPath()) ("pdf2md-" + [guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Force $entrada, $Saida | Out-Null

try {
    Copy-Item -LiteralPath $Pdf -Destination $entrada
    pdf2md --inputFolderPath="$entrada" --outputFolderPath="$Saida" | Out-Null
}
finally {
    Remove-Item -LiteralPath $entrada -Recurse -Force -ErrorAction SilentlyContinue
}

$md = Join-Path $Saida ([IO.Path]::GetFileNameWithoutExtension($Pdf) + ".md")
if (-not (Test-Path -LiteralPath $md)) { Write-Error "A conversao nao gerou arquivo."; exit 1 }

$tamanho = (Get-Item -LiteralPath $md).Length
Write-Output "Gerado: $md ($tamanho bytes)"
if ($tamanho -lt 200) {
    Write-Output "AVISO: arquivo muito pequeno. O PDF pode ser escaneado (so imagem)."
}
