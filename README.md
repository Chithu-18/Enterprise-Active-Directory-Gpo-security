Project 02 – Enterprise Active Directory & Group Policy Security
Windows Server 2022 | AD DS | DNS | Group Policy | PowerShell
A documented enterprise-style Active Directory lab demonstrating domain controller deployment, DNS integration, departmental OU design, user and security-group provisioning, baseline Group Policy, delegated administration, and validation.
> **Portfolio accuracy:** This repository is an implementation blueprint and lab starter kit. Update the status in this README only after you have personally completed and captured evidence for each activity. Do not describe a design-only step as production implementation.
1. Architecture
The diagram below renders automatically on GitHub when this README is opened.
```mermaid
flowchart TB
    Internet["Internet / Upstream Network"]
    FW["Firewall / Router<br/>DNS forwarder: 2.168.10.10"]
    SW["Managed Switch"]
    DC["AD-DC01<br/>Windows Server 2022<br/>2.168.10.10/24<br/>AD DS + DNS"]
    CLIENTS["Domain Client PCs<br/>2.168.10.101–150"]
    ADMIN["Admin Workstation<br/>2.168.10.50"]
    OU["Active Directory Domain<br/>adlab.example"]
    GPO["Group Policy<br/>Password / Lockout / Security"]
    DEPT["Departmental OUs<br/>IT / HR / Finance / Operations"]
    GROUPS["Role-based Security Groups"]
    USERS["Domain Users & Computers"]

    Internet --> FW
    FW --> SW
    SW --> DC
    SW --> CLIENTS
    SW --> ADMIN
    DC --> OU
    OU --> GPO
    OU --> DEPT
    DEPT --> GROUPS
    DEPT --> USERS
    CLIENTS -. "LDAP / Kerberos / DNS / SMB / RPC" .-> DC
    ADMIN -. "RSAT / delegated administration" .-> DC
```
> **Important IP-address note:** The requested `2.x.x.x` addressing format is used here as a fictional documentation example. `2.0.0.0/8` is public address space, not RFC1918 private space. Do **not** deploy these example addresses on a normal office, home, or internet-connected network. For a real lab, replace them with an unused private subnet such as `192.168.50.0/24`, `10.20.30.0/24`, or `172.20.30.0/24`. The domain `adlab.example` is reserved for documentation/testing.
2. Project objectives
Install and promote Windows Server 2022 as the first domain controller.
Install and configure AD DS and DNS.
Create a clear OU hierarchy for departments, users, workstations, servers, and administrative accounts.
Provision sample users and role-based security groups from CSV.
Design and apply a starter GPO baseline for password and account-lockout policy.
Demonstrate delegated administration using least privilege.
Validate DNS, domain services, replication readiness, GPO processing, and client domain connectivity.
3. Repository structure
```text
project-02-enterprise-active-directory-gpo-security/
├── README.md
├── Architecture/
│   └── architecture.mmd
├── Documentation/
│   ├── HLD.md
│   ├── LLD.md
│   ├── IMPLEMENTATION-SOP.md
│   ├── TEST-PLAN.md
│   └── SECURITY-NOTES.md
├── Configs/
│   ├── network-plan.md
│   └── sample-users.csv
├── Scripts/
│   ├── 01-Install-ADDS-DNS.ps1
│   ├── 02-Create-OU-Groups-Users.ps1
│   ├── 03-Create-Baseline-GPO.ps1
│   ├── 04-Validate-AD-DNS-GPO.ps1
│   └── 05-Backup-GPOs.ps1
└── Evidence/
    └── README.md
```
4. Example lab configuration
Component	Example value
Forest/domain	`adlab.example`
NetBIOS name	`ADLAB`
Domain controller	`AD-DC01`
DC address	`2.168.10.10/24` (documentation only)
Default gateway	`2.168.10.1` (documentation only)
DNS on clients	`2.168.10.10` (documentation only)
Client range	`2.168.10.101–2.168.10.150` (documentation only)
Admin workstation	`2.168.10.50` (documentation only)
Time zone	Set to the lab's actual location
See network-plan.md.
5. Implementation sequence
Prepare a clean Windows Server 2022 VM and assign a static address.
Rename the server to `AD-DC01` and restart.
Review and edit the variables at the top of `Scripts/01-Install-ADDS-DNS.ps1`.
Run the AD DS/DNS installation script in an elevated PowerShell session. Promotion causes a reboot.
Sign in using the domain administrator account.
Review and edit `Configs/sample-users.csv`; never use real employee personal data in a public repository.
Run `Scripts/02-Create-OU-Groups-Users.ps1` to create the OU layout and sample accounts.
Run `Scripts/03-Create-Baseline-GPO.ps1`. It creates a starter GPO; domain password/lockout settings are applied separately at domain level only if you rerun with `-ApplyDomainAccountPolicy` after reviewing the values.
Join a disposable Windows client to the domain and test policy processing.
Run validation and GPO backup scripts. Capture sanitized screenshots and test results.
Run scripts only in a disposable lab after reviewing them. The scripts are intentionally parameterized and should be tested on a snapshot before use.
6. Security design
Use separate named admin accounts; do not use a daily user account for domain administration.
Keep Domain Admins membership minimal.
Use role-based security groups and delegate at OU scope.
Do not store passwords in scripts, CSV files, Git history, or screenshots.
Use a password manager or secure secret-management method for lab credentials.
Apply GPOs to test OUs first; validate impact before broader linking.
Keep domain controllers patched, backed up, monitored, and physically/virtually protected.
Do not expose LDAP, SMB, Kerberos, or RDP directly to the public internet.
7. Status and evidence
Workstream	Intended evidence
AD DS/DNS	Server Manager roles, `Get-ADDomain`, DNS zone and records
OU/user/group design	ADUC or PowerShell output with fictional identities
GPO baseline	GPMC settings report and `gpresult /h`
Delegation	Delegation configuration and successful/denied test
Client join	System domain membership and `nltest /dsgetdc:adlab.example`
Validation	Sanitized output from validation script
See TEST-PLAN.md and Evidence README.
8. Current project status
[x] Documentation and architecture blueprint created
[x] Example PowerShell scripts and CSV template created
[ ] AD DS/DNS installed and verified in lab
[ ] OUs, groups, and sample users created
[ ] GPO baseline tested on a client
[ ] Delegation tested
[ ] Evidence captured and reviewed
Only mark a task complete after you perform it. This keeps the GitHub portfolio honest and interview-ready.
9. Disclaimer
This is an educational lab project. The example IPs are intentionally fictional and are not safe to route on a production or internet-connected network. Review all settings against your organization's security standards before adapting them.
