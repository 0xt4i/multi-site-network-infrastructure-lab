# Troubleshooting journal

Copy a template into a dated case file when you encounter or deliberately reproduce a failure in the lab. Record the baseline before making the change, collect observations before fixing it, and give the restored state the same test that exposed the issue.

| Template | Use it for |
| --- | --- |
| [General incident](incident-template.md) | Any fault outside the categories below |
| [BGP neighbor failure](bgp-neighbor-failure.md) | Adjacency, route exchange, or active-route failures |
| [IPsec tunnel failure](ipsec-tunnel-failure.md) | IKE, Child SA, or tunnel forwarding failures |
| [VLAN mismatch](vlan-mismatch.md) | Tags, parent interfaces, and LAN frame delivery |
| [Linux routing issue](linux-routing-issue.md) | Address, gateway, route, or neighbor resolution issues |
| [Juniper security policy issue](juniper-security-policy-issue.md) | Unexpected forwarding or traffic destined for the SRX |
| [Ansible connectivity failure](ansible-connectivity-failure.md) | Controller reachability, authentication, or NETCONF issues |

Link published artifacts in [troubleshooting evidence](../evidence/troubleshooting/README.md) and reference the relevant [validation check](../tests/validation-checklist.md).
