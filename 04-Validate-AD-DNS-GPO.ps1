#requires -RunAsAdministrator
$ErrorActionPreference = 'Continue'

Write-Host "`n=== Domain ==="
Get-ADDomain | Select-Object DNSRoot, NetBIOSName, DomainMode

Write-Host "`n=== Domain Controllers ==="
Get-ADDomainController -Filter * | Select-Object HostName, IPv4Address, Site, IsGlobalCatalog

Write-Host "`n=== DNS service ==="
Get-Service DNS

$domain = (Get-ADDomain).DNSRoot
Write-Host "`n=== DC locator SRV record ==="
Resolve-DnsName "_ldap._tcp.dc._msdcs.$domain" -Type SRV

Write-Host "`n=== SYSVOL and NETLOGON shares ==="
Get-SmbShare -Name SYSVOL, NETLOGON -ErrorAction SilentlyContinue

Write-Host "`n=== Replication summary (meaningful in multi-DC environments) ==="
repadmin /replsummary

Write-Host "`n=== GPO inventory ==="
Get-GPO -All | Select-Object DisplayName, GpoStatus, ModificationTime

Write-Host "`nValidation commands completed. Review each output and record pass/fail in TEST-PLAN.md."
