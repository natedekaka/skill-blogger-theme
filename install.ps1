#!/usr/bin/env pwsh
# Pemasang skill blogger-theme untuk Windows (PowerShell).
# Default: salin ke $env:USERPROFILE\.agents\skills\blogger-theme

param(
  [switch]$Symlink,
  [string]$Target = (Join-Path $env:USERPROFILE ".agents\skills\blogger-theme"),
  [switch]$Force,
  [switch]$Help
)

if ($Help) {
  Write-Host @"
Pemakaian: .\install.ps1 [-Symlink] [-Target DIR] [-Force] [-Help]

Opsi:
  -Symlink     Buat symlink/junction (butuh izin Developer Mode/admin di sebagian sistem).
  -Target DIR  Folder tujuan skill (default: $env:USERPROFILE\.agents\skills\blogger-theme)
  -Force       Ganti target yang sudah ada (dibackup otomatis).
  -Help        Tampilkan bantuan.

Contoh:
  .\install.ps1
  .\install.ps1 -Symlink
  .\install.ps1 -Target "$env:USERPROFILE\.config\opencode\skills\blogger-theme"
"@
  exit 0
}

$Source = Split-Path -Parent $MyInvocation.MyCommand.Path
$SkillFile = Join-Path $Source "SKILL.md"
if (-not (Test-Path $SkillFile)) {
  Write-Error "SKILL.md tidak ditemukan di $Source"
  exit 1
}

$Parent = Split-Path -Parent $Target
if (-not (Test-Path $Parent)) {
  New-Item -ItemType Directory -Force -Path $Parent | Out-Null
}

if (Test-Path $Target) {
  $resolved = $null
  try { $resolved = (Get-Item $Target).Target } catch {}
  if ($resolved -and ((Resolve-Path $Source).Path -eq (Resolve-Path $resolved -ErrorAction SilentlyContinue).Path)) {
    Write-Host "Sudah terpasang: $Target -> $Source"
    exit 0
  }
  if ($Force) {
    $stamp = Get-Date -Format "yyyyMMdd-HHmmss"
    $backup = "$Target.backup.$stamp"
    Write-Host "Target sudah ada, memindahkan ke backup: $backup"
    Move-Item -Path $Target -Destination $backup -Force
  } else {
    Write-Error "Target sudah ada: $Target. Gunakan -Force untuk mengganti (backup otomatis), atau hapus manual."
    exit 1
  }
}

if ($Symlink) {
  try {
    New-Item -ItemType SymbolicLink -Path $Target -Target $Source | Out-Null
    Write-Host "Berhasil memasang (symlink): $Target -> $Source"
  } catch {
    Write-Warning "Gagal membuat symlink: $($_.Exception.Message)"
    Write-Warning "Mencoba mode copy..."
    Copy-Item -Recurse -Force -Path $Source -Destination $Target
    Write-Host "Berhasil memasang (copy): $Target"
  }
} else {
  Copy-Item -Recurse -Force -Path $Source -Destination $Target
  Write-Host "Berhasil memasang (copy): $Target"
}

Write-Host ""
Write-Host "Cek: $(Join-Path $Target 'SKILL.md')"
Write-Host "Langkah berikutnya: reload/start ulang session agent Anda, lalu panggil skill 'blogger-theme'."
