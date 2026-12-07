# Test Plan and Acceptance Criteria

| ID | Test | Expected result |
|---|---|---|
| AD-01 | `Get-ADDomain` | Returns `adlab.example` |
| AD-02 | `Get-ADDomainController -Discover` | Discovers AD-DC01 |
| DNS-01 | Resolve `AD-DC01.adlab.example` from client | Resolves to the lab DC address |
| DNS-02 | Query `_ldap._tcp.dc._msdcs.adlab.example` SRV record | Returns DC locator record |
| OU-01 | Inspect Company OU tree | Required OUs exist |
| ID-01 | Find sample users and groups | CSV sample objects exist |
| GPO-01 | `gpresult /r` on test client | Intended GPO is applied |
| GPO-02 | Review GPMC report | Configured settings match approved baseline |
| SEC-01 | Helpdesk test account resets permitted user password | Allowed only in delegated OU |
| SEC-02 | Helpdesk test account attempts Domain Admin operation | Denied |
| CLIENT-01 | Join disposable Windows client | Domain join succeeds |
| BACKUP-01 | Run GPO backup script | Backup folder contains GPO backup data |

Record date, tester, machine, command, actual result, pass/fail, and evidence filename for every test. Never include passwords, tokens, real employee data, or sensitive production details.
