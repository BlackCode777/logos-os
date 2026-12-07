# Executa o kernel no QEMU (esqueleto da P01).
# Na P01 o QEMU ainda não está instalado nem o kernel é bootável: este script
# só verifica os pré-requisitos e encerra com erro explícito. Não toca em discos.
# O comando real de boot (com Limine, ISO e serial) será definido na fase P02.
$ErrorActionPreference = 'Stop'

$qemu = Get-Command qemu-system-x86_64.exe -ErrorAction SilentlyContinue
if (-not $qemu) {
    Write-Host 'QEMU não encontrado (qemu-system-x86_64.exe). Instalação pendente de aprovação (P02).' -ForegroundColor Yellow
    exit 2
}

Write-Host 'QEMU encontrado, mas o boot real ainda não está implementado (P02).' -ForegroundColor Yellow
exit 3
