# Target topology

```mermaid
flowchart LR
    subgraph A["Site A · AS 65001"]
        UA["Ubuntu A"] ---|"10.10.10.0/24 · final VLAN 10"| SA["SRX-A"]
    end
    subgraph B["Site B · AS 65002"]
        SB["SRX-B"] ---|"10.20.20.0/24 · final VLAN 20"| UB["Ubuntu B"]
    end
    SA --- WAN["Isolated Layer 2 WAN · 198.51.100.0/30"] --- SB
    SA <-.->|"IKEv2/IPsec overlay · eBGP · proposed 169.254.100.0/30"| SB
```

The direct SRX-to-SRX overlay line represents a logical tunnel over the WAN network. Each Ubuntu node attaches to its own site LAN. Begin with untagged frames on both LAN links, then migrate each LAN to the assigned VLAN in Milestone 06. The Layer 2 transit comes from EVE-NG and adds no router VM. An ISP router can be evaluated later as a separate design exercise.

- [Link map](link-map.md) for recording actual EVE connections and guest interface names
- [Addressing worksheet](../docs/addressing-plan.md) for subnet and endpoint assignments
- [As-built architecture worksheet](../docs/architecture-template.md) for the design record
