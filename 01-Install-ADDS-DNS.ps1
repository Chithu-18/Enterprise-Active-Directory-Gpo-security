#requires -RunAsAdministrator
# Review all variables before running. Promotion restarts the server.
$ErrorActionPreference = 'Stop'

$ComputerName = 'AD-DC01'
$DomainName   = 'adlab.example'
$NetBIOSName  = 'ADLAB'

Write-Host "Pre-check: current computer is $env:COMPUTERNAME"
if ($env:COMPUTERNAME -ne $ComputerName) {
    Rename-Computer -NewName $ComputerName -Force
    Write-Warning "Computer renamed. Restart the server, then rerun this script."
    exit 0
}

Install-WindowsFeature AD-Domain-Services, DNS -IncludeManagementTools

$dsrmPassword = Read-Host "Enter a strong Directory Services Restore Mode password" -AsSecureString

Install-ADDSForest `
    -DomainName $DomainName `
    -DomainNetbiosName $NetBIOSName `
    -InstallDNS `
    -SafeModeAdministratorPassword $dsrmPassword `
    -Force
# Server restart is initiated by the ADDSDeployment cmdlet.
