
### 🚀 Features

- *(phosts)* Add phosts.md [meaning public hosts], a more restrictive host inventory file for tracking hostname, type, role, network, and/or os
- *(topology)* Initialize both topology.dot and generated topology.svg
- *(scripts)* Add build-topology.sh, for automating topology graph changes
- *(topology)* Add new subgraph for miscellaneous physical devices on the tailnet, and connect them to tailscale accordingly
- *(topology)* Make graph background transparent, but preserve white background for subgraphs
- *(ansible)* Add new ansible directory to repository

### 📚 Documentation

- *(readme)* Add new Host Software and Virtual Machines sections to readme
- *(readme)* Add repository contents section above hardware section, detailing purposes of each repo file [excluding readme]
- *(readme)* Add topology.dot bullet to repository contents section, add new topology section to show generated SVG
- *(readme)* Add new bullet points for topology.svg and build-topology.sh inside of repository contents section
- *(readme)* Add ansible directory bullet to repository contents section

### ⚙️ Miscellaneous Tasks

- *(dirs)* Delete docker compose directory
- *(gitignore)* Turn hosts.md into a dotfile and add it to gitignore to hide tailscale information
