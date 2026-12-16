# Milestone 06 · VLAN and Network Segmentation

## Learning objectives

Migrate the LANs to 802.1Q and distinguish link state, frame tagging, subnet addressing, and routed reachability.

## Prerequisite knowledge

Milestones 02–05, an operational baseline, Linux interface naming, Junos logical interfaces, and console recovery access.

## Architecture context

Site A uses VLAN 10 with `10.10.10.0/24`. Site B uses VLAN 20 with `10.20.20.0/24`. Tags are local to the corresponding Ubuntu-to-SRX LAN link. The VPN carries routed IP traffic between sites.

## Key networking concepts

802.1Q headers, tagged and untagged frames, VLAN subinterfaces, matching VLAN IDs, broadcast domains, parent interfaces, and capture offload effects.

## Manual implementation tasks

1. Record the untagged baseline and a rollback plan. Identify the Linux parent NIC and corresponding SRX port on each site.
2. Research the tagged interface model supported by the selected vSRX image and confirm the EVE LAN path can carry tagged frames.
3. Migrate one site at a time. Create the Linux VLAN subinterface and corresponding SRX tagged logical interface. Move the LAN addresses and zone binding to the chosen logical interfaces.
4. Verify local ARP and gateway reachability after each change. Then verify BGP state, route advertisements, and cross-site forwarding again.
5. Create a temporary tag mismatch on one isolated LAN, observe the symptom, restore both sides, and rerun the baseline checks.

## Questions before configuring

- Which interface transmits the tag and which interface consumes it?
- Where will the site IP address live after migration?
- How can a physical link stay up while the gateway is unreachable?
- Why can an EVE-side capture and a Linux guest capture show different tag visibility?

## Expected behavior

Both LANs pass traffic on their assigned tags. Each Ubuntu host reaches its gateway and the permitted remote LAN. A deliberate mismatch disrupts the affected LAN, and restoration recovers it.

## Verification checklist

- [ ] Linux and Junos agree on VLAN 10 at Site A and VLAN 20 at Site B.
- [ ] Evidence confirms tag behavior at a suitable observation point.
- [ ] Local gateways and bidirectional inter-site forwarding pass after both migrations.
- [ ] BGP and IPsec state match the expected post-change baseline.
- [ ] The mismatch and subsequent recovery are repeatable or documented with actual observations.

## Common troubleshooting scenarios

- The interface is up but ARP fails. Compare tag IDs, the physical link map, and where addresses are assigned.
- The old parent interface still owns the LAN address. Compare route selection and the Linux interface configuration.
- A capture omits the expected tag. Check the capture location, interface choice, and offload handling.

## Evidence to capture

Record tagged interface summaries, sanitized tag observations, local and remote reachability, and the mismatch case in [VLAN evidence](../../evidence/vlan/README.md).

## Completion criteria

- [ ] Both tagged LANs are verified, the as-built link map is updated, and forwarding passes again after the controlled mismatch.
