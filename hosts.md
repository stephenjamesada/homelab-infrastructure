| Hostname | Role | Network | IP | Tailscale | OS | Type | Host | Notes | Updated |
|----------|------|---------|----|-----------|----|------|------|-------|---------|
| ddh1     | Workstation | Home LAN | 192.168.1.136 | 100.67.232.82 | Debian | Physical | ThinkCentre M700 | Daily Driver | 2026-08-01 |
| stephens-ubuntu | Hypervisor | Home LAN | 192.168.1.19 | 100.88.98.48 | Ubuntu Server | Physical | ThinkPad T560 | KVM host, homelab | 2026-08-01 |
| opnsense | WAN | Home LAN | 192.168.122.243 | 100.115.79.64 | OPNsense | VM | stephens-ubuntu | WAN interface | 2026-08-23 |
| opnsense | LAN | Lab LAN | 192.168.50.1 | 100.115.79.64 | OPNsense | VM | stephens-ubuntu | Gateway, route advertised on tailnet | 2026-08-23 |
| docker-debian | Docker VM | Lab LAN | 192.168.50.49 | 100.83.75.12 | Debian | VM | stephens-ubuntu | --- | 2026-08-02 |
| WIN-JILKRN87TK8 | Domain Controller | Lab LAN | 192.168.50.223 | 100.75.75.37 | Windows Server 2022 | VM | stephens-ubuntu | Active Directory | 2026-08-01 |
| gns3vm   | GNS3 | Lab LAN | 192.168.50.139 | 100.68.245.3 | Ubuntu 26.04 LTS | VM | stephens-ubuntu | --- | 2026-08-23 |
| haos     | Home Assistant VM | Lab LAN | 192.168.50.71 | 100.100.34.110 | Home Assistant OS |  VM | stephens-ubuntu | --- | 2026-08-23 |
