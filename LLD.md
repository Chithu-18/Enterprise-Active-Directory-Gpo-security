# Low-Level Design (LLD)

## 1. Server build

| Setting | Lab value |
|---|---|
| Hostname | `AD-DC01` |
| OS | Windows Server 2022 Desktop Experience |
| Role | First writable domain controller |
| IPv4 | `2.168.10.10/24` (documentation only) |
| Gateway | `2.168.10.1` (documentation only) |
| Preferred DNS | `127.0.0.1` after DNS role is installed; before promotion use the planned DNS/bootstrap approach |
| Domain | `adlab.example` |
| Forest/domain functional level | Windows Server 2016 or the highest level supported by the environment; choose deliberately |

## 2. OU and group layout

| OU | Purpose |
|---|---|
| `OU=Users,OU=Company,DC=adlab,DC=example` | Parent for employee accounts |
| `OU=IT,...` | IT users |
| `OU=HR,...` | HR users |
| `OU=Finance,...` | Finance users |
| `OU=Operations,...` | Operations users |
| `OU=Workstations,OU=Company,...` | Domain client computer objects |
| `OU=Servers,OU=Company,...` | Member servers |
| `OU=Groups,OU=Company,...` | Role-based security groups |
| `OU=Admin-Accounts,OU=Company,...` | Privileged test identities |

Security groups use the `GG_<Department>_<Role>` naming convention, for example `GG_IT_Helpdesk`. Assign permissions to groups rather than individual users.

## 3. DNS
- AD-integrated forward lookup zone: `adlab.example`.
- Domain controller registers its host and service records dynamically.
- Domain clients use only internal AD DNS for domain discovery.
- Configure DNS forwarders on the DNS server for external name resolution; do not point domain clients directly to public DNS.
- Validate SRV records under `_msdcs.adlab.example`.

## 4. Group Policy baseline

| GPO | Link target | Example controls |
|---|---|---|
| `GPO-Domain-Account-Policy` | Domain root | Password length/history/complexity and account lockout |
| `GPO-Workstation-Baseline` | Workstations OU | Screen-lock, Windows Firewall, audit and update settings (to be tested) |
| `GPO-Server-Baseline` | Servers OU | Server-specific audit and security settings (separate validation required) |

Domain account password and lockout policy normally belongs at the domain level for domain accounts. Fine-grained password policies are an alternative for different account populations. Do not casually set conflicting password settings in child OUs.

## 5. Delegation
Delegate only the minimum required tasks on the relevant OU (for example, reset passwords for users in a department). Do not add helpdesk operators to Domain Admins. Test both allowed and denied actions with a non-privileged test identity.

## 6. Ports and protocols
Typical AD dependencies include DNS 53 TCP/UDP, Kerberos 88 TCP/UDP, LDAP 389 TCP/UDP, SMB 445 TCP, Kerberos password change 464 TCP/UDP, RPC endpoint mapper 135 TCP, dynamic RPC TCP range, Global Catalog 3268/3269 TCP, and NTP 123 UDP. Restrict flows to required internal systems and verify against Microsoft's current port requirements before production use.

## 7. Backup and rollback
- Take a VM snapshot before promotion and major GPO changes (snapshot is not a substitute for system-state backup).
- Back up GPOs using the supplied script.
- Configure supported system-state backup for domain controllers.
- Document recovery credentials securely and test recovery procedures.
