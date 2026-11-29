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