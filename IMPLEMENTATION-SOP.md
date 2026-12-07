# Implementation SOP – AD DS, DNS, OUs and GPO

## Change preparation
1. Confirm this is an isolated lab and replace the example public-range IPs with an unused RFC1918 subnet.
2. Confirm hostname, static IP, gateway, DNS plan, domain name, and time source.
3. Take a VM snapshot and ensure console access.
4. Review every script and CSV. Use fictional test identities only.

## Install and promote AD DS
1. Sign in to Windows Server 2022 using a local administrator.
2. Set a static IPv4 address and rename the server to `AD-DC01`; restart.
3. Open elevated PowerShell.
4. Edit variables in `Scripts/01-Install-ADDS-DNS.ps1`.
5. Run the script. It installs AD DS/DNS and promotes the server; the server restarts.
6. Sign in as `ADLAB\\Administrator` (or the appropriate domain admin format).
7. Verify the domain and DNS service.

## Create directory structure
1. Review `Configs/sample-users.csv`.
2. Change the script's initial password handling to a secure lab-only secret prompt (the supplied script prompts interactively).
3. Run `Scripts/02-Create-OU-Groups-Users.ps1`.
4. Verify OUs, groups, and test users in Active Directory Users and Computers or with PowerShell.

## Configure GPO
1. Run `Scripts/03-Create-Baseline-GPO.ps1` after reviewing its settings.
2. By default, the script does not change the domain password/lockout policy. After reviewing the example values, rerun with `-ApplyDomainAccountPolicy` to apply them (the script prompts for confirmation).
3. Inspect the created GPO in Group Policy Management. The password/lockout policy is a domain-level account policy, not a child-OU GPO setting. Link the workstation GPO only to the intended test OU.
4. Run `gpupdate /force` on the client and sign out/in or restart if required.
5. Generate `gpresult /h` and verify the winning GPO.

## Validation and closeout
1. Run `Scripts/04-Validate-AD-DNS-GPO.ps1`.
2. Join a test client to the domain and validate sign-in.
3. Test delegated administration with a non-privileged test account.
4. Back up GPOs using `Scripts/05-Backup-GPOs.ps1`.
5. Capture sanitized evidence and update the README status checklist.
6. Record issues, remediation, and final test results.
