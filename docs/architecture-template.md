# As-built architecture worksheet

Complete this worksheet as decisions are implemented and verified. Start from the [target topology](../topology/README.md) and [addressing worksheet](addressing-plan.md).

| Design area | Decision and rationale | Validation or evidence |
| --- | --- | --- |
| EVE node sizing and image compatibility | TODO | TODO |
| Interface, VLAN, and addressing assignments | TODO | TODO |
| Management access and allowed control-plane services | TODO | TODO |
| WAN underlay and trust boundary | TODO | TODO |
| Tunnel interface, IKEv2 authentication method, and IPsec parameters | TODO | TODO |
| Static routing baseline and transition to BGP | TODO | TODO |
| eBGP neighbor reachability and prefix policy | TODO | TODO |
| Inter-zone forwarding and intended denials | TODO | TODO |
| Ansible controller, transports, and backup handling | TODO | TODO |

## Traffic flow

- Site A to Site B, including the return path. TODO
- Traffic terminating on an SRX, including the intended ingress interfaces. TODO
- SRX-to-SRX WAN transit and encapsulation. TODO
- Controller-to-SRX management path. TODO
- Deliberate policy denial and where it is observed. TODO

## Final diagram and limitations

- As-built diagram and revision. TODO
- Differences from the target plan and why they were necessary. TODO
- Simulated conditions, constraints, and deferred extensions. TODO
- Lab milestone and test run references. TODO
