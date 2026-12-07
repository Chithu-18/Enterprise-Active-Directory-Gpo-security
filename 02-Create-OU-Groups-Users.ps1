#requires -RunAsAdministrator
# Run on the promoted domain controller or a management host with RSAT.
$ErrorActionPreference = 'Stop'
Import-Module ActiveDirectory

$Domain = Get-ADDomain
$BaseDN = $Domain.DistinguishedName
$CompanyOU = "OU=Company,$BaseDN"

# Create parent and child OUs idempotently.
$ous = @(
    @{Name='Company'; Parent=$BaseDN},
    @{Name='Users'; Parent=$CompanyOU},
    @{Name='IT'; Parent="OU=Users,$CompanyOU"},
    @{Name='HR'; Parent="OU=Users,$CompanyOU"},
    @{Name='Finance'; Parent="OU=Users,$CompanyOU"},
    @{Name='Operations'; Parent="OU=Users,$CompanyOU"},
    @{Name='Workstations'; Parent=$CompanyOU},
    @{Name='Servers'; Parent=$CompanyOU},
    @{Name='Groups'; Parent=$CompanyOU},
    @{Name='Admin-Accounts'; Parent=$CompanyOU}
)

foreach ($ou in $ous) {
    $dn = "OU=$($ou.Name),$($ou.Parent)"
    if (-not (Get-ADOrganizationalUnit -LDAPFilter "(distinguishedName=$dn)" -ErrorAction SilentlyContinue)) {
        New-ADOrganizationalUnit -Name $ou.Name -Path $ou.Parent -ProtectedFromAccidentalDeletion $true
        Write-Host "Created OU: $dn"
    } else {
        Write-Host "Exists: $dn"
    }
}

$groupsPath = "OU=Groups,$CompanyOU"
$groupNames = @('GG_IT_Helpdesk','GG_HR_Users','GG_Finance_Users','GG_Operations_Users')
foreach ($name in $groupNames) {
    if (-not (Get-ADGroup -Identity $name -ErrorAction SilentlyContinue)) {
        New-ADGroup -Name $name -SamAccountName $name -GroupScope Global -GroupCategory Security -Path $groupsPath
    }
}

$csvPath = Join-Path $PSScriptRoot '..\Configs\sample-users.csv'
$initialPassword = Read-Host "Enter a temporary password for sample accounts (lab only)" -AsSecureString
$rows = Import-Csv $csvPath

foreach ($row in $rows) {
    $targetOU = "OU=$($row.Department),OU=Users,$CompanyOU"
    $existing = Get-ADUser -Filter "SamAccountName -eq '$($row.SamAccountName)'" -ErrorAction SilentlyContinue
    if (-not $existing) {
        New-ADUser `
            -Name "$($row.GivenName) $($row.Surname)" `
            -GivenName $row.GivenName `
            -Surname $row.Surname `
            -SamAccountName $row.SamAccountName `
            -UserPrincipalName "$($row.SamAccountName)@$($Domain.DNSRoot)" `
            -Title $row.Title `
            -Department $row.Department `
            -Path $targetOU `
            -AccountPassword $initialPassword `
            -Enabled $true `
            -ChangePasswordAtLogon $true
        Write-Host "Created sample user: $($row.SamAccountName)"
    } else {
        Write-Host "User exists: $($row.SamAccountName)"
    }

    $group = switch ($row.Department) {
        'IT'         { 'GG_IT_Helpdesk' }
        'HR'         { 'GG_HR_Users' }
        'Finance'    { 'GG_Finance_Users' }
        'Operations' { 'GG_Operations_Users' }
    }
    if ($group) {
        Add-ADGroupMember -Identity $group -Members $row.SamAccountName -ErrorAction SilentlyContinue
    }
}
Write-Host "OU, group and sample-user provisioning completed. Review membership and account status."
