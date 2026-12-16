# Addressing worksheet

Assign usable host addresses and map them to actual interfaces before configuring each phase. Keep the WAN network inside the isolated lab. `198.51.100.0/30` lies within TEST-NET-2. [RFC 5737](https://www.rfc-editor.org/info/rfc5737/)

The requested tunnel subnet `169.254.100.0/30` falls inside the IPv4 link-local block. RFC 3927 discourages manual assignment within this block and limits forwarding of link-local traffic. Check whether the selected Junos release can use the addresses as on-link tunnel endpoints for local BGP peering. Keep the prefix off LAN advertisements. If the release or lab design cannot support that use, record the finding and choose an unused RFC 1918 point-to-point subnet. [RFC 3927](https://www.rfc-editor.org/info/rfc3927/)

| Role | Device | Segment | Address with prefix | Interface or VLAN unit | Zone / gateway |
| --- | --- | --- | --- | --- | --- |
| Site A server | Ubuntu A | `10.10.10.0/24` | TODO | TODO | TODO local gateway |
| Site A gateway | SRX-A | `10.10.10.0/24` | TODO | TODO VLAN 10 in final design | TODO LAN zone |
| Site B server | Ubuntu B | `10.20.20.0/24` | TODO | TODO | TODO local gateway |
| Site B gateway | SRX-B | `10.20.20.0/24` | TODO | TODO VLAN 20 in final design | TODO LAN zone |
| WAN endpoint | SRX-A | `198.51.100.0/30` | TODO | TODO | TODO WAN zone |
| WAN endpoint | SRX-B | `198.51.100.0/30` | TODO | TODO | TODO WAN zone |
| Tunnel endpoint | SRX-A | `169.254.100.0/30` proposed | TODO | TODO | TODO tunnel zone |
| Tunnel endpoint | SRX-B | `169.254.100.0/30` proposed | TODO | TODO | TODO tunnel zone |
| Management | SRX-A, SRX-B, controller | TODO | TODO per endpoint | TODO | TODO |

## Planning checks

- [ ] Confirm the network, usable addresses, and broadcast address for each prefix.
- [ ] Confirm the two hosts use their respective local SRX LAN addresses as gateways.
- [ ] Record the physical-to-logical port mapping in the [cabling sheet](../topology/link-map.md).
- [ ] Record the BGP peer address for each SRX and confirm it resolves through the tunnel.
- [ ] Record the final address plan after the VLAN migration and any tunnel-prefix change.
