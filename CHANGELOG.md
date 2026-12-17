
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
- *(tofu)* Add new directory tofu for opentofu, commit main.tf and lock file
- *(tofu)* Add single resource block for debian vm to main.tf
- *(main.tf)* Complete first resource block for debian docker vm
- *(hosts.yml)* Modularize ansible hosts.yml, organizing machines by os
- *(playbooks)* Add new system-update.yml ansible playbook
- *(githooks)* Create first githooks script; tokei post-commit for codebase stats
- *(topology)* Add dozzle and beszel to docker containers subgraph, create new host software subgraph consisting of ansible and opentofu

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
- *(security)* Add security policy for the repository
- *(readme)* Add new misc. section with a licenses used subsection in readme
- *(readme)* List directories first and add SECURITY.md, LICENSE.txt, and LICENSE-DOCUMENTATION.txt bullets to repository contents section, remove blockquote and windows server from virtual machines section, add uptime kuma to docker containers section
- Add tofu bullet to main readme repository contents section, add separate readme for tofu directory
- *(readme)* Edit debian vm bullet in virtual machine listing to change it from a status to its current purpose in the lab
- *(readme)* Add ansible and opentofu bullets to host software section in root readme
- *(tofu)* Update tofu readme in accordance with new modular .tf files

### ⚙️ Miscellaneous Tasks

- *(dirs)* Delete docker compose directory
- *(gitignore)* Turn hosts.md into a dotfile and add it to gitignore to hide tailscale information
- *(gitignore)* Add .env to .gitignore
- *(licenses)* Add .txt file extension to LICENSE and LICENSE-DOCUMENTATION
- *(ansible)* Rename hosts group from ubuntu to linux_vms
- *(ansible)* Rename sysinfo.yml playbook to system-info.yml
- *(gitignore)* Add .terraform from opentofu to gitignore
- *(gitignore)* Add additional opentofu artifacts and .lazytf to gitignore
- *(tofu)* Split main.tf into modular files; docker.tf [debian machine], providers.tf, versions.tf

### 💼 Other

- Add MIT license to repo
- *(documentation)* Add secondary license CC BY 4.0 for coverage of non-software repository content
