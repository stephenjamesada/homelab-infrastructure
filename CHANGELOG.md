
### 🚀 Features

- *(phosts)* Add phosts.md [meaning public hosts], a more restrictive host inventory file for tracking hostname, type, role, network, and/or os
- *(topology)* Initialize both topology.dot and generated topology.svg
- *(scripts)* Add build-topology.sh, for automating topology graph changes
- *(topology)* Add new subgraph for miscellaneous physical devices on the tailnet, and connect them to tailscale accordingly
- *(topology)* Make graph background transparent, but preserve white background for subgraphs
- *(ansible)* Add new ansible directory to repository
- *(ansible)* Add first playbook, sysinfo.yml, output machine hostname, version, and version number
- *(playbooks)* Add distribution release to OS display task in sysinfo.yml playbook
- *(playbooks)* Add myping.yml, a playbook that simply pings all VMs
- Add auto-generated changelog and cliff.toml from git-cliff
- *(libvirt)* Add new libvirt directory for xmls of domains and networks
- *(compose)* Add first docker-compose.yml [for gitea]
- *(compose)* Add portainer stack to compose directory
- *(gitea)* Add gitea to proxy network
- *(dashy)* Add dashy service to compose
- *(npm)* Add nginx proxy manager to compose
- *(filegator)* Add filegator to compose
- *(topology)* Remove haos, add current docker containers
- *(topology)* Add filegator and dashy to topology, change virtual machine and tailscale topology nodes to a dashed style
- *(dashy)* Add dashy's conf.yml to its compose directory
- *(compose)* Add new dozzle directory and compose file
- *(compose)* Add beszel directory with compose file
- *(libvirt)* Add pools subdir and included pools to libvirt
- *(libvirt/pools)* Add inactive isos pool to libvirt pools
- *(compose)* Add uptime kuma subdirectory to compose directory
- *(topology)* Add uptime kuma and rocky to topology, remove windows server 2022

### 📚 Documentation

- *(readme)* Add new Host Software and Virtual Machines sections to readme
- *(readme)* Add repository contents section above hardware section, detailing purposes of each repo file [excluding readme]
- *(readme)* Add topology.dot bullet to repository contents section, add new topology section to show generated SVG
- *(readme)* Add new bullet points for topology.svg and build-topology.sh inside of repository contents section
- *(readme)* Add ansible directory bullet to repository contents section
- *(readme)* Add compose directory as bullet to repo contents section
- *(phosts)* Remove HAOS from virtual machine table
- *(readme)* Remove HAOS bullet from readme
- *(readme)* Add docker containers section above topology
- *(readme)* Add libvirt bullet and blockquote to discuss function of other repo readmes
- Add readme files for compose and libvirt, including libvirt subdirectories
- *(compose/readme)* Add uptime kuma to bullet to top-level compose readme
- *(phosts)* Append docker-debian hostname to include .home.arpa realm, replace windows server 2022 entry with rocky-ipa entry

### ⚙️ Miscellaneous Tasks

- *(dirs)* Delete docker compose directory
- *(gitignore)* Turn hosts.md into a dotfile and add it to gitignore to hide tailscale information
- *(gitignore)* Add .env to .gitignore
