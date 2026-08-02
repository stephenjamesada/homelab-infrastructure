| Hostname | Role | Network | IP | Tailscale | OS | Type | Host | Notes | Updated |
|----------|------|---------|----|-----------|----|------|------|-------|---------|
| ddh1     | Workstation | Home LAN | 192.168.1.136 | 100.67.232.82 | Debian | Physical | ThinkCentre M700 | Daily Driver | 2026-08-01 |
| stephens-ubuntu | Hypervisor | Home LAN | 192.168.1.19 | 100.88.98.48 | Ubuntu Server | Physical | ThinkPad T560 | KVM host, homelab | 2026-08-01 |
| opnsense | WAN | Home LAN | 192.168.122.243 | --- | OPNsense | VM | stephens-ubuntu | WAN interface | 2026-08-01 |
| opnsense | LAN | Lab LAN | 192.168.50.1 | --- | OPNsense | VM | stephens-ubuntu | Gateway | 2026-08-01 |
| docker-debian | Docker VM | Lab LAN | 192.168.50.194 | 100.83.75.12 | Debian | VM | stephens-ubuntu | Containers | 2026-08-01 |
| WIN-JILKRN87TK8 | Domain Controller | Lab LAN | 192.168.50.223 | 100.75.75.37 | Windows Server 2022 | VM | stephens-ubuntu | Active Directory | 2026-08-01 |
