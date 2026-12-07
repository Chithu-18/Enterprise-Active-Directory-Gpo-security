# Security Notes and Design Decisions

- **Single domain controller:** acceptable for a small lab only; it is a single point of failure.
- **DNS dependency:** AD clients must use internal AD DNS to locate domain services.
- **Privileged identities:** separate daily-use and administrative accounts; minimize privileged group membership.
- **Delegation:** use OU-scoped delegation and validate both allowed and denied operations.
- **Password policy:** use a domain-level policy or fine-grained password policies; avoid conflicting OU-level assumptions.
- **GPO rollout:** test in a pilot OU before wider linking. Keep a backup and rollback plan.
- **Credential hygiene:** no plaintext passwords or secrets in GitHub. Rotate any lab credentials that may have been exposed.
- **Public repository hygiene:** sanitize screenshots, hostnames, usernames, email addresses, IPs, domain names, and logs before publishing.
- **Network controls:** do not expose AD protocols to the internet. Permit only required internal flows.
