# EVE-NG link map

Fill in labels from the EVE-NG canvas and verify interface names from the device consoles. Use an isolated management segment if required for Ansible and document the chosen attachment.

| Network or adjacency | Endpoints | EVE network / port labels | Guest interfaces | Frame or path expectations |
| --- | --- | --- | --- | --- |
| Site A LAN | Ubuntu A ↔ SRX-A | TODO | TODO | Untagged initially, VLAN 10 after migration |
| Site B LAN | Ubuntu B ↔ SRX-B | TODO | TODO | Untagged initially, VLAN 20 after migration |
| WAN transit | SRX-A ↔ SRX-B | TODO | TODO | Isolated Layer 2 network carrying WAN traffic |
| IPsec overlay | SRX-A ↔ SRX-B | Logical link | TODO tunnel units | Encapsulated over the WAN |
| Management | Controller ↔ SRX-A and SRX-B | TODO | TODO | Document controller reachability and management scope |

- EVE-NG lab name and revision. TODO
- Console access and recovery method for each node. TODO
- Evidence link for verified port mapping. TODO
