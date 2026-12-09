# Homelab Infrastructure

This is my repository for documenting what my single-machine homelab is and what it does.
[homelab-notes](https://github.com/stephenjamesada/homelab-notes) is different, documenting its process.

## Repository Contents

- [phosts.md](phosts.md) → Public hosts file, showing basic node information
- [topology.dot](topology.dot) → Graph-as-code for topology diagram
- [topology.svg](topology.svg) → Generated vector image of the topology
- [build-topology.sh](build-topology.sh) → Extremely simple Bash script that automates topology construction
- [ansible/](ansible) → Ansible configuration, inventory and playbooks
- [compose/](compose) → Docker compose files separated by service
- [libvirt/](libvirt) → Libvirt domain, network, and pool configuration XMLs

> README files in subdirectories will function mostly as guides to make browsing the configs and supplemental
documentation easier.

## Hardware

- **Machine**: Lenovo Thinkpad T560
- **OS**: Ubuntu Server (Noble Numbat)
- **CPU**: Intel Core i5-6200U
- **RAM**: Kingston 16GB DDR3
- **Storage**: Intel DC S3700-Series 1TB Enterprise SATA SSD

## Host Software

- KVM/QEMU
- Tailscale

## Virtual Machines

- OPNsense (VM LAN, tailnet exit node, subnet routes advertised to nodes on tailnet)
- GNS3 (for network topologies; see [topologies](https://github.com/stephenjamesada/topologies))
- Debian (planned for Docker)
- Windows Server 2022 (Active Directory learning)

> My Windows Server 2022 license expires soon, so the plan is to swap it out either with Fedora Server,
> Rocky Linux, or AlmaLinux and use FreeIPA as a replacement identity server. I may also consider removing
> HAOS from the stack because it has been sitting unused for some time now, so I can save resources.

## Docker Containers

- Gitea (self-host repositories)
- FileGator (surface-level srv administration)
- Portainer (container management)
- Dashy (homelab homepage)
- Nginx Proxy Manager (NPM; reverse proxy for all web services)

## Topology

![Homelab Topology](topology.svg)

---

## Misc.

### Licenses Used

- MIT License
- CC BY 4.0

MIT License gives coverage to software used in this repository, and is limited in scope to software.
CC BY 4.0 fills the gaps by covering documentation, diagrams, and other configurations present.
