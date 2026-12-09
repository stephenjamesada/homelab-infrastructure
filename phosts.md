# Host Inventory

## Physical Machines

| Hostname | Type | OS | Role |
|----------|------|----|------|
| ddh1     | Physical | Debian | Desktop Workstation |
| stephens-ubuntu | Physical | Ubuntu Server | Main homelab machine, hypervisor |

## Virtual Machines

> Lab in network field = on the OPNsense LAN

| Hostname | Type | Role | Network |
|----------|------|------|---------|
| opnsense | Virtual | LAN | Lab    |
| gns3vm  | Virtual | Network topologies | Lab    |
| docker-debian.home.arpa | Virtual | Docker | Lab    |
| ipa.home.arpa | Virtual | FreeIPA | Lab    |
