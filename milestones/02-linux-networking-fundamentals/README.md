# Milestone 02 · Linux Networking Fundamentals

## Learning objectives

Assign Linux IPv4 addresses manually and explain how subnet masks, ARP, routes, and forwarding affect a packet's path.

## Prerequisite knowledge

Milestone 01, basic shell navigation and privileges, IPv4 CIDR notation, and access to both Ubuntu consoles.

## Architecture context

Ubuntu A and Ubuntu B occupy separate site LANs. Configure their baseline interfaces untagged. Reserve the SRX gateway addresses now and retest those gateways after Milestone 03.

## Key networking concepts

On-link destination selection, ARP and neighbor state, default gateways, longest-prefix match, IP forwarding, ICMP, and interface-specific packet capture.

## Manual implementation tasks

1. Calculate each LAN's usable range and reserve the local gateway and endpoint addresses in the [addressing worksheet](../../docs/addressing-plan.md).
2. Identify the Ubuntu LAN NICs. Assign the chosen addresses and gateways manually using `iproute2`, then decide which settings should persist.
3. Predict the selected interface and next hop for an on-link destination and for a destination in the remote LAN. Compare with actual route lookups.
4. Practice `ping`, `traceroute`, and `tcpdump` alongside neighbor and route table inspection. Record what each shows while a gateway is unavailable.
5. If you need a successful on-link exchange before the SRXs are configured, temporarily attach the two Ubuntu endpoints to an isolated test segment with unused addresses. Restore the intended cabling and addressing afterward.
6. Inspect the Linux forwarding state and document when forwarding would matter on a router in a different design.

## Questions before configuring

- Which destinations trigger ARP for the destination, and which trigger ARP for a gateway?
- How can the kernel select a route while delivery still fails?
- Which indicators distinguish failed neighbor resolution from an ICMP reply being filtered?
- Which of your manual settings survive a reboot?

## Expected behavior

Each Ubuntu server has the intended address, link state, and route entries. End-to-end site connectivity is deferred until the SRX and overlay tasks. An unavailable gateway can produce unresolved neighbor state even when a default route is present.

## Verification checklist

- [ ] Interface names and address prefixes match the worksheets on both hosts.
- [ ] Route lookups select the expected interface and next hop.
- [ ] Neighbor state or capture evidence explains the on-link test outcome.
- [ ] The original site links and addresses are restored after any temporary exercise.

## Common troubleshooting scenarios

- The link is up with the wrong prefix. Compare route lookups for local and remote destinations.
- The default route points at an unreachable next hop. Compare the route with the neighbor table and attempted traffic.
- A packet capture appears empty. Verify the source, capture interface, filter, and traffic timing.

## Evidence to capture

Collect sanitized interface and route summaries, one neighbor observation, and a short capture summary with the actual `ping` or `traceroute` outcome. Use [Linux evidence](../../evidence/linux/README.md) and the [Ubuntu worksheets](../../configurations/README.md).

## Completion criteria

- [ ] Both Linux endpoints have verified baseline addressing and routing, and the local gateway checks are recorded for follow-up in Milestone 03.
