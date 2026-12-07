# Network Plan (fictional example)

> The requested 2.x.x.x format is shown for visual consistency only. It is public address space, not private RFC1918 space. Do not configure it on a normal connected network. Replace it before implementation with an unused RFC1918 subnet.

| Device / role | Example address | Notes |
|---|---:|---|
| Default gateway | 2.168.10.1/24 | Documentation placeholder |
| AD-DC01 | 2.168.10.10/24 | Static |
| Admin workstation | 2.168.10.50/24 | DHCP reservation or static |
| Client pool | 2.168.10.101–150 | DHCP scope |
| DNS for domain clients | 2.168.10.10 | Internal AD DNS |

Suggested real lab replacement: `192.168.50.0/24`, if confirmed unused. Example mapping: gateway `192.168.50.1`, DC `192.168.50.10`, admin PC `192.168.50.50`, clients `192.168.50.101–150`.
