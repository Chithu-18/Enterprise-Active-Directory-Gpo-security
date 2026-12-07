#requires -RunAsAdministrator
param(
    [switch]$ApplyDomainAccountPolicy
)
# Creates a starter GPO and optionally applies domain password/lockout policy.
# Review all values with your security baseline before enabling the switch.
$ErrorActionPreference = 'Stop'
Import-Module GroupPolicy
Import-Module ActiveDirectory

$Domain = Get-ADDomain
$DomainDN = $Domain.DistinguishedName
$GpoName = 'GPO-Domain-Account-Policy'

$gpo = Get-GPO -Name $GpoName -ErrorAction SilentlyContinue
if (-not $gpo) {
    $gpo = New-GPO -Name $GpoName -Comment 'Starter account security policy; review before production.'
}

# Example workstation setting. Inspect in GPMC and link only to the intended test OU.
Set-GPRegistryValue -Name $GpoName `
    -Key 'HKLM\Software\Policies\Microsoft\Windows\System' `
    -ValueName 'EnableSmartScreen' -Type DWord -Value 1

if ($ApplyDomainAccountPolicy) {
    # Domain password/lockout policy is configured at domain level.
    # This is NOT a normal child-OU GPO setting.
    Set-ADDefaultDomainPasswordPolicy `
        -Identity $Domain.DNSRoot `
        -MinPasswordLength 12 `
        -ComplexityEnabled $true `
        -PasswordHistoryCount 12 `
        -MinPasswordAge (New-TimeSpan -Days 1) `
        -MaxPasswordAge (New-TimeSpan -Days 90) `
        -LockoutThreshold 5 `
        -LockoutDuration (New-TimeSpan -Minutes 15) `
        -LockoutObservationWindow (New-TimeSpan -Minutes 15) `
        -Confirm
    Write-Host "Domain password and lockout policy updated."
} else {
    Write-Warning "Domain password/lockout policy was NOT changed. Re-run with -ApplyDomainAccountPolicy after reviewing values."
}

Write-Host "Created/verified $GpoName."
Write-Warning "Review GPO in GPMC. Link it only after testing. The domain account policy above is configured separately at domain level."
