# Validation checklist

Record the baseline before each change. For every check, use the [test run template](test-run-template.md) to capture the source, actual result, and evidence. Keep failed or blocked checks visible until they are explained or rerun.

| Done | ID | Milestone | Check | Expected result |
| --- | --- | --- | --- | --- |
| ☐ | ENV-01 | 01 | EVE-NG host and four guest consoles | All nodes start, are accessible, match the link map, and fit the measured memory budget |
| ☐ | LNX-01 | 02 | Linux address, link, route, and ARP inspection on both hosts | Interfaces, prefix lengths, and selected next hops match the worksheet. Neighbor resolution agrees with the test setup |
| ☐ | SRX-01 | 03 | Each Ubuntu host probes its own gateway | Both permitted probes succeed on the intended LAN links |
| ☐ | SRX-02 | 03 | Both SRXs test WAN reachability with their WAN source | The peer WAN endpoint is reachable on the Layer 2 transit |
| ☐ | SRX-03 | 03 | Candidate review and rollback exercise | The known-good settings and reachability are restored |
| ☐ | VPN-01 | 04 | IKEv2 and IPsec SA inspection on both SRXs | The intended peers form an IKEv2 SA and corresponding IPsec Child SAs |
| ☐ | VPN-02 | 04 | Tunnel-sourced test and WAN observation | The permitted test uses the tunnel. Counters and WAN observation show the corresponding encapsulated traffic |
| ☐ | RTE-01 | 05 | Temporary static routes and permitted host traffic both ways | Both remote LANs are reachable through static routes over the VPN before BGP validation |
| ☐ | BGP-01 | 05 | Peer state and identity | Both peers reach Established using tunnel addresses and the intended AS numbers |
| ☐ | BGP-02 | 05 | Advertised, accepted, and installed prefixes | The intended LAN prefix is exchanged per site. Each active remote-LAN route is learned from BGP and uses the tunnel next hop |
| ☐ | BGP-03 | 05 | Sourced host-to-host probes from A to B and B to A | Permitted traffic succeeds after static routes have been removed or made non-preferred |
| ☐ | POL-01 | 05 | Send traffic matching the documented deny under a healthy route baseline | The intended policy denies the flow, with evidence that distinguishes a policy denial from a routing failure |
| ☐ | BGP-04 | 05 | Controlled peer loss and restoration | The remote BGP route is withdrawn and the expected path returns when peering recovers |
| ☐ | VLAN-01 | 06 | Site A and B tag observations | Corresponding LAN links use VLAN 10 and VLAN 20 after migration |
| ☐ | VLAN-02 | 06 | Local gateway, host-to-host, and policy regression after tagging | Permitted flows pass and the documented denial still occurs |
| ☐ | AUT-01 | 07 | NETCONF management checks | Both SRXs can be identified and queried from the controller |
| ☐ | AUT-02 | 07 | Backup play against both devices | The run produces two attributable backups in private storage |
| ☐ | AUT-03 | 07 | Repeat the backup and validation runs | Device configurations remain stable and local changes match the documented artifact policy |
| ☐ | AUT-04 | 07 | Evaluate a healthy run and a deliberate fault | Assertions pass on the baseline, fail with a useful result for the fault, and pass after restoration |
| ☐ | TRB-01 | 08 | Review the six troubleshooting cases and rerun applicable baseline checks | Diagnoses have evidence and the final state is verified. Any unresolved deviations are documented |
| ☐ | DOC-01 | 09 | Review the portfolio from its published landing page | Diagram, test evidence, and sanitized examples are navigable and accurately describe the simulated lab |

## Useful diagnostic starting points

- Linux link, addressing, neighbor, and route checks can start with `ip link`, `ip address`, `ip neigh`, and `ip route`. Decide what you should see before running a sourced probe or capture.
- On Junos, locate the operational views for interface state, ARP, route protocol and next hop, IKE and IPsec SAs, BGP summary and routes, and security policy or flow counters. Confirm the syntax for your release.
- For Ansible, record the inventory target and controller vantage point, then use sanitized recap and assertion output to separate management access from probe failures.

During final acceptance, rerun applicable checks on the tagged topology. Use the earlier dated runs for the untagged or static-only baseline and identify their revisions in the final record.
