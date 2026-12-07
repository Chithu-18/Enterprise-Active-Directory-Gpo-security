#requires -RunAsAdministrator
$ErrorActionPreference = 'Stop'
Import-Module GroupPolicy

$timestamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$backupRoot = Join-Path $PSScriptRoot "..\..\GPO-Backups\$timestamp"
New-Item -ItemType Directory -Path $backupRoot -Force | Out-Null

Backup-GPO -All -Path $backupRoot
Write-Host "GPO backup saved to: $backupRoot"
