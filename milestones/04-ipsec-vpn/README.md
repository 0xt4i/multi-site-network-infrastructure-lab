# Milestone 04 · IPsec VPN

## Learning objectives

Build an IKEv2 route-based VPN manually and explain the relationship between WAN reachability, IKE SAs, Child SAs, tunnel interfaces, and forwarding.

## Prerequisite knowledge

Milestone 03, repeatable WAN checks, basic authentication and encryption concepts, and console-based recovery.

## Architecture context

SRX-A and SRX-B are the VPN gateways. The Layer 2 WAN carries the outer packets. The routed tunnel provides the future BGP path. Review the link-local caveat in the [addressing worksheet](../../docs/addressing-plan.md) before using the proposed overlay subnet.

## Key networking concepts

IKEv2 peer identities and authentication, IKE and IPsec proposals, ESP, Child SAs, traffic selectors, tunnel binding, MTU, and encryption/decryption counters.

## Manual implementation tasks

1. Reverify WAN endpoint reachability. Decide how the gateways will authenticate and store any secrets privately.
2. Research release-supported IKE and IPsec parameters. Record your choices and rationale in the architecture worksheet.
3. Configure a route-based VPN on both gateways. Associate it with the chosen tunnel interfaces and zone assignments.
4. Verify negotiation and choose a permissible tunnel-sourced test. Confirm which packets traverse the tunnel with counters or a WAN observation.
5. Record expected transit policy and the inter-site static-route checks to be performed in Milestone 05.

## Questions before configuring

- Which address identifies each WAN peer, and which address identifies each tunnel endpoint?
- Which mismatches can prevent IKE negotiation, and which can prevent a Child SA after IKE succeeds?
- How will routing select the tunnel and how does the SRX policy authorize traffic through it?
- What would increasing counters in only one direction suggest?

## Expected behavior

An IKEv2 SA and corresponding IPsec Child SA are visible on both SRXs. A sourced test permitted by the tunnel design increments the expected counters. The WAN carries observable encapsulated traffic for that test.

## Verification checklist

- [ ] WAN underlay baseline still passes.
- [ ] Both peers report the expected IKEv2 relationship.
- [ ] Child SAs are established and associated with the intended tunnel.
- [ ] A test tied to the tunnel produces matching counter or capture evidence.
- [ ] The actual tunnel prefix and any deviation from the proposed subnet are recorded.

## Common troubleshooting scenarios

- No IKE SA appears. Check underlay reachability, peer identity, authentication, and IKE negotiation evidence.
- IKE is up but a Child SA is absent. Compare IPsec parameters and traffic selectors.
- SAs are established but counters stay idle. Inspect route selection, tunnel binding, and traffic source before changing proposals.

## Evidence to capture

Record sanitized IKE and IPsec SA summaries, peer and tunnel identifiers, counter changes for a known test, and a filtered WAN observation in [IPsec evidence](../../evidence/ipsec/README.md).

## Completion criteria

- [ ] Both gateways show working SAs and corresponding tunnel traffic evidence. The underlay and overlay tests can be repeated independently.
