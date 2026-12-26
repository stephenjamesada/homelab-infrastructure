# Homelab Infrastructure

This is my repository for documenting what my single-machine homelab is and what it does.
[homelab-notes](https://github.com/stephenjamesada/homelab-notes) is different, documenting its process.

## Repository Contents

- [ansible/](ansible)                                    → Ansible configuration, inventory and playbooks
- [compose/](compose)                                    → Docker compose files separated by service
- [libvirt/](libvirt)                                    → Libvirt domain, network, and pool configuration XMLs
- [tofu/](tofu)                                          → OpenTofu HCL infrastructure configurations
- [packer/](packer)                                      → Golden images made with Packer, image-specific cloud-init configs
- [ipa/](ipa)                                            → FreeIPA documentation and miscellaneous identity information
- [phosts.md](phosts.md)                                 → Public hosts file, showing basic node information
- [topology.dot](topology.dot)                           → Graph-as-code for topology diagram
- [topology.svg](topology.svg)                           → Generated vector image of the topology
- [build-topology.sh](build-topology.sh)                 → Extremely simple Bash script that automates topology construction
- [SECURITY.md](SECURITY.md)                             → Security policy for this repository
- [LICENSE.txt](LICENSE.txt)                             → MIT License
- [LICENSE-DOCUMENTATION.txt](LICENSE-DOCUMENTATION.txt) → CC BY 4.0

> README files in subdirectories will function mostly as guides to make browsing the configs and supplemental
documentation easier.

## Hardware

![ThinkPad T560 opened with pfetch](images/thinkpad-3.jpg)

- **Machine**: Lenovo Thinkpad T560
- **OS**: Ubuntu Server (Noble Numbat)
- **CPU**: Intel Core i5-6200U
- **RAM**: Kingston 16GB DDR3
- **Storage**: Intel DC S3700-Series 1TB Enterprise SATA SSD

![TP-Link TL-SG105 Network Switch](images/lab-switch.jpg)

- **Switch**: TP-Link TL-SG105 Network Switch
- **Cables**: 3ft CAT6 Ethernet Cables
- **Connections**: ThinkPad (Uplink), PS5, Desktop

## Host Software

- KVM/QEMU
- Tailscale
- Ansible
- OpenTofu
- Packer

## Virtual Machines

- OPNsense (VM LAN, tailnet exit node, subnet routes advertised to nodes on tailnet)
- GNS3 (for network topologies; see [topologies](https://github.com/stephenjamesada/topologies))
- Debian (for Docker services)
- Rocky Linux 10 (FreeIPA)

## Docker Containers

- Gitea (self-host repositories)
- FileGator (surface-level srv administration)
- Portainer (container management)
- Dashy (homelab homepage)
- Nginx Proxy Manager (NPM; reverse proxy for all web services)
- Uptime Kuma
- Beszel
- Dozzle

## Topology

![Homelab Topology](images/topology.svg)

## Pages

### Dashy

![Dashy Homepage](images/dashy.png)

### Beszel

![Beszel Dashboard](images/beszel.png)

### Gitea

![Gitea Feed](images/gitea.png)

### Portainer

![Portainer Dashboard](images/portainer.png)

### Nginx Proxy Manager (NPM)

![NPM Proxy Host Dashboard](images/npm.png)

---

## Misc.

### Licenses Used

- MIT License
- CC BY 4.0

MIT License gives coverage to software used in this repository, and is limited in scope to software.
CC BY 4.0 fills the gaps by covering documentation, diagrams, and other configurations present.
