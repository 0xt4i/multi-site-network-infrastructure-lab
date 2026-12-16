# Milestone 03 · Juniper SRX and Junos

## Learning objectives

Navigate Junos, manage a reversible change, and verify interfaces, security zones, and policy intent.

## Prerequisite knowledge

Milestones 01–02, IPv4 and ARP basics, direct console access, and the planned SRX address assignments.

## Architecture context

Each vSRX is the gateway for its own untagged LAN and has one WAN link on the isolated Layer 2 segment. Define the zone design now and apply tunnel forwarding policy once the overlay exists.

## Key networking concepts

Operational and configuration modes, candidate and active configuration, commit and rollback, security zones, interface membership, traffic destined for the SRX, and transit policy evaluation.

## Manual implementation tasks

1. Inspect the live interface inventory in operational mode and correlate it with the link map.
2. Assign LAN and WAN interfaces and addresses on both SRXs using the address worksheet.
3. Choose LAN and WAN zones and the operational tests each interface may receive. Review the candidate before committing.
4. Plan inter-zone forwarding by source, destination, and service, including a deliberate denial to test after the tunnel exists.
5. Use console access to practice reviewing a candidate, checking a commit, and rolling back a small lab change. Restore the working baseline.
6. Retest Ubuntu-to-gateway and peer-WAN connectivity under the selected diagnostic access rules.

## Questions before configuring

- Which CLI mode shows live state, and which mode edits the candidate?
- How would you recover a change that interrupts management?
- How does the SRX evaluate a probe addressed to its own interface versus a packet it forwards?
- Which interfaces belong in each zone, and which diagnostic services are justified there?

## Expected behavior

Connected interfaces and ARP resolve on their respective segments. Authorized probes to each local gateway and to the peer WAN address succeed. The SRXs have a documented policy intent for traffic over the future overlay.

## Verification checklist

- [ ] Both LAN and WAN interfaces are up and use the intended addresses and zones.
- [ ] Each Ubuntu host verifies the local gateway under the chosen diagnostic access rules.
- [ ] Both SRX WAN endpoints verify reachability across the isolated transit.
- [ ] A small change is rolled back and its recovery is verified.
- [ ] Intended inter-zone permit and deny tests are recorded for later execution.

## Common troubleshooting scenarios

- A ping fails despite a valid ARP entry. Check whether the destination is local to the SRX and whether the ingress zone permits that service.
- A candidate fails validation. Read the reported hierarchy and verify the selected interface supports the intended mode.
- WAN neighbors fail ARP. Check port mapping, link state, and prefix agreement.

## Evidence to capture

Preserve sanitized interface and zone summaries, local and WAN baseline results, and a [change record](../../docs/change-record-template.md) for the rollback exercise.

## Completion criteria

- [ ] Baseline Layer 3 reachability and a reversible Junos change are verified on the lab topology, with zone and service decisions documented.
