# Verificação local da P01: formatação, lint, testes do host e build bare-metal.
# Uso: powershell -ExecutionPolicy Bypass -File scripts\check.ps1
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
Set-Location -LiteralPath $root

function Invoke-Step([string]$Label, [scriptblock]$Command) {
    Write-Host "==> $Label" -ForegroundColor Magenta
    & $Command
    if ($LASTEXITCODE -ne 0) {
        Write-Host "FALHOU: $Label (exit $LASTEXITCODE)" -ForegroundColor Red
        exit $LASTEXITCODE
    }
}

Invoke-Step 'cargo fmt --check' { cargo fmt --all -- --check }
Invoke-Step 'clippy (tesserion-core, host)' { cargo clippy -p tesserion-core --all-targets -- -D warnings }
Invoke-Step 'testes (tesserion-core, host)' { cargo test -p tesserion-core }
Invoke-Step 'clippy (tesserion, x86_64-unknown-none)' { cargo clippy -p tesserion --target x86_64-unknown-none -- -D warnings }
Invoke-Step 'build (tesserion, x86_64-unknown-none)' { cargo build -p tesserion --target x86_64-unknown-none }

Write-Host 'OK: verificação da P01 concluída (compilação e testes do host; boot NÃO verificado).' -ForegroundColor Green
