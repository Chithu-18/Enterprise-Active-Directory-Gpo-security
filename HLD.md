# High-Level Design (HLD)

## 1. Purpose
Provide centralized identity, authentication, name resolution, policy management, and delegated administration for a small enterprise lab.

## 2. Scope
Included: one Windows Server 2022 domain controller, AD DS, integrated DNS, departmental OUs, security groups, sample users, starter GPOs, and a domain-joined Windows client.

Excluded: production multi-site AD, multiple-domain forest, AD Certificate Services, Entra Connect, production PKI, SIEM integration, and disaster-recovery site.

## 3. Logical architecture
- Forest: `adlab.example`
- Domain: `adlab.example`
- NetBIOS: `ADLAB`
- Initial domain controller: `AD-DC01`
- DNS: AD-integrated DNS hosted on the domain controller
- Clients: Windows 10/11 test endpoints using the domain controller as preferred DNS
- Administration: separate admin workstation with RSAT; delegated tasks assigned at OU scope

## 4. Addressing
The sample `2.168.10.0/24` values are documentation-only and must not be deployed on a normal network because they are not private RFC1918 addresses. Replace them with a verified unused private subnet before building the lab.

## 5. OU strategy
- `OU=Company`
  - `OU=Users`
    - `OU=IT`
    - `OU=HR`
    - `OU=Finance`
    - `OU=Operations`
  - `OU=Workstations`
  - `OU=Servers`
  - `OU=Groups`
  - `OU=Admin-Accounts`

## 6. Security principles
- Least privilege and role separation.
- Separate standard and privileged identities.
- GPOs scoped to the smallest practical OU.
- No shared administrator passwords.
- No direct public exposure of domain services.
- GPO change control, backups, and rollback plan.

## 7. Availability and recovery
This starter design has a single DC and therefore a single point of failure. For production, design at least two writable domain controllers, reliable DNS, system-state backups, tested recovery, monitoring, and site-aware replication. A single-DC lab is not a production HA design.

## 8. Assumptions and dependencies
- Windows Server 2022 licensed/activated as appropriate.
- Static addressing and correct time synchronization.
- Client-to-DC connectivity for required AD ports.
- Administrative access for role installation and domain promotion.
- Snapshot/backup taken before major changes.
